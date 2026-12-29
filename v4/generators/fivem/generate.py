"""Generate FiveM Lua native signatures from two pinned, local CitizenFX npm archives."""

import argparse
import base64
import hashlib
import io
import json
from pathlib import Path
import re
import tarfile


PACKAGE = Path(__file__).resolve().parents[2] / "packages" / "fivem"
INPUTS = {
    "client": (
        "2.0.38784-1", "natives_universal.d.ts",
        "Qo4QSB0cwpjGxFRllVHJmY52fFAX4zAiiEoR86lyQgcg5lkBodDNkHjdDrAcSMJLoXDqnqAu2dIy/1EMKTYrEw==",
    ),
    "server": (
        "2.0.38789-1", "natives_server.d.ts",
        "yPchXmRGOqH+fel22Yy/pr+9OHHoork0IDJkmGpM7n2vJJnR5R73c1rmFLqeb6kpRrk4EOroqcLe5UETIte/Hg==",
    ),
}
HANDWRITTEN = set("""
    Wait PlayerPedId GetEntityCoords PlayerId GetPlayerName GetGameTimer GetHashKey
    GetAllVehicles GetAllObjects GetAllPeds GetResourceKvpString GetExternalKvpString
    RegisterCommand AddStateBagChangeHandler RegisterNuiCallback RegisterRawNuiCallback
    SetHttpHandler GetActivePlayers GetGamePool GetStateBagValue GetRegisteredCommands
    GetEntitiesInRadius
""".split())
TYPES = {
    "number": "number", "boolean": "boolean", "any": "any",
    "Function": "function", "string": "string", "number[]": "vector3",
    "string | number": "string|Hash", "any /* actually bool */": "boolean",
}
HANDLES = {
    "entity": "Entity", "ped": "Ped", "object": "Object", "player": "Player",
    "playerId": "Player", "vehicle": "Vehicle", "blip": "Blip", "pickup": "Pickup",
    "cam": "Cam",
}
NULLABLE = {
    "GetPlayerIdentifier", "GetPlayerIdentifierByType", "GetPlayerToken",
    "GetPlayerFromIndex", "GetInvokingResource", "GetResourceByFindIndex",
}
RESULTS = {
    "GetPlayerPed": "Ped", "GetPlayerPedScriptIndex": "Ped", "CreatePed": "Ped",
    "CreatePedInsideVehicle": "Ped", "GetPedInVehicleSeat": "Ped", "ClonePed": "Ped",
    "GetVehiclePedIsIn": "Vehicle", "GetVehiclePedIsUsing": "Vehicle",
    "CreateVehicle": "Vehicle", "CreateVehicleServerSetter": "Vehicle",
    "CreateObject": "Object", "CreateObjectNoOffset": "Object",
    "CreateCam": "Cam", "CreateCamWithParams": "Cam", "GetRenderingCam": "Cam",
    "AddBlipForCoord": "Blip", "AddBlipForEntity": "Blip", "AddBlipForRadius": "Blip",
    "CreatePickup": "Pickup", "CreatePickupRotate": "Pickup",
    "GetEntityModel": "Hash", "GetSelectedPedWeapon": "Hash",
    "GetPlayerFromServerId": "Player", "NetworkGetPlayerIndexFromPed": "Player",
    "NetworkGetEntityFromNetworkId": "Entity", "GetEntityAttachedTo": "Entity",
    "NetToEnt": "Entity", "NetToPed": "Ped", "NetToVeh": "Vehicle", "NetToObj": "Object",
}


