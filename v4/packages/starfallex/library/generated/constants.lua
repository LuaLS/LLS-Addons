---@meta

BLEND = {
    ---@type number
    DST_ALPHA = 0,
    ---@type number
    DST_COLOR = 0,
    ---@type number
    ONE = 0,
    ---@type number
    ONE_MINUS_DST_ALPHA = 0,
    ---@type number
    ONE_MINUS_DST_COLOR = 0,
    ---@type number
    ONE_MINUS_SRC_ALPHA = 0,
    ---@type number
    ONE_MINUS_SRC_COLOR = 0,
    ---@type number
    SRC_ALPHA = 0,
    ---@type number
    SRC_ALPHA_SATURATE = 0,
    ---@type number
    SRC_COLOR = 0,
    ---@type number
    ZERO = 0,
}

BLENDFUNC = {
    ---@type number
    ADD = 0,
    ---@type number
    MAX = 0,
    ---@type number
    MIN = 0,
    ---@type number
    REVERSE_SUBTRACT = 0,
    ---@type number
    SUBTRACT = 0,
}

BOX = {
    ---@type number
    BACK = 0,
    ---@type number
    BOTTOM = 0,
    ---@type number
    FRONT = 0,
    ---@type number
    LEFT = 0,
    ---@type number
    RIGHT = 0,
    ---@type number
    TOP = 0,
}

COLLISION_GROUP = {
    ---@type number
    BREAKABLE_GLASS = 0,
    ---@type number
    DEBRIS = 0,
    ---@type number
    DEBRIS_TRIGGER = 0,
    ---@type number
    DISSOLVING = 0,
    ---@type number
    DOOR_BLOCKER = 0,
    ---@type number
    INTERACTIVE = 0,
    ---@type number
    INTERACTIVE_DEBRIS = 0,
    ---@type number
    IN_VEHICLE = 0,
    ---@type number
    NONE = 0,
    ---@type number
    NPC = 0,
    ---@type number
    NPC_ACTOR = 0,
    ---@type number
    NPC_SCRIPTED = 0,
    ---@type number
    PASSABLE_DOOR = 0,
    ---@type number
    PLAYER = 0,
    ---@type number
    PLAYER_MOVEMENT = 0,
    ---@type number
    PROJECTILE = 0,
    ---@type number
    PUSHAWAY = 0,
    ---@type number
    VEHICLE = 0,
    ---@type number
    VEHICLE_CLIP = 0,
    ---@type number
    WEAPON = 0,
    ---@type number
    WORLD = 0,
}

CONTENTS = {
    ---@type number
    AREAPORTAL = 0,
    ---@type number
    AUX = 0,
    ---@type number
    BLOCKLOS = 0,
    ---@type number
    CURRENT_0 = 0,
    ---@type number
    CURRENT_180 = 0,
    ---@type number
    CURRENT_270 = 0,
    ---@type number
    CURRENT_90 = 0,
    ---@type number
    CURRENT_DOWN = 0,
    ---@type number
    CURRENT_UP = 0,
    ---@type number
    DEBRIS = 0,
    ---@type number
    DETAIL = 0,
    ---@type number
    EMPTY = 0,
    ---@type number
    GRATE = 0,
    ---@type number
    HITBOX = 0,
    ---@type number
    IGNORE_NODRAW_OPAQUE = 0,
    ---@type number
    LADDER = 0,
    ---@type number
    MONSTER = 0,
    ---@type number
    MONSTERCLIP = 0,
    ---@type number
    MOVEABLE = 0,
    ---@type number
    OPAQUE = 0,
    ---@type number
    ORIGIN = 0,
    ---@type number
    PLAYERCLIP = 0,
    ---@type number
    SLIME = 0,
    ---@type number
    SOLID = 0,
    ---@type number
    TEAM1 = 0,
    ---@type number
    TEAM2 = 0,
    ---@type number
    TEAM3 = 0,
    ---@type number
    TEAM4 = 0,
    ---@type number
    TESTFOGVOLUME = 0,
    ---@type number
    TRANSLUCENT = 0,
    ---@type number
    WATER = 0,
    ---@type number
    WINDOW = 0,
}

