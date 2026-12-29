---@meta

---@alias Lovr.CastCallback fun(collider:Collider, shape:Shape, x:number, y:number, z:number, nx:number, ny:number, nz:number, triangle:number?, fraction:number):number?
---@alias Lovr.OverlapCallback fun(collider:Collider, shape:Shape, x:number, y:number, z:number, nx:number, ny:number, nz:number, triangle:number?):boolean?

---@alias AnimationProperty
---| "translation"
---| "rotation"
---| "scale"
---| "weights"

---@alias AttributeType
---| "i8"
---| "u8"
---| "i16"
---| "u16"
---| "i32"
---| "u32"
---| "f32"

---@alias AudioMaterial
---| "generic"
---| "brick"
---| "carpet"
---| "ceramic"
---| "concrete"
---| "glass"
---| "gravel"
---| "metal"
---| "plaster"
---| "rock"
---| "wood"

---@alias AudioShareMode
---| "shared"
---| "exclusive"

---@alias AudioType
---| "playback"
---| "capture"

---@alias BlendAlphaMode
---| "alphamultiply"
---| "premultiplied"

---@alias BlendFactor
---| "zero"
---| "one"
---| "srccolor"
---| "oneminussrccolor"
---| "srcalpha"
---| "oneminussrcalpha"
---| "dstcolor"
---| "oneminusdstcolor"
---| "dstalpha"
---| "oneminusdstalpha"
---| "srcalphasaturated"

---@alias BlendMode
---| "alpha"
---| "add"
---| "subtract"
---| "multiply"
---| "lighten"
---| "darken"
---| "screen"
---| "none"

---@alias BlendOp
---| "add"
---| "subtract"
---| "reversesubtract"
---| "min"
---| "max"

---@alias BufferLayout
---| "packed"
---| "std140"
---| "std430"

---@alias ChannelLayout
---| "mono"
---| "stereo"
---| "ambisonic"

---@alias CompareMode
---| "none"
---| "equal"
---| "notequal"
---| "less"
---| "lequal"
---| "greater"
---| "gequal"

---@alias ControllerSkeletonMode
---| "none"
---| "controller"
---| "natural"

---@alias CullMode
---| "none"
---| "front"
---| "back"

---@alias DataLayout
---| "packed"
---| "std140"
---| "std430"

---@alias DataType
---| "i8x4"
---| "u8x4"
---| "sn8x4"
---| "un8x4"
---| "sn10x3"
---| "un10x3"
---| "i16"
---| "i16x2"
---| "i16x4"
---| "u16"
---| "u16x2"
---| "u16x4"
---| "sn16x2"
---| "sn16x4"
---| "un16x2"
---| "un16x4"
---| "i32"
---| "i32x2"
---| "i32x3"
---| "i32x4"
---| "u32"
---| "u32x2"
---| "u32x3"
---| "u32x4"
---| "f16x2"
---| "f16x4"
---| "f32"
---| "f32x2"
---| "f32x3"
---| "f32x4"
---| "mat2"
---| "mat3"
---| "mat4"
---| "index16"
---| "index32"

---@alias DefaultAttribute
---| "position"
---| "normal"
---| "uv"
---| "color"
---| "tangent"
---| "joints"
---| "weights"

---@alias DefaultShader
---| "unlit"
---| "normal"
---| "font"
---| "cubemap"
---| "equirect"
---| "fill"
---| "fillarray"

---@alias Device
---| "head"
---| "floor"
---| "hand/left"
---| "hand/right"
---| "hand/left/grip"
---| "hand/right/grip"
---| "hand/left/point"
---| "hand/right/point"
---| "hand/left/pinch"
---| "hand/right/pinch"
---| "hand/left/poke"
---| "hand/right/poke"
---| "hand/left/palm"
---| "hand/right/palm"
---| "elbow/left"
---| "elbow/right"
---| "shoulder/left"
---| "shoulder/right"
---| "chest"
---| "waist"
---| "knee/left"
---| "knee/right"
---| "foot/left"
---| "foot/right"
---| "camera"
---| "keyboard"
---| "stylus"
---| "eye/left"
---| "eye/right"
---| "eye/gaze"
---| "body"
---| "left"
---| "right"

