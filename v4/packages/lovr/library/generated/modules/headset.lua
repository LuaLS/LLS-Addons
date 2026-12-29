---@meta

lovr.headset = {}

---@overload fun(device?: Device, model: Model): boolean
---@param model Model
---@return boolean
function lovr.headset.animate(model) end

---@return ...([true]|[false,string])
function lovr.headset.connect() end

---@param device? Device
---@return number, number, number
function lovr.headset.getAngularVelocity(device) end

---@param device Device
---@param axis DeviceAxis
---@return ... number|nil
function lovr.headset.getAxis(device, axis) end

---@param device? Device
---@return number, boolean
function lovr.headset.getBattery(device) end

---@return number
function lovr.headset.getBoundsDepth() end

---@return number, number
function lovr.headset.getBoundsDimensions() end

---@return number
function lovr.headset.getBoundsWidth() end

---@return number, number
function lovr.headset.getClipDistance() end

---@return number
function lovr.headset.getDeltaTime() end

---@overload fun(model: Model): (number, number, number)
---@param device? Device
---@return number, number, number
function lovr.headset.getDirection(device) end

---@return number, number
function lovr.headset.getDisplayDimensions() end

---@return number
function lovr.headset.getDisplayHeight() end

---@return number
function lovr.headset.getDisplayWidth() end

---@return HeadsetDriver?, string
function lovr.headset.getDriver() end

---@return Lovr.Headset.GetFeatures.Features
function lovr.headset.getFeatures() end

---@return FoveationLevel, boolean
function lovr.headset.getFoveation() end

---@return Device[]
function lovr.headset.getHands() end

---@return Layer[]
function lovr.headset.getLayers() end

---@return userdata[]
function lovr.headset.getModelKeys() end

---@return string?
function lovr.headset.getName() end

---@overload fun(model: Model): (number, number, number, number)
---@param device? Device
---@return number, number, number, number
function lovr.headset.getOrientation(device) end

---@return Pass|nil
function lovr.headset.getPass() end

---@return PassthroughMode
function lovr.headset.getPassthrough() end

---@return table
function lovr.headset.getPassthroughModes() end

---@overload fun(model: Model): (number, number, number, number, number, number, number)
---@param device? Device
---@return number, number, number, number, number, number, number
function lovr.headset.getPose(device) end

---@overload fun(model: Model): (number, number, number)
---@param device? Device
---@return number, number, number
function lovr.headset.getPosition(device) end

---@return number|nil
function lovr.headset.getRefreshRate() end

---@return table|nil
function lovr.headset.getRefreshRates() end

---@overload fun(device: Device, t: table): number[][]|nil
---@param device Device
---@return number[][]|nil
function lovr.headset.getSkeleton(device) end

---@return Texture|nil
function lovr.headset.getTexture() end

---@return number
function lovr.headset.getTime() end

---@param device? Device
---@return number, number, number
function lovr.headset.getVelocity(device) end

---@param view number
---@return ...([number,number,number,number]|[nil,nil,nil,nil])
function lovr.headset.getViewAngles(view) end

---@return number
function lovr.headset.getViewCount() end

---@param view number
---@return ...([number,number,number,number,number,number,number]|[nil,nil,nil,nil,nil,nil,nil])
function lovr.headset.getViewPose(view) end

---@return boolean
function lovr.headset.isActive() end

---@param device Device
---@param button DeviceButton
---@return boolean|nil
function lovr.headset.isDown(device, button) end

---@return boolean
function lovr.headset.isFocused() end

---@return boolean
function lovr.headset.isMounted() end

---@return boolean
function lovr.headset.isSeated() end

---@param device Device
---@param button DeviceButton
---@return boolean|nil
function lovr.headset.isTouched(device, button) end

---@overload fun(model: Model): boolean
---@param device? Device
---@return boolean
function lovr.headset.isTracked(device) end

---@return boolean
function lovr.headset.isVisible() end

---@overload fun(texture: Texture, options?: Lovr.Headset.NewLayer.Options): Layer
---@overload fun(image: Image, options?: Lovr.Headset.NewLayer.Options): Layer
---@overload fun(images: table, options?: Lovr.Headset.NewLayer.Options): Layer
---@param width number
---@param height number
---@param options? Lovr.Headset.NewLayer.Options
---@return Layer
function lovr.headset.newLayer(width, height, options) end

---@overload fun(device?: Device): Model
---@param key userdata
---@return Model
function lovr.headset.newModel(key) end

function lovr.headset.pollEvents() end

---@overload fun()
---@param background Image|Image[]|Texture
function lovr.headset.setBackground(background) end

---@param device Device
---@param button DeviceButton
---@param down boolean
function lovr.headset.setButton(device, button, down) end

---@param near number
---@param far number
function lovr.headset.setClipDistance(near, far) end

---@overload fun(): boolean
---@param level FoveationLevel
---@param dynamic? boolean
---@return boolean
function lovr.headset.setFoveation(level, dynamic) end

---@overload fun(t: table)
---@param ... Layer
function lovr.headset.setLayers(...) end

---@overload fun(device: Device, orientation: quaternion)
---@param device Device
---@param angle number
---@param ax number
---@param ay number
---@param az number
function lovr.headset.setOrientation(device, angle, ax, ay, az) end

---@overload fun(transparent: boolean): boolean
---@overload fun(): boolean
---@param mode PassthroughMode
---@return boolean
function lovr.headset.setPassthrough(mode) end

---@overload fun(device: Device, position: vector, orientation: quaternion)
---@param device Device
---@param x number
---@param y number
---@param z number
---@param angle number
---@param ax number
---@param ay number
---@param az number
function lovr.headset.setPose(device, x, y, z, angle, ax, ay, az) end

---@overload fun(device: Device, position: vector)
---@param device Device
---@param x number
---@param y number
---@param z number
function lovr.headset.setPosition(device, x, y, z) end

---@param rate number
---@return boolean
function lovr.headset.setRefreshRate(rate) end

---@return ...([true]|[false,string])
function lovr.headset.start() end

function lovr.headset.stop() end

---@param device? Device
function lovr.headset.stopVibration(device) end

function lovr.headset.submit() end

---@return number
function lovr.headset.update() end

---@param device? Device
---@param strength? number
---@param duration? number
---@param frequency? number
---@return boolean
function lovr.headset.vibrate(device, strength, duration, frequency) end

---@param device Device
---@param button DeviceButton
---@return boolean
function lovr.headset.wasPressed(device, button) end

---@param device Device
---@param button DeviceButton
---@return boolean
function lovr.headset.wasReleased(device, button) end