DAMAGE = {
    ---@type number
    ACID = 0,
    ---@type number
    AIRBOAT = 0,
    ---@type number
    ALWAYSGIB = 0,
    ---@type number
    BLAST = 0,
    ---@type number
    BLASTSURFACE = 0,
    ---@type number
    BUCKSHOT = 0,
    ---@type number
    BULLET = 0,
    ---@type number
    BURN = 0,
    ---@type number
    CLUB = 0,
    ---@type number
    CRUSH = 0,
    ---@type number
    DIRECT = 0,
    ---@type number
    DISSOLVE = 0,
    ---@type number
    DROWN = 0,
    ---@type number
    DROWNRECOVER = 0,
    ---@type number
    ENERGYBEAM = 0,
    ---@type number
    FALL = 0,
    ---@type number
    GENERIC = 0,
    ---@type number
    MISSILEDEFENSE = 0,
    ---@type number
    NERVEGAS = 0,
    ---@type number
    NEVERGIB = 0,
    ---@type number
    PARALYZE = 0,
    ---@type number
    PHYSGUN = 0,
    ---@type number
    PLASMA = 0,
    ---@type number
    POISON = 0,
    ---@type number
    PREVENTPHYSICSFORCE = 0,
    ---@type number
    RADIATION = 0,
    ---@type number
    REMOVENORAGDOLL = 0,
    ---@type number
    SHOCK = 0,
    ---@type number
    SLASH = 0,
    ---@type number
    SLOWBURN = 0,
    ---@type number
    SNIPER = 0,
    ---@type number
    SONIC = 0,
    ---@type number
    VEHICLE = 0,
}

EF = {
    ---@type number
    BONEMERGE = 0,
    ---@type number
    BONEMERGE_FASTCULL = 0,
    ---@type number
    BRIGHTLIGHT = 0,
    ---@type number
    DIMLIGHT = 0,
    ---@type number
    FOLLOWBONE = 0,
    ---@type number
    ITEM_BLINK = 0,
    ---@type number
    NODRAW = 0,
    ---@type number
    NOINTERP = 0,
    ---@type number
    NORECEIVESHADOW = 0,
    ---@type number
    NOSHADOW = 0,
    ---@type number
    PARENT_ANIMATES = 0,
}

FSASYNC = {
    ---@type number
    ERR_ALIGNMENT = 0,
    ---@type number
    ERR_FAILURE = 0,
    ---@type number
    ERR_FILEOPEN = 0,
    ---@type number
    ERR_NOMEMORY = 0,
    ---@type number
    ERR_NOT_MINE = 0,
    ---@type number
    ERR_READING = 0,
    ---@type number
    ERR_RETRY_LATER = 0,
    ---@type number
    ERR_UNKNOWNID = 0,
    ---@type number
    OK = 0,
    ---@type number
    STATUS_ABORTED = 0,
    ---@type number
    STATUS_INPROGRESS = 0,
    ---@type number
    STATUS_PENDING = 0,
    ---@type number
    STATUS_UNSERVICED = 0,
}

FSOLID = {
    ---@type number
    CUSTOMBOXTEST = 0,
    ---@type number
    CUSTOMRAYTEST = 0,
    ---@type number
    FORCE_WORLD_ALIGNED = 0,
    ---@type number
    NOT_SOLID = 0,
    ---@type number
    NOT_STANDABLE = 0,
    ---@type number
    ROOT_PARENT_ALIGNED = 0,
    ---@type number
    TRIGGER = 0,
    ---@type number
    TRIGGER_TOUCH_DEBRIS = 0,
    ---@type number
    USE_TRIGGER_BOUNDS = 0,
    ---@type number
    VOLUME_CONTENTS = 0,
}

