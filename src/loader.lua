-- Rebirth Champions: Ultimate (v2.6.3) — Luau Module Loader (build e6ec98e4)
local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local HubConfig = {
    Title = "Rebirth Champions: Ultimate",
    Version = "v2.6.3",
    BuildHash = "e6ec98e4",
    AutoFarm = true,
    EspBoxes = true,
    SafeTeleportSpeed = 180,
}

local function InitializeModule()
    if not game:IsLoaded() then
        game.Loaded:Wait()
    end
    local lp = Players.LocalPlayer
    if lp and HubConfig.AutoFarm then
        RunService.Heartbeat:Connect(function() end)
    end
end

InitializeModule()
return HubConfig