def read_archive(side, path):
    version, filename, digest = INPUTS[side]
    data = path.read_bytes()
    if hashlib.sha512(data).digest() != base64.b64decode(digest):
        raise ValueError(f"Expected @citizenfx/{side}@{version} (sha512 mismatch)")
    with tarfile.open(fileobj=io.BytesIO(data), mode="r:gz") as archive:
        meta = json.load(archive.extractfile("package/package.json"))
        if (meta["name"], meta["version"], meta["license"]) != (f"@citizenfx/{side}", version, "ISC"):
            raise ValueError(f"Unexpected metadata for {side}")
        text = archive.extractfile("package/" + filename).read().decode("utf-8")
    for line in re.sub(r"/\*\*.*?\*/", "", text, flags=re.S).splitlines():
        if not line.strip():
            continue
        match = re.fullmatch(r"declare function (\w+)\((.*?)\): (.+);", line)
        if not match:
            raise ValueError(f"Unknown declaration in {filename}: {line[:100]}")
        yield match.groups()


def signature(name, params, result):
    args = []
    for arg in params.split(", ") if params else []:
        key, kind = arg.split(": ")
        param = key.rstrip("?")
        if param in {"end", "repeat"}:
            key = "_" + key
        lua_type = HANDLES.get(param, kind) if kind == "number" else TYPES[kind]
        if name == "GetBlipSprite" and key == "self":
            lua_type = "Blip"
        if name in {"GetHeliEngineHealth", "GetHeliTailRotorHealth",
                    "GetVehicleFlightNozzlePosition", "IsBoatAnchoredAndFrozen"}:
            lua_type = "Vehicle"
        args.append((key, lua_type))
    if result == "void":
        returns = ()
    elif result == "string" and name in NULLABLE:
        returns = ("string?",)
    elif result.startswith("["):
        returns = tuple(TYPES[item] for item in result[1:-1].split(", "))
    elif result == "number" and name in RESULTS:
        returns = (RESULTS[name],)
    else:
        returns = (TYPES[result],)
    return tuple(args), returns


def collect(client, server):
    functions = {}
    for side, path in (("client", client), ("server", server)):
        for name, params, result in read_archive(side, path):
            args, returns = signature(name, params, result)
            shape = tuple((key.endswith("?"), kind) for key, kind in args)
            variants = functions.setdefault(name, {})
            if shape in variants and variants[shape][1] != returns:
                if name not in {"SetPedToRagdoll", "SetPedToRagdollWithFall"}:
                    raise ValueError(f"Unexpected return conflict for {name}")
                returns = ("boolean?",)
            variants[shape] = args, returns
    for name in HANDWRITTEN:
        del functions[name]
    return functions


def render(name, variants):
    (args, results), *overloads = variants.values()
    for params, returns in overloads:
        arguments = ", ".join(f"{key}: {kind}" for key, kind in params)
        suffix = ": " + ", ".join(returns) if returns else ""
        yield f"---@overload fun({arguments}){suffix}"
    for key, kind in args:
        yield f"---@param {key} {kind}"
    for kind in results:
        yield f"---@return {kind}"
    names = ", ".join(key.rstrip("?") for key, _ in args)
    yield f"function {name}({names}) end"


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("client", type=Path)
    parser.add_argument("server", type=Path)
    parser.add_argument("--check", action="store_true")
    options = parser.parse_args()
    functions = collect(options.client, options.server)
    output = PACKAGE / "library" / "natives"
    names = sorted(functions)
    files = {}
    for start in range(0, len(names), 128):
        blocks = ["---@meta"]
        for name in names[start:start + 128]:
            blocks.append("\n".join(render(name, functions[name])))
        path = output / f"natives_{start // 128 + 1:03d}.lua"
        files[path] = ("\n\n".join(blocks) + "\n").replace("\n", "\r\n").encode("utf-8")
    stale = set(output.glob("*.lua")) - files.keys()
    if stale:
        raise SystemExit(f"Unexpected output files: {sorted(stale)}")
    if options.check:
        for path, data in files.items():
            if not path.is_file() or path.read_bytes() != data:
                raise SystemExit(f"Regenerate {path}")
    else:
        output.mkdir(parents=True, exist_ok=True)
        for path, data in files.items():
            path.write_bytes(data)
    print(f"{len(names)} functions, {sum(map(len, functions.values()))} signatures, {len(files)} files")


if __name__ == "__main__":
    main()
