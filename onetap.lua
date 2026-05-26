--[[
    Script: One Tap FPS | V2 (Protected)
    Created by: 9.le
--]]

local _0x1 = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()
local _0x2 = _0x1:CreateWindow({Name = "One Tap FPS | V2", LoadingTitle = "Loading...", LoadingSubtitle = "by 9.le", Theme = "Default", KeySystem = false})

local _0x3, _0x4, _0x5, _0x6 = game:GetService("Players"), game:GetService("RunService"), workspace.CurrentCamera, 100
local _0x7, _0x8, _0x9 = false, false, false

local _0x10 = Drawing.new("Circle")
_0x10.Visible, _0x10.Radius, _0x10.Color, _0x10.Thickness, _0x10.Filled = false, _0x6, Color3.fromRGB(255,255,255), 1, false

_0x4.RenderStepped:Connect(function() _0x10.Position = Vector2.new(_0x5.ViewportSize.X/2, _0x5.ViewportSize.Y/2) end)

local function _0x11(_0x12)
    if _0x12 == _0x3.LocalPlayer then return end
    local function _0x13()
        if _0x12.Character then
            if _0x12.Character:FindFirstChild("9le_ESP") then _0x12.Character["9le_ESP"]:Destroy() end
            local _0x14 = Instance.new("Highlight", _0x12.Character)
            _0x14.Name = "9le_ESP"; _0x14.FillColor = Color3.fromRGB(255,0,0); _0x14.OutlineColor = Color3.fromRGB(255,255,255)
            _0x14.FillTransparency = 0.2; _0x14.OutlineTransparency = 0; _0x14.Adornee = _0x12.Character; _0x14.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
        end
    end
    _0x13(); _0x12.CharacterAdded:Connect(function() task.wait(0.5); if _0x9 then _0x13() end end)
end

local _0x15 = _0x2:CreateTab("Aimbot", "crosshair")
local _0x16 = _0x2:CreateTab("ESP", "eye")
local _0x17 = _0x2:CreateTab("Discord", "link")

_0x15:CreateToggle({Name = "Enable Aimbot", CurrentValue = false, Callback = function(v) _0x7 = v end})
_0x15:CreateToggle({Name = "Show POV", CurrentValue = false, Callback = function(v) _0x10.Visible = v end})
_0x15:CreateSlider({Name = "POV Size", Range = {10, 800}, Increment = 10, CurrentValue = 100, Callback = function(v) _0x6 = v; _0x10.Radius = v end})
_0x15:CreateToggle({Name = "Wall Check", CurrentValue = false, Callback = function(v) _0x8 = v end})

_0x16:CreateToggle({Name = "Enable ESP", CurrentValue = false, Callback = function(v) _0x9 = v; for _, p in pairs(_0x3:GetPlayers()) do if v then _0x11(p) else if p.Character and p.Character:FindFirstChild("9le_ESP") then p.Character["9le_ESP"]:Destroy() end end end end})

_0x17:CreateParagraph({Title = "Discord Server", Content = "https://discord.gg/hQNsp6MzR"})
_0x17:CreateButton({Name = "Copy Link", Callback = function() setclipboard("https://discord.gg/hQNsp6MzR") end})

_0x4.RenderStepped:Connect(function()
    if _0x7 then
        local _0x18, _0x19 = nil, math.huge; local _0x20 = Vector2.new(_0x5.ViewportSize.X/2, _0x5.ViewportSize.Y/2)
        for _, p in pairs(_0x3:GetPlayers()) do
            if p ~= _0x3.LocalPlayer and p.Character and p.Character:FindFirstChild("Head") and p.Character.Humanoid.Health > 0 then
                local _0x21, _0x22 = _0x5:WorldToViewportPoint(p.Character.Head.Position)
                local _0x23 = (Vector2.new(_0x21.X, _0x21.Y) - _0x20).Magnitude
                if _0x22 and _0x23 < _0x6 then
                    if _0x8 then
                        local _0x24 = Ray.new(_0x5.CFrame.Position, (p.Character.Head.Position - _0x5.CFrame.Position).Unit * 1000)
                        local _0x25 = workspace:FindPartOnRayWithIgnoreList(_0x24, {_0x3.LocalPlayer.Character})
                        if _0x25 and _0x25:IsDescendantOf(p.Character) and _0x23 < _0x19 then _0x19 = _0x23; _0x18 = p end
                    elseif _0x23 < _0x19 then _0x19 = _0x23; _0x18 = p end
                end
            end
        end
        if _0x18 then _0x5.CFrame = CFrame.new(_0x5.CFrame.Position, _0x18.Character.Head.Position) end
    end
end)
