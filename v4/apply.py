"""Apply pinned LuaLS v4 declaration patches into a new directory, without running addon code."""
import argparse
import os
import hashlib
import json
from pathlib import Path
import shutil
import subprocess
import tempfile

HERE = Path(__file__).resolve().parent
PACKAGES = json.loads((HERE / 'manifest.json').read_text('utf-8'))


def sha(data):
    return hashlib.sha256(data).hexdigest()


def tree(files):
    return sha(''.join(sha(data) + '  ' + name + '\n' for name, data in sorted(files.items())).encode())


def read_source(folder, item, migrated=False):
    library = folder / 'library'
    config = folder / 'config.json'
    if not migrated and 'libraryPath' in item and not library.is_dir():
        library = folder / item['libraryPath']
    result = {}
    for path in sorted(library.rglob('*')):
        if path.is_file() and path.suffix.lower() == '.lua':
            result['library/' + path.relative_to(library).as_posix()] = path.read_bytes()
    if migrated or 'libraryPath' not in item:
        result['config.json'] = config.read_bytes()
    return result


def copy_credits(folder, out):
    for path in folder.iterdir():
        if path.is_file() and path.stem.lower() in {'license', 'licence', 'notice', 'copying', 'authors', 'copyright', 'readme'}:
            shutil.copyfile(path, out / path.name)


def write(item, source, dest):
    folder = source / item['name']
    if (folder / 'module' / 'config.json').is_file() and not (folder / 'library').is_dir():
        folder = folder / 'module'
    files = read_source(folder, item)
    if tree(files) != item['before']:
        raise ValueError(f"{item['name']} source mismatch. Use {item['revision']} with original file names, bytes and line endings.")
    dest.mkdir()
    for name, data in files.items():
        path = dest / name
        path.parent.mkdir(exist_ok=True, parents=True)
        path.write_bytes(data)
    copy_credits(folder, dest)
    if 'patch' in item:
        patch = HERE / item['patch']
        if sha(patch.read_bytes()) != item['sha256']:
            raise ValueError(f"Checksum mismatch for {patch.name}")
        command = ['git', '-c', 'core.autocrlf=false', 'apply', '--whitespace=nowarn']
        for args in (['--check'], []):
            subprocess.run(command + args + [str(patch)], cwd=dest, check=True,
                           env={**os.environ, 'GIT_CEILING_DIRECTORIES': str(dest.parent)})
    if tree(read_source(dest, item, True)) != item['after']:
        raise ValueError(f"Output mismatch for {item['name']}")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('sources', type=Path, help='Directory of pinned package folders, named according to manifest.json')
    parser.add_argument('output', type=Path, help='New directory for the migrated packages')
    parser.add_argument('packages', nargs='*', help='Optional package names. All packages by default.')
    args = parser.parse_args()
    target = args.output.resolve()
    select = {p['name']: p for p in PACKAGES}
    wanted = set(args.packages or select)
    if wanted - select.keys():
        parser.error('Unknown packages ' + ', '.join(sorted(wanted - select.keys())))
    if target.exists():
        parser.error('Output directory already exists. Choose a new path.')
    pending = list(wanted)
    while pending:
        for dependency in select[pending.pop()]['dependencies']:
            if dependency not in wanted:
                wanted.add(dependency)
                pending.append(dependency)
    target.parent.mkdir(exist_ok=True, parents=True)
    with tempfile.TemporaryDirectory(prefix='luals-v4-', dir=target.parent) as tmp:
        stage = Path(tmp) / 'addons'
        stage.mkdir()
        for name in sorted(wanted):
            write(select[name], args.sources, stage / name)
            print('Verified', name, flush=True)
        if target.exists():
            parser.error('Output directory appeared during migration.')
        stage.rename(target)


if __name__ == '__main__':
    main()