FVPHYSICS = {
    ---@type number
    CONSTRAINT_STATIC = 0,
    ---@type number
    DMG_DISSOLVE = 0,
    ---@type number
    DMG_SLICE = 0,
    ---@type number
    HEAVY_OBJECT = 0,
    ---@type number
    MULTIOBJECT_ENTITY = 0,
    ---@type number
    NO_IMPACT_DMG = 0,
    ---@type number
    NO_NPC_IMPACT_DMG = 0,
    ---@type number
    NO_PLAYER_PICKUP = 0,
    ---@type number
    NO_SELF_COLLISIONS = 0,
    ---@type number
    PART_OF_RAGDOLL = 0,
    ---@type number
    PENETRATING = 0,
    ---@type number
    PLAYER_HELD = 0,
    ---@type number
    WAS_THROWN = 0,
}

GESTURE_SLOT = {
    ---@type number
    ATTACK_AND_RELOAD = 0,
    ---@type number
    CUSTOM = 0,
    ---@type number
    FLINCH = 0,
    ---@type number
    GRENADE = 0,
    ---@type number
    JUMP = 0,
    ---@type number
    SWIM = 0,
    ---@type number
    VCD = 0,
}

GMOD_CHANNEL = {
    ---@type number
    PAUSED = 0,
    ---@type number
    PLAYING = 0,
    ---@type number
    STALLED = 0,
    ---@type number
    STOPPED = 0,
}

HITGROUP = {
    ---@type number
    CHEST = 0,
    ---@type number
    GEAR = 0,
    ---@type number
    GENERIC = 0,
    ---@type number
    HEAD = 0,
    ---@type number
    LEFTARM = 0,
    ---@type number
    LEFTLEG = 0,
    ---@type number
    RIGHTARM = 0,
    ---@type number
    RIGHTLEG = 0,
    ---@type number
    STOMACH = 0,
}

IN_KEY = {
    ---@type number
    ALT1 = 0,
    ---@type number
    ALT2 = 0,
    ---@type number
    ATTACK = 0,
    ---@type number
    ATTACK2 = 0,
    ---@type number
    ATTACK3 = 0,
    ---@type number
    BACK = 0,
    ---@type number
    BULLRUSH = 0,
    ---@type number
    CANCEL = 0,
    ---@type number
    DUCK = 0,
    ---@type number
    FORWARD = 0,
    ---@type number
    GRENADE1 = 0,
    ---@type number
    GRENADE2 = 0,
    ---@type number
    JUMP = 0,
    ---@type number
    LEFT = 0,
    ---@type number
    MOVELEFT = 0,
    ---@type number
    MOVERIGHT = 0,
    ---@type number
    RELOAD = 0,
    ---@type number
    RIGHT = 0,
    ---@type number
    RUN = 0,
    ---@type number
    SCORE = 0,
    ---@type number
    SPEED = 0,
    ---@type number
    USE = 0,
    ---@type number
    WALK = 0,
    ---@type number
    WEAPON1 = 0,
    ---@type number
    WEAPON2 = 0,
    ---@type number
    ZOOM = 0,
}

