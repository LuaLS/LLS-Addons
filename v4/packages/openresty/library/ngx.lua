---@meta _

---@alias ngx.result<T> [T] | [nil, string]
---@alias ngx.headers { [string]: string | string[] }
---@alias ngx.args string | table
---@alias ngx.output string | number | boolean | nil | lightuserdata | table

---@class ngx
---@field arg table Arguments in set handlers or the current chunk and end marker in body filters.
---@field ctx table Request-local data shared across phases.
---@field var { [string | integer]: string | nil } Nginx variables and indexed regex captures.
---@field header { [string]: string | string[] | number | nil } Outgoing response headers.
---@field status integer
---@field headers_sent boolean
---@field is_subrequest boolean
---@field null lightuserdata
---@field shared { [string]: ngx.shared.DICT }
---@field req ngx.req
---@field resp ngx.resp
---@field location ngx.location
---@field re ngx.re
---@field socket ngx.socket
---@field timer ngx.timer
---@field thread ngx.thread
---@field worker ngx.worker
---@field config ngx.config
---@field OK integer
---@field AGAIN integer
---@field DONE integer
---@field DECLINED integer
---@field ERROR integer
---@field HTTP_GET integer
---@field HTTP_POST integer
---@field HTTP_PUT integer
---@field HTTP_HEAD integer
---@field HTTP_DELETE integer
---@field HTTP_OPTIONS integer
---@field HTTP_MKCOL integer
---@field HTTP_COPY integer
---@field HTTP_MOVE integer
---@field HTTP_PROPFIND integer
---@field HTTP_PROPPATCH integer
---@field HTTP_LOCK integer
---@field HTTP_UNLOCK integer
---@field HTTP_PATCH integer
---@field HTTP_TRACE integer
---@field HTTP_CONTINUE integer
---@field HTTP_SWITCHING_PROTOCOLS integer
---@field HTTP_OK integer
---@field HTTP_CREATED integer
---@field HTTP_ACCEPTED integer
---@field HTTP_NO_CONTENT integer
---@field HTTP_PARTIAL_CONTENT integer
---@field HTTP_SPECIAL_RESPONSE integer
---@field HTTP_MOVED_PERMANENTLY integer
---@field HTTP_MOVED_TEMPORARILY integer
---@field HTTP_SEE_OTHER integer
---@field HTTP_PERMANENT_REDIRECT integer
---@field HTTP_NOT_MODIFIED integer
---@field HTTP_TEMPORARY_REDIRECT integer
---@field HTTP_BAD_REQUEST integer
---@field HTTP_UNAUTHORIZED integer
---@field HTTP_PAYMENT_REQUIRED integer
---@field HTTP_FORBIDDEN integer
---@field HTTP_NOT_FOUND integer
---@field HTTP_NOT_ALLOWED integer
---@field HTTP_NOT_ACCEPTABLE integer
---@field HTTP_REQUEST_TIMEOUT integer
---@field HTTP_CONFLICT integer
---@field HTTP_GONE integer
---@field HTTP_UPGRADE_REQUIRED integer
---@field HTTP_TOO_MANY_REQUESTS integer
---@field HTTP_ILLEGAL integer
---@field HTTP_CLOSE integer
---@field HTTP_INTERNAL_SERVER_ERROR integer
---@field HTTP_NOT_IMPLEMENTED integer
---@field HTTP_METHOD_NOT_IMPLEMENTED integer
---@field HTTP_BAD_GATEWAY integer
---@field HTTP_SERVICE_UNAVAILABLE integer
---@field HTTP_GATEWAY_TIMEOUT integer
---@field HTTP_VERSION_NOT_SUPPORTED integer
---@field HTTP_INSUFFICIENT_STORAGE integer
---@field STDERR integer
---@field EMERG integer
---@field ALERT integer
---@field CRIT integer
---@field ERR integer
---@field WARN integer
---@field NOTICE integer
---@field INFO integer
---@field DEBUG integer
ngx = {}

---Transfer control to another internal location.
---@param uri string
---@param args? ngx.args
function ngx.exec(uri, args) end

---Send a redirect response.
---@param uri string
---@param status? integer
function ngx.redirect(uri, status) end

---End the current handler with an Nginx status.
---@param status integer
function ngx.exit(status) end

---@return ...ngx.result<1>
function ngx.send_headers() end

---Write response data without a trailing newline.
---@param ... ngx.output
---@return ...ngx.result<1>
function ngx.print(...) end

---Write response data followed by a newline.
---@param ... ngx.output
---@return ...ngx.result<1>
function ngx.say(...) end

---@param level integer
---@param ... any
function ngx.log(level, ...) end

---@param wait? boolean
---@return ...ngx.result<1>
function ngx.flush(wait) end

---@return ...ngx.result<1>
function ngx.eof() end

---@param seconds number
function ngx.sleep(seconds) end

---@return string
function ngx.get_phase() end

---@param callback fun()
---@return ...ngx.result<1>
function ngx.on_abort(callback) end

---@param text string
---@param mode? integer
---@return string
function ngx.escape_uri(text, mode) end

---@param text string
---@return string
function ngx.unescape_uri(text) end

---@param args table
---@return string
function ngx.encode_args(args) end

---@param query string
---@param max_args? integer
---@return table
---@return 'truncated' | nil
function ngx.decode_args(query, max_args) end

---@param text string
---@param no_padding? boolean
---@return string
function ngx.encode_base64(text, no_padding) end

---@param text string
---@return string?
function ngx.decode_base64(text) end

---@param text string
---@return string?
function ngx.decode_base64mime(text) end

---@param text string
---@return integer
function ngx.crc32_long(text) end

---@param text string
---@return integer
function ngx.crc32_short(text) end

---@param text string
---@return string
function ngx.md5(text) end

---@param text string
---@return string
function ngx.md5_bin(text) end

---@param text string
---@return string
function ngx.sha1_bin(text) end

---@param text string
---@return string
function ngx.quote_sql_str(text) end

---@param key string
---@param text string
---@return string
function ngx.hmac_sha1(key, text) end

---@return string
function ngx.today() end

---@return string
function ngx.localtime() end

---@return string
function ngx.utctime() end

---@return integer
function ngx.time() end

---Read cached time in seconds, including the fractional part.
---@return number
function ngx.now() end

function ngx.update_time() end

---@param seconds number
---@return string
function ngx.cookie_time(seconds) end

---@param seconds number
---@return string
function ngx.http_time(seconds) end

---@param text string
---@return integer?
function ngx.parse_http_time(text) end
