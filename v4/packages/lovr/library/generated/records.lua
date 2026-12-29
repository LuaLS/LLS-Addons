---@meta

---@class Lovr.Audio.GetDevices.Devices
---@field id userdata
---@field name string
---@field default boolean

---@class Lovr.Audio.NewSource.Options
---@field decode? boolean
---@field spatial? boolean
---@field pitchable? boolean

---@class Lovr.Callbacks.Conf.T
---@field version string
---@field identity string
---@field saveprecedence boolean
---@field modules Lovr.Callbacks.Conf.T.Modules
---@field audio Lovr.Callbacks.Conf.T.Audio
---@field graphics Lovr.Callbacks.Conf.T.Graphics
---@field headset Lovr.Callbacks.Conf.T.Headset
---@field math Lovr.Callbacks.Conf.T.Math
---@field thread Lovr.Callbacks.Conf.T.Thread
---@field (get) window Lovr.Callbacks.Conf.T.Window
---@field (set) window Lovr.Callbacks.Conf.T.Window|nil|false

---@class Lovr.Callbacks.Conf.T.Modules
---@field audio boolean
---@field data boolean
---@field event boolean
---@field graphics boolean
---@field headset boolean
---@field math boolean
---@field physics boolean
---@field system boolean
---@field thread boolean
---@field timer boolean
---@field task boolean

---@class Lovr.Callbacks.Conf.T.Audio
---@field debug boolean
---@field samplerate? number
---@field start boolean
---@field reverb Lovr.Callbacks.Conf.T.Audio.Reverb

---@class Lovr.Callbacks.Conf.T.Audio.Reverb
---@field type ReverbType
---@field rays number
---@field bounces number
---@field duration number
---@field rate number

---@class Lovr.Callbacks.Conf.T.Graphics
---@field debug boolean
---@field vsync boolean
---@field stencil boolean
---@field antialias boolean
---@field hdr boolean
---@field shadercache boolean

---@class Lovr.Callbacks.Conf.T.Headset
---@field connect boolean
---@field start boolean
---@field supersample boolean|number
---@field seated boolean
---@field mask boolean
---@field antialias boolean
---@field stencil boolean
---@field submitdepth boolean
---@field overlay boolean|number
---@field debug boolean
---@field controllerskeleton ControllerSkeletonMode
---@field extensions? string[]

---@class Lovr.Callbacks.Conf.T.Math
---@field globals boolean

---@class Lovr.Callbacks.Conf.T.Thread
---@field workers number

---@class Lovr.Callbacks.Conf.T.Window
---@field width number
---@field height number
---@field centered boolean
---@field fullscreen boolean
---@field resizable boolean
---@field title string
---@field icon? string

---@class Lovr.Data.ModelData.GetMaterial.Properties
---@field color number[]
---@field glow number[]
---@field uvShift number[]
---@field uvScale number[]
---@field metalness number
---@field roughness number
---@field clearcoat number
---@field clearcoatRoughness number
---@field occlusionStrength number
---@field normalScale number
---@field alphaCutoff number
---@field texture number|nil
---@field glowTexture number|nil
---@field occlusionTexture number|nil
---@field metalnessTexture number|nil
---@field roughnessTexture number|nil
---@field clearcoatTexture number|nil
---@field normalTexture number|nil

---@class Lovr.Graphics.Buffer.GetFormat.Format
---@field name string
---@field type any
---@field offset number
---@field length number
---@field stride number

---@class Lovr.Graphics.Mesh.GetVertexFormat.Format
---@field [1] string
---@field [2] DataType
---@field [3] number

---@class Lovr.Graphics.Pass.GetCanvas.Canvas
---@field depth any
---@field samples number

---@class Lovr.Graphics.Pass.GetStats.Stats
---@field draws number
---@field computes number
---@field drawsCulled number
---@field cpuMemoryReserved number
---@field cpuMemoryUsed number
---@field submitTime number
---@field gpuTime number

---@class Lovr.Graphics.Pass.SetCanvas.Canvas
---@field depth? any
---@field samples? number

---@class Lovr.Graphics.GetDevice.Device
---@field id number
---@field vendor number
---@field name string
---@field renderer string
---@field subgroupSize number
---@field discrete boolean

---@class Lovr.Graphics.GetFeatures.Features
---@field textureBC boolean
---@field textureASTC boolean
---@field wireframe boolean
---@field depthClamp boolean
---@field depthResolve boolean
---@field raytracing boolean
---@field indirectDrawFirstInstance boolean
---@field float64 boolean
---@field int64 boolean
---@field int16 boolean

---@class Lovr.Graphics.GetLimits.Limits
---@field textureSize2D number
---@field textureSize3D number
---@field textureSizeCube number
---@field textureLayers number
---@field textureSamples number
---@field renderSize table
---@field uniformBuffersPerStage number
---@field storageBuffersPerStage number
---@field sampledTexturesPerStage number
---@field storageTexturesPerStage number
---@field samplersPerStage number
---@field resourcesPerShader number
---@field uniformBufferRange number
---@field storageBufferRange number
---@field uniformBufferAlign number
---@field storageBufferAlign number
---@field vertexAttributes number
---@field vertexBufferStride number
---@field vertexShaderOutputs number
---@field clipDistances number
---@field cullDistances number
---@field clipAndCullDistances number
---@field workgroupCount table
---@field workgroupSize table
---@field totalWorkgroupSize number
---@field computeSharedMemory number
---@field indirectDrawCount number
---@field instances number
---@field anisotropy number
---@field pointSize number