KEY = {
    ---@type number
    ["'"] = 0,
    ---@type number
    [","] = 0,
    ---@type number
    ["-"] = 0,
    ---@type number
    ["."] = 0,
    ---@type number
    ["/"] = 0,
    ---@type number
    ["0"] = 0,
    ---@type number
    ["1"] = 0,
    ---@type number
    ["2"] = 0,
    ---@type number
    ["3"] = 0,
    ---@type number
    ["4"] = 0,
    ---@type number
    ["5"] = 0,
    ---@type number
    ["6"] = 0,
    ---@type number
    ["7"] = 0,
    ---@type number
    ["8"] = 0,
    ---@type number
    ["9"] = 0,
    ---@type number
    ["="] = 0,
    ---@type number
    A = 0,
    ---@type number
    ALT = 0,
    ---@type number
    APOSTROPHE = 0,
    ---@type number
    APP = 0,
    ---@type number
    B = 0,
    ---@type number
    BACKQUOTE = 0,
    ---@type number
    BACKSLASH = 0,
    ---@type number
    BACKSPACE = 0,
    ---@type number
    BREAK = 0,
    ---@type number
    C = 0,
    ---@type number
    CAPSLOCK = 0,
    ---@type number
    CAPSLOCKTOGGLE = 0,
    ---@type number
    COMMA = 0,
    ---@type number
    COUNT = 0,
    ---@type number
    CTRL = 0,
    ---@type number
    D = 0,
    ---@type number
    DEL = 0,
    ---@type number
    DELETE = 0,
    ---@type number
    DOWN = 0,
    ---@type number
    DOWNARROW = 0,
    ---@type number
    E = 0,
    ---@type number
    END = 0,
    ---@type number
    ENTER = 0,
    ---@type number
    EQUAL = 0,
    ---@type number
    ESCAPE = 0,
    ---@type number
    F = 0,
    ---@type number
    F1 = 0,
    ---@type number
    F10 = 0,
    ---@type number
    F11 = 0,
    ---@type number
    F12 = 0,
    ---@type number
    F2 = 0,
    ---@type number
    F3 = 0,
    ---@type number
    F4 = 0,
    ---@type number
    F5 = 0,
    ---@type number
    F6 = 0,
    ---@type number
    F7 = 0,
    ---@type number
    F8 = 0,
    ---@type number
    F9 = 0,
    ---@type number
    FIRST = 0,
    ---@type number
    G = 0,
    ---@type number
    H = 0,
    ---@type number
    HOME = 0,
    ---@type number
    I = 0,
    ---@type number
    INS = 0,
    ---@type number
    INSERT = 0,
    ---@type number
    J = 0,
    ---@type number
    K = 0,
    ---@type number
    KEY0 = 0,
    ---@type number
    KEY1 = 0,
    ---@type number
    KEY2 = 0,
    ---@type number
    KEY3 = 0,
    ---@type number
    KEY4 = 0,
    ---@type number
    KEY5 = 0,
    ---@type number
    KEY6 = 0,
    ---@type number
    KEY7 = 0,
    ---@type number
    KEY8 = 0,
    ---@type number
    KEY9 = 0,
    ---@type number
    KP_5 = 0,
    ---@type number
    KP_DEL = 0,
    ---@type number
    KP_DOWNARROW = 0,
    ---@type number
    KP_END = 0,
    ---@type number
    KP_ENTER = 0,
    ---@type number
    KP_HOME = 0,
    ---@type number
    KP_INS = 0,
    ---@type number
    KP_LEFTARROW = 0,
    ---@type number
    KP_MINUS = 0,
    ---@type number
    KP_MULTIPLY = 0,
    ---@type number
    KP_PGDN = 0,
    ---@type number
    KP_PGUP = 0,
    ---@type number
    KP_PLUS = 0,
    ---@type number
    KP_RIGHTARROW = 0,
    ---@type number
    KP_SLASH = 0,
    ---@type number
    KP_UPARROW = 0,
    ---@type number
    L = 0,
    ---@type number
    LALT = 0,
    ---@type number
    LAST = 0,
    ---@type number
    LBRACKET = 0,
    ---@type number
    LCONTROL = 0,
    ---@type number
    LEFT = 0,
    ---@type number
    LEFTARROW = 0,
    ---@type number
    LSHIFT = 0,
    ---@type number
    LWIN = 0,
    ---@type number
    M = 0,
    ---@type number
    MINUS = 0,
    ---@type number
    N = 0,
    ---@type number
    NONE = 0,
    ---@type number
    NUMLOCK = 0,
    ---@type number
    NUMLOCKTOGGLE = 0,
    ---@type number
    O = 0,
    ---@type number
    P = 0,
    ---@type number
    PAD_0 = 0,
    ---@type number
    PAD_1 = 0,
    ---@type number
    PAD_2 = 0,
    ---@type number
    PAD_3 = 0,
    ---@type number
    PAD_4 = 0,
    ---@type number
    PAD_5 = 0,
    ---@type number
    PAD_6 = 0,
    ---@type number
    PAD_7 = 0,
    ---@type number
    PAD_8 = 0,
    ---@type number
    PAD_9 = 0,
    ---@type number
    PAD_DECIMAL = 0,
    ---@type number
    PAD_DIVIDE = 0,
    ---@type number
    PAD_ENTER = 0,
    ---@type number
    PAD_MINUS = 0,
    ---@type number
    PAD_MULTIPLY = 0,
    ---@type number
    PAD_PLUS = 0,
    ---@type number
    PAGEDOWN = 0,
    ---@type number
    PAGEUP = 0,
    ---@type number
    PAUSE = 0,
    ---@type number
    PERIOD = 0,
    ---@type number
    PGDN = 0,
    ---@type number
    PGUP = 0,
    ---@type number
    Q = 0,
    ---@type number
    R = 0,
    ---@type number
    RALT = 0,
    ---@type number
    RBRACKET = 0,
    ---@type number
    RCONTROL = 0,
    ---@type number
    RCTRL = 0,
    ---@type number
    RIGHT = 0,
    ---@type number
    RIGHTARROW = 0,
    ---@type number
    RSHIFT = 0,
    ---@type number
    RWIN = 0,
    ---@type number
    S = 0,
    ---@type number
    SCROLLLOCK = 0,
    ---@type number
    SCROLLLOCKTOGGLE = 0,
    ---@type number
    SEMICOLON = 0,
    ---@type number
    SHIFT = 0,
    ---@type number
    SLASH = 0,
    ---@type number
    SPACE = 0,
    ---@type number
    T = 0,
    ---@type number
    TAB = 0,
    ---@type number
    U = 0,
    ---@type number
    UP = 0,
    ---@type number
    UPARROW = 0,
    ---@type number
    V = 0,
    ---@type number
    W = 0,
    ---@type number
    X = 0,
    ---@type number
    Y = 0,
    ---@type number
    Z = 0,
    ---@type number
    ["["] = 0,
    ---@type number
    ["\\"] = 0,
    ---@type number
    ["]"] = 0,
    ---@type number
    ["`"] = 0,
}

