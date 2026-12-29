---@meta _

---@class ngx.req
local req = {}

---@return boolean
function req.is_internal() end

---@return number
function req.start_time() end

---@return number?
function req.http_version() end

---@param no_request_line? boolean
---@return string
function req.raw_header(no_request_line) end

---@return string
function req.get_method() end

---@param method_id integer
function req.set_method(method_id) end

---@param uri string
---@param jump? boolean
---@param binary? boolean
function req.set_uri(uri, jump, binary) end

---@param args ngx.args
function req.set_uri_args(args) end

---Read query parameters, optionally reusing the supplied table.
---@param max_args? integer
---@param tab? table
---@return table
---@return 'truncated' | nil
function req.get_uri_args(max_args, tab) end

---Parse a buffered form body. A truncated result can contain partial data.
---@param max_args? integer
---@return table?
---@return string?
function req.get_post_args(max_args) end

---@param max_headers? integer
---@param raw? boolean
---@return { [string]: string | string[] }
---@return 'truncated' | nil
function req.get_headers(max_headers, raw) end

---@param name string
---@param value string | number | string[] | nil
function req.set_header(name, value) end

---@param name string
function req.clear_header(name) end

function req.read_body() end

function req.discard_body() end

---Read the in-memory body after read_body.
---@param max_bytes? integer
---@return string?
function req.get_body_data(max_bytes) end

---Get the path when the request body was buffered on disk.
---@return string?
function req.get_body_file() end

---@param data string
function req.set_body_data(data) end

---@param path string
---@param auto_clean? boolean
function req.set_body_file(path, auto_clean) end

---@param buffer_size? integer
function req.init_body(buffer_size) end

---@param chunk string
function req.append_body(chunk) end

function req.finish_body() end

---The raw socket also permits sending data.
---@overload fun(raw: true): ...ngx.result<ngx.socket.raw>
---@param raw? boolean
---@return ...ngx.result<ngx.socket.reader>
function req.socket(raw) end

---@class ngx.resp
local resp = {}

---@param max_headers? integer
---@param raw? boolean
---@return { [string]: string | string[] }
---@return 'truncated' | nil
function resp.get_headers(max_headers, raw) end

---@class ngx.location.options
---@field args? ngx.args
---@field vars? table<string, string>
---@field share_all_vars? boolean
---@field copy_all_vars? boolean
---@field always_forward_body? boolean
---@field method? integer
---@field body? string
---@field ctx? table

---@class ngx.location.response
---@field status integer
---@field body string
---@field header ngx.headers
---@field truncated boolean

---@class ngx.location
local location = {}

---@param uri string
---@param options? ngx.location.options
---@return ngx.location.response
function location.capture(uri, options) end

---Return one response per subrequest in input order.
---@param requests ([string] | [string, ngx.location.options])[]
---@return ...: ngx.location.response
function location.capture_multi(requests) end
