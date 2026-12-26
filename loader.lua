--[[
    marvin hub — basketball
    loader: pulls the ui lib and the core, then hands them to each other.

    loadstring(game:HttpGet("https://raw.githubusercontent.com/heyAnonymousGuy/marvin-hub/main/loader.lua"))()
]]

local BASE = "https://raw.githubusercontent.com/heyAnonymousGuy/marvin-hub/main"
local CORE_URL = BASE .. "/pb-core.lua"
local UI_URL = BASE .. "/oklo-uilib/OkloUI.luau"

local function shared()
    local ok, env = pcall(getgenv)
    return if ok and type(env) == "table" then env else _G
end

local function fetch(url)
    local ok, response = pcall(function()
        return (request or http_request)({ Url = url, Method = "GET" })
    end)
    if ok and type(response) == "table" and type(response.Body) == "string" and response.Body ~= "" and (tonumber(response.StatusCode) or 200) < 400 then
        return response.Body
    end
    local got, body = pcall(function()
        return game:HttpGet(url)
    end)
    return if got and type(body) == "string" and body ~= "" then body else nil
end

local function compile(source, name)
    local chunk, problem = loadstring(source, name)
    if not chunk then
        error(("marvin hub loader: could not compile %s: %s"):format(name, tostring(problem)), 0)
    end
    return chunk
end

local env = shared()

local uiSource = fetch(UI_URL)
if uiSource then
    env.__OkloUiPrefetch = uiSource
end

local coreSource = fetch(CORE_URL)
if not coreSource then
    env.__OkloUiPrefetch = nil
    error("marvin hub loader: could not download pb-core.lua, github may be rate limiting", 0)
end

local Loader = {
    teleport = function(callback: () -> ())
        if type(callback) == "function" then
            callback()
        end
    end,
}

return compile(coreSource, "pb-core")(Loader)