MASK = {
    ---@type number
    ALL = 0,
    ---@type number
    BLOCKLOS = 0,
    ---@type number
    BLOCKLOS_AND_NPCS = 0,
    ---@type number
    CURRENT = 0,
    ---@type number
    DEADSOLID = 0,
    ---@type number
    NPCSOLID = 0,
    ---@type number
    NPCSOLID_BRUSHONLY = 0,
    ---@type number
    NPCWORLDSTATIC = 0,
    ---@type number
    OPAQUE = 0,
    ---@type number
    OPAQUE_AND_NPCS = 0,
    ---@type number
    PLAYERSOLID = 0,
    ---@type number
    PLAYERSOLID_BRUSHONLY = 0,
    ---@type number
    SHOT = 0,
    ---@type number
    SHOT_HULL = 0,
    ---@type number
    SHOT_PORTAL = 0,
    ---@type number
    SOLID = 0,
    ---@type number
    SOLID_BRUSHONLY = 0,
    ---@type number
    SPLITAREAPORTAL = 0,
    ---@type number
    VISIBLE = 0,
    ---@type number
    VISIBLE_AND_NPCS = 0,
    ---@type number
    WATER = 0,
}

MAT = {
    ---@type number
    ALIENFLESH = 0,
    ---@type number
    ANTLION = 0,
    ---@type number
    BLOODYFLESH = 0,
    ---@type number
    CLIP = 0,
    ---@type number
    COMPUTER = 0,
    ---@type number
    CONCRETE = 0,
    ---@type number
    DEFAULT = 0,
    ---@type number
    DIRT = 0,
    ---@type number
    EGGSHELL = 0,
    ---@type number
    FLESH = 0,
    ---@type number
    FOLIAGE = 0,
    ---@type number
    GLASS = 0,
    ---@type number
    GRASS = 0,
    ---@type number
    GRATE = 0,
    ---@type number
    METAL = 0,
    ---@type number
    PLASTIC = 0,
    ---@type number
    SAND = 0,
    ---@type number
    SLOSH = 0,
    ---@type number
    SNOW = 0,
    ---@type number
    TILE = 0,
    ---@type number
    VENT = 0,
    ---@type number
    WARPSHIELD = 0,
    ---@type number
    WOOD = 0,
}

