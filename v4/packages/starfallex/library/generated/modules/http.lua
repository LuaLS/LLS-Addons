---@meta

http = {}

---@param data string
---@return string
function http.base64Decode(data) end

---@param data string
---@return string
function http.base64Encode(data) end

---@return boolean
function http.canRequest() end

---@param url string
---@param callbackSuccess fun(body:string,length:number,headers:table,code:number)
---@param callbackFail? fun(reason:string)
---@param headers? table
function http.get(url, callbackSuccess, callbackFail, headers) end

---@return number
function http.getActiveRequests() end

---@return number
function http.getMaximumRequests() end

---@param url string
---@param payload table
---@param callbackSuccess fun(body:string,length:number,headers:table,code:number)
---@param callbackFail? fun(reason:string)
---@param headers? table
function http.post(url, payload, callbackSuccess, callbackFail, headers) end

---@param url string
---@param method string
---@param success? function
---@param failed? function
---@param body? string
---@param parameters? table
---@param type? string
---@param headers? table
---@param timeout? number
function http.request(url, method, success, failed, body, parameters, type, headers, timeout) end

---@param data string
---@return string
function http.urlDecode(data) end

---@param url string
---@return string
function http.urlDropboxToRaw(url) end

---@param data string
---@return string
function http.urlEncode(data) end

---@param url string
---@return string
function http.urlGithubToRaw(url) end

---@param url string
---@return string
function http.urlGoogleDriveToRaw(url) end