---@alias DeviceAxis
---| "trigger"
---| "thumbstick"
---| "thumbrest"
---| "touchpad"
---| "grip"
---| "nib"

---@alias DeviceButton
---| "trigger"
---| "thumbstick"
---| "thumbrest"
---| "thumbtap"
---| "touchpad"
---| "grip"
---| "menu"
---| "a"
---| "b"
---| "x"
---| "y"
---| "dpup"
---| "dpdown"
---| "dpleft"
---| "dpright"
---| "bumper"
---| "nib"

---@alias DisplayType
---| "headset"
---| "window"

---@alias DrawMode
---| "points"
---| "lines"
---| "triangles"

---@alias DrawStyle
---| "fill"
---| "line"

---@alias Effect
---| "absorption"
---| "attenuation"
---| "occlusion"
---| "reverb"
---| "spatialization"
---| "transmission"

---@alias EventType
---| "quit"
---| "restart"
---| "visible"
---| "focus"
---| "mount"
---| "recenter"
---| "modelschanged"
---| "resize"
---| "keypressed"
---| "keyreleased"
---| "textinput"
---| "mousepressed"
---| "mousereleased"
---| "mousemoved"
---| "wheelmoved"
---| "threaderror"
---| "filechanged"
---| "permission"

---@alias FileAction
---| "create"
---| "delete"
---| "modify"
---| "rename"

---@alias FilterMode
---| "nearest"
---| "linear"

---@alias FoveationLevel
---| "none"
---| "low"
---| "medium"
---| "high"

---@alias HeadsetDriver
---| "simulator"
---| "openxr"

---@alias HeadsetOrigin
---| "head"
---| "floor"

---@alias HorizontalAlign
---| "left"
---| "center"
---| "right"

---@alias JointType
---| "weld"
---| "ball"
---| "cone"
---| "distance"
---| "hinge"
---| "slider"

---@alias KeyCode
---| "a"
---| "b"
---| "c"
---| "d"
---| "e"
---| "f"
---| "g"
---| "h"
---| "i"
---| "j"
---| "k"
---| "l"
---| "m"
---| "n"
---| "o"
---| "p"
---| "q"
---| "r"
---| "s"
---| "t"
---| "u"
---| "v"
---| "w"
---| "x"
---| "y"
---| "z"
---| "0"
---| "1"
---| "2"
---| "3"
---| "4"
---| "5"
---| "6"
---| "7"
---| "8"
---| "9"
---| "space"
---| "return"
---| "tab"
---| "escape"
---| "backspace"
---| "up"
---| "down"
---| "left"
---| "right"
---| "home"
---| "end"
---| "pageup"
---| "pagedown"
---| "insert"
---| "delete"
---| "f1"
---| "f2"
---| "f3"
---| "f4"
---| "f5"
---| "f6"
---| "f7"
---| "f8"
---| "f9"
---| "f10"
---| "f11"
---| "f12"
---| "`"
---| "-"
---| "="
---| "["
---| "]"
---| "\\"
---| ";"
---| "'"
---| ","
---| "."
---| "/"
---| "kp0"
---| "kp1"
---| "kp2"
---| "kp3"
---| "kp4"
---| "kp5"
---| "kp6"
---| "kp7"
---| "kp8"
---| "kp9"
---| "kp."
---| "kp/"
---| "kp*"
---| "kp-"
---| "kp+"
---| "kpenter"
---| "kp="
---| "lctrl"
---| "lshift"
---| "lalt"
---| "lgui"
---| "rctrl"
---| "rshift"
---| "ralt"
---| "rgui"
---| "capslock"
---| "scrolllock"
---| "numlock"