MATERIAL = {
    ---@type number
    LINES = 0,
    ---@type number
    LINE_LOOP = 0,
    ---@type number
    LINE_STRIP = 0,
    ---@type number
    POINTS = 0,
    ---@type number
    POLYGON = 0,
    ---@type number
    QUADS = 0,
    ---@type number
    TRIANGLES = 0,
    ---@type number
    TRIANGLE_STRIP = 0,
}

MATERIAL_FOG = {
    ---@type number
    LINEAR = 0,
    ---@type number
    LINEAR_BELOW_FOG_Z = 0,
    ---@type number
    NONE = 0,
}

MIDI = {
    ---@type number
    AFTERTOUCH = 0,
    ---@type number
    CHANNEL_PRESSURE = 0,
    ---@type number
    CONTINUOUS_CONTROLLER = 0,
    ---@type number
    NOTE_OFF = 0,
    ---@type number
    NOTE_ON = 0,
    ---@type number
    PATCH_CHANGE = 0,
    ---@type number
    PITCH_BEND = 0,
}

MOUSE = {
    ---@type number
    ["4"] = 0,
    ---@type number
    ["5"] = 0,
    ---@type number
    COUNT = 0,
    ---@type number
    FIRST = 0,
    ---@type number
    LAST = 0,
    ---@type number
    LEFT = 0,
    ---@type number
    MIDDLE = 0,
    ---@type number
    MOUSE1 = 0,
    ---@type number
    MOUSE2 = 0,
    ---@type number
    MOUSE3 = 0,
    ---@type number
    MOUSE4 = 0,
    ---@type number
    MOUSE5 = 0,
    ---@type number
    MWHEELDOWN = 0,
    ---@type number
    MWHEELUP = 0,
    ---@type number
    RIGHT = 0,
    ---@type number
    WHEEL_DOWN = 0,
    ---@type number
    WHEEL_UP = 0,
}

MOVETYPE = {
    ---@type number
    CUSTOM = 0,
    ---@type number
    FLY = 0,
    ---@type number
    FLYGRAVITY = 0,
    ---@type number
    ISOMETRIC = 0,
    ---@type number
    LADDER = 0,
    ---@type number
    NOCLIP = 0,
    ---@type number
    NONE = 0,
    ---@type number
    OBSERVER = 0,
    ---@type number
    PUSH = 0,
    ---@type number
    STEP = 0,
    ---@type number
    VPHYSICS = 0,
    ---@type number
    WALK = 0,
}

NAV_CORNER = {
    ---@type number
    NORTH_EAST = 0,
    ---@type number
    NORTH_WEST = 0,
    ---@type number
    NUM_CORNERS = 0,
    ---@type number
    SOUTH_EAST = 0,
    ---@type number
    SOUTH_WEST = 0,
}

NAV_DIR = {
    ---@type number
    EAST = 0,
    ---@type number
    NORTH = 0,
    ---@type number
    SOUTH = 0,
    ---@type number
    WEST = 0,
}

NAV_MESH = {
    ---@type number
    AVOID = 0,
    ---@type number
    CLIFF = 0,
    ---@type number
    CROUCH = 0,
    ---@type number
    DONT_HIDE = 0,
    ---@type number
    FUNC_COST = 0,
    ---@type number
    HAS_ELEVATOR = 0,
    ---@type number
    INVALID = 0,
    ---@type number
    JUMP = 0,
    ---@type number
    NAV_BLOCKER = 0,
    ---@type number
    NO_HOSTAGES = 0,
    ---@type number
    NO_JUMP = 0,
    ---@type number
    NO_MERGE = 0,
    ---@type number
    OBSTACLE_TOP = 0,
    ---@type number
    PRECISE = 0,
    ---@type number
    RUN = 0,
    ---@type number
    STAIRS = 0,
    ---@type number
    STAND = 0,
    ---@type number
    STOP = 0,
    ---@type number
    TRANSIENT = 0,
    ---@type number
    WALK = 0,
}