---@class Lovr.Graphics.GetStats.Stats
---@field bufferMemory number
---@field textureMemory number
---@field memoryBudget number
---@field memoryUsage number

---@class Lovr.Graphics.NewBuffer.Format
---@field layout? DataLayout
---@field stride? number

---@class Lovr.Graphics.NewMaterial.Properties
---@field color? number[]
---@field glow? number[]
---@field uvShift? number[]
---@field uvScale? number[]
---@field metalness? number
---@field roughness? number
---@field clearcoat? number
---@field clearcoatRoughness? number
---@field occlusionStrength? number
---@field normalScale? number
---@field alphaCutoff? number
---@field texture? Texture
---@field glowTexture? Texture
---@field metalnessTexture? Texture
---@field roughnessTexture? Texture
---@field clearcoatTexture? Texture
---@field occlusionTexture? Texture
---@field normalTexture? Texture

---@class Lovr.Graphics.NewMesh.Options
---@field storage? MeshStorage
---@field raytracer? Lovr.Graphics.NewMesh.Options.Raytracer

---@class Lovr.Graphics.NewMesh.Options.Raytracer
---@field dynamic? boolean
---@field fasttrace? boolean
---@field fastbuild? boolean
---@field compress? boolean

---@class Lovr.Graphics.NewModel.Options
---@field mipmaps? boolean
---@field materials? boolean
---@field raytracer? Lovr.Graphics.NewModel.Options.Raytracer

---@class Lovr.Graphics.NewModel.Options.Raytracer
---@field dynamic? boolean
---@field fasttrace? boolean
---@field fastbuild? boolean
---@field compress? boolean

---@class Lovr.Graphics.NewPass.Canvas
---@field depth? Lovr.Graphics.NewPass.Canvas.Depth
---@field samples? number

---@class Lovr.Graphics.NewPass.Canvas.Depth
---@field format? TextureFormat
---@field texture? Texture

---@class Lovr.Graphics.NewRaytracer.Options
---@field dynamic? boolean
---@field fasttrace? boolean
---@field fastbuild? boolean
---@field compress? boolean

---@class Lovr.Graphics.NewSampler.Parameters
---@field filter? Lovr.Graphics.NewSampler.Parameters.Filter|FilterMode
---@field wrap? Lovr.Graphics.NewSampler.Parameters.Wrap|WrapMode
---@field compare? CompareMode
---@field anisotropy? number
---@field mipmaprange? table

---@class Lovr.Graphics.NewSampler.Parameters.Filter
---@field [1]? FilterMode
---@field [2]? FilterMode
---@field [3]? FilterMode

---@class Lovr.Graphics.NewSampler.Parameters.Wrap
---@field [1]? WrapMode
---@field [2]? WrapMode
---@field [3]? WrapMode

---@class Lovr.Graphics.NewShader.Options
---@field flags? table
---@field label? string
---@field raw? boolean

---@class Lovr.Graphics.NewTexture.Options
---@field type? TextureType
---@field format? TextureFormat
---@field linear? boolean
---@field samples? number
---@field mipmaps? boolean|number
---@field usage? TextureUsage[]
---@field label? string

---@class Lovr.Graphics.NewTextureView.Options
---@field type? TextureType
---@field layer? number
---@field layercount? number
---@field mipmap? number
---@field mipmapcount? number
---@field label? string

---@class Lovr.Headset.GetFeatures.Features
---@field battery boolean
---@field overlay boolean
---@field proximity boolean
---@field passthrough boolean
---@field refreshRate boolean
---@field depthSubmission boolean
---@field eyeTracking boolean
---@field handTracking boolean
---@field handTrackingElbow boolean
---@field keyboardTracking boolean
---@field viveTrackers boolean
---@field handModel boolean
---@field controllerModel boolean
---@field controllerSkeleton boolean
---@field cubeBackground boolean
---@field equirectBackground boolean
---@field layerColor boolean
---@field layerCurve boolean
---@field layerDepthTest boolean
---@field layerFilter boolean

---@class Lovr.Headset.NewLayer.Options
---@field stereo? boolean
---@field static? boolean
---@field transparent? boolean
---@field filter? boolean

---@class Lovr.Physics.World.GetCallbacks.Callbacks
---@field filter function|nil
---@field enter function|nil
---@field exit function|nil
---@field contact function|nil

---@class Lovr.Physics.World.SetCallbacks.Callbacks
---@field filter? fun(a:Collider,b:Collider):boolean
---@field enter? fun(a:Collider,b:Collider,contact:Contact)
---@field exit? fun(a:Collider,b:Collider,contact:Contact)
---@field contact? fun(a:Collider,b:Collider,contact:Contact)

---@class Lovr.Physics.NewWorld.Settings
---@field tags? table
---@field staticTags? table
---@field maxColliders? number
---@field threadSafe? boolean
---@field allowSleep? boolean
---@field stabilization? number
---@field maxOverlap? number
---@field restitutionThreshold? number
---@field velocitySteps? number
---@field positionSteps? number

---@class Lovr.System.OpenWindow.Options
---@field width? number
---@field height? number
---@field fullscreen? boolean
---@field resizable? boolean
---@field title? string
---@field icon? string