---@alias MeshStorage
---| "cpu"
---| "gpu"

---@alias ModelDrawMode
---| "points"
---| "lines"
---| "linestrip"
---| "lineloop"
---| "triangles"
---| "strip"
---| "fan"

---@alias MotorMode
---| "off"
---| "velocity"
---| "position"

---@alias MouseMode
---| "normal"
---| "relative"

---@alias OpenMode
---| "r"
---| "w"
---| "a"

---@alias OriginType
---| "root"
---| "parent"

---@alias PassthroughMode
---| "opaque"
---| "blend"
---| "add"

---@alias Permission
---| "audiocapture"

---@alias ProjectionType
---| "matrix"
---| "orthographic"
---| "perspective"
---| "asymmetric"

---@alias ReverbMode
---| "listener"
---| "source"

---@alias ReverbType
---| "none"
---| "convolution"
---| "parametric"

---@alias SampleFormat
---| "f32"
---| "i16"

---@alias ShaderFlag
---| "pointSize"
---| "passColor"
---| "materialColor"
---| "vertexColors"
---| "uvTransform"
---| "alphaCutoff"
---| "glow"
---| "normalMap"
---| "vertexTangents"
---| "colorTexture"
---| "glowTexture"
---| "metalnessTexture"
---| "roughnessTexture"
---| "ambientOcclusion"
---| "clearcoatTexture"
---| "tonemap"

---@alias ShaderStage
---| "vertex"
---| "pixel"
---| "compute"

---@alias ShaderType
---| "graphics"
---| "compute"

---@alias ShapeType
---| "box"
---| "sphere"
---| "capsule"
---| "cylinder"
---| "convex"
---| "mesh"
---| "terrain"

---@alias SmoothMode
---| "step"
---| "linear"
---| "cubic"

---@alias StackType
---| "transform"
---| "state"

---@alias StencilAction
---| "keep"
---| "zero"
---| "replace"
---| "increment"
---| "decrement"
---| "incrementwrap"
---| "decrementwrap"
---| "invert"

---@alias TextureFeature
---| "sample"
---| "render"
---| "storage"
---| "blit"

---@alias TextureFormat
---| "r8"
---| "rg8"
---| "rgba8"
---| "bgra8"
---| "r16"
---| "rg16"
---| "rgba16"
---| "r16f"
---| "rg16f"
---| "rgba16f"
---| "r32f"
---| "rg32f"
---| "rgba32f"
---| "rgb565"
---| "rgb5a1"
---| "rgb10a2"
---| "rg11b10f"
---| "d16"
---| "d24"
---| "d32f"
---| "d24s8"
---| "d32fs8"
---| "bc1"
---| "bc2"
---| "bc3"
---| "bc4u"
---| "bc4s"
---| "bc5u"
---| "bc5s"
---| "bc6uf"
---| "bc6sf"
---| "bc7"
---| "astc4x4"
---| "astc5x4"
---| "astc5x5"
---| "astc6x5"
---| "astc6x6"
---| "astc8x5"
---| "astc8x6"
---| "astc8x8"
---| "astc10x5"
---| "astc10x6"
---| "astc10x8"
---| "astc10x10"
---| "astc12x10"
---| "astc12x12"

---@alias TextureType
---| "2d"
---| "3d"
---| "cube"
---| "array"

---@alias TextureUsage
---| "sample"
---| "render"
---| "storage"
---| "transfer"

---@alias TimeUnit
---| "seconds"
---| "frames"

---@alias VerticalAlign
---| "top"
---| "middle"
---| "bottom"

---@alias VolumeUnit
---| "linear"
---| "db"

---@alias Winding
---| "counterclockwise"
---| "clockwise"

---@alias WrapMode
---| "clamp"
---| "repeat"
---| "mirror"
---| "border"