NAV_TRAVERSE_TYPE = {
    ---@type number
    GO_EAST = 0,
    ---@type number
    GO_ELEVATOR_DOWN = 0,
    ---@type number
    GO_ELEVATOR_UP = 0,
    ---@type number
    GO_JUMP = 0,
    ---@type number
    GO_LADDER_DOWN = 0,
    ---@type number
    GO_LADDER_UP = 0,
    ---@type number
    GO_NORTH = 0,
    ---@type number
    GO_SOUTH = 0,
    ---@type number
    GO_WEST = 0,
}

NOTIFY = {
    ---@type number
    CLEANUP = 0,
    ---@type number
    ERROR = 0,
    ---@type number
    GENERIC = 0,
    ---@type number
    HINT = 0,
    ---@type number
    UNDO = 0,
}

PATTACH = {
    ---@type number
    ABSORIGIN = 0,
    ---@type number
    ABSORIGIN_FOLLOW = 0,
    ---@type number
    CUSTOMORIGIN = 0,
    ---@type number
    POINT = 0,
    ---@type number
    POINT_FOLLOW = 0,
    ---@type number
    WORLDORIGIN = 0,
}

RENDERFX = {
    ---@type number
    CLAMPMINSCALE = 0,
    ---@type number
    DISTORT = 0,
    ---@type number
    EXPLODE = 0,
    ---@type number
    FADEFAST = 0,
    ---@type number
    FADESLOW = 0,
    ---@type number
    FLICKERFAST = 0,
    ---@type number
    FLICKERSLOW = 0,
    ---@type number
    GLOWSHELL = 0,
    ---@type number
    HOLOGRAM = 0,
    ---@type number
    NODISSIPATION = 0,
    ---@type number
    NONE = 0,
    ---@type number
    PULSEFAST = 0,
    ---@type number
    PULSEFASTWIDE = 0,
    ---@type number
    PULSEFASTWIDER = 0,
    ---@type number
    PULSESLOW = 0,
    ---@type number
    PULSESLOWWIDE = 0,
    ---@type number
    RAGDOLL = 0,
    ---@type number
    RAIN = 0,
    ---@type number
    SNOW = 0,
    ---@type number
    SOLIDFAST = 0,
    ---@type number
    SOLIDSLOW = 0,
    ---@type number
    SPOTLIGHT = 0,
    ---@type number
    STROBEFAST = 0,
    ---@type number
    STROBEFASTER = 0,
    ---@type number
    STROBESLOW = 0,
}

RENDERGROUP = {
    ---@type number
    BOTH = 0,
    ---@type number
    OPAQUE = 0,
    ---@type number
    OPAQUE_BRUSH = 0,
    ---@type number
    OPAQUE_HUGE = 0,
    ---@type number
    OTHER = 0,
    ---@type number
    STATIC = 0,
    ---@type number
    STATIC_HUGE = 0,
    ---@type number
    TRANSLUCENT = 0,
    ---@type number
    VIEWMODEL = 0,
    ---@type number
    VIEWMODEL_TRANSLUCENT = 0,
}

RENDERMODE = {
    ---@type number
    ENVIROMENTAL = 0,
    ---@type number
    GLOW = 0,
    ---@type number
    NONE = 0,
    ---@type number
    NORMAL = 0,
    ---@type number
    TRANSADD = 0,
    ---@type number
    TRANSADDFRAMEBLEND = 0,
    ---@type number
    TRANSALPHA = 0,
    ---@type number
    TRANSALPHADD = 0,
    ---@type number
    TRANSCOLOR = 0,
    ---@type number
    TRANSTEXTURE = 0,
    ---@type number
    WORLDGLOW = 0,
}

SIM = {
    ---@type number
    GLOBAL_ACCELERATION = 0,
    ---@type number
    GLOBAL_FORCE = 0,
    ---@type number
    LOCAL_ACCELERATION = 0,
    ---@type number
    LOCAL_FORCE = 0,
    ---@type number
    NOTHING = 0,
}

SOLID = {
    ---@type number
    BBOX = 0,
    ---@type number
    BSP = 0,
    ---@type number
    CUSTOM = 0,
    ---@type number
    NONE = 0,
    ---@type number
    OBB = 0,
    ---@type number
    OBB_YAW = 0,
    ---@type number
    VPHYSICS = 0,
}

STENCIL = {
    ---@type number
    ALWAYS = 0,
    ---@type number
    DECR = 0,
    ---@type number
    DECRSAT = 0,
    ---@type number
    EQUAL = 0,
    ---@type number
    GREATER = 0,
    ---@type number
    GREATEREQUAL = 0,
    ---@type number
    INCR = 0,
    ---@type number
    INCRSAT = 0,
    ---@type number
    INVERT = 0,
    ---@type number
    KEEP = 0,
    ---@type number
    LESS = 0,
    ---@type number
    LESSEQUAL = 0,
    ---@type number
    NEVER = 0,
    ---@type number
    NOTEQUAL = 0,
    ---@type number
    REPLACE = 0,
    ---@type number
    ZERO = 0,
}

TEXFILTER = {
    ---@type number
    ANISOTROPIC = 0,
    ---@type number
    LINEAR = 0,
    ---@type number
    NONE = 0,
    ---@type number
    POINT = 0,
}

TEXT_ALIGN = {
    ---@type number
    BOTTOM = 0,
    ---@type number
    CENTER = 0,
    ---@type number
    LEFT = 0,
    ---@type number
    RIGHT = 0,
    ---@type number
    TOP = 0,
}

UNIT = {
    ---@type number
    FEET = 0,
    ---@type number
    GMOD_LENGTH = 0,
    ---@type number
    GMOD_MASS = 0,
    ---@type number
    GMOD_TIME = 0,
    ---@type number
    GRAM = 0,
    ---@type number
    HOUR = 0,
    ---@type number
    INCH = 0,
    ---@type number
    KILOGRAM = 0,
    ---@type number
    MACH = 0,
    ---@type number
    METER = 0,
    ---@type number
    MILE = 0,
    ---@type number
    MINUTE = 0,
    ---@type number
    NAUTICAL_MILE = 0,
    ---@type number
    OUNCE = 0,
    ---@type number
    POUND = 0,
    ---@type number
    SECOND = 0,
    ---@type number
    TON = 0,
    ---@type number
    YARD = 0,
}

VR = {
    ---@type string
    BOOLEAN_CHANGEWEAPON = '',
    ---@type string
    BOOLEAN_CHAT = '',
    ---@type string
    BOOLEAN_EXIT = '',
    ---@type string
    BOOLEAN_FLASHLIGHT = '',
    ---@type string
    BOOLEAN_HANDBRAKE = '',
    ---@type string
    BOOLEAN_JUMP = '',
    ---@type string
    BOOLEAN_LEFT_PICKUP = '',
    ---@type string
    BOOLEAN_PRIMARYFIRE = '',
    ---@type string
    BOOLEAN_RELOAD = '',
    ---@type string
    BOOLEAN_RIGHT_PICKUP = '',
    ---@type string
    BOOLEAN_SECONDARYFIRE = '',
    ---@type string
    BOOLEAN_SPAWNMENU = '',
    ---@type string
    BOOLEAN_SPRINT = '',
    ---@type string
    BOOLEAN_TURBO = '',
    ---@type string
    BOOLEAN_TURNLEFT = '',
    ---@type string
    BOOLEAN_TURNRIGHT = '',
    ---@type string
    BOOLEAN_TURRET = '',
    ---@type string
    BOOLEAN_UNDO = '',
    ---@type string
    BOOLEAN_USE = '',
    ---@type string
    BOOLEAN_WALK = '',
    ---@type string
    VECTOR1_FORWARD = '',
    ---@type string
    VECTOR1_PRIMARYFIRE = '',
    ---@type string
    VECTOR1_REVERSE = '',
    ---@type string
    VECTOR2_SMOOTHTURN = '',
    ---@type string
    VECTOR2_STEER = '',
    ---@type string
    VECTOR2_WALKDIRECTION = '',
}
