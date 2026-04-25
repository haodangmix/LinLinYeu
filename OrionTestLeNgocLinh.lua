local OrionLib = loadstring(game:HttpGet(('https://raw.githubusercontent.com/jensonhirst/Orion/main/source')))()

local Window = OrionLib:MakeWindow({
    Name = "Le Ngoc Linh",
    HidePremium = false,
    SaveConfig = true,
    ConfigFolder = "OrionTest"
})

local Tab = Window:MakeTab({
    Name = "Tab Lag",
    Icon = "rbxassetid://4483345998",
    PremiumOnly = false
})

local Section = Tab:AddSection({
    Name = "GPU Settings"
})

-- =========================
-- 🔧 FIX LAG (MƯỢT)
-- =========================
local FixLagEnabled = false
local FixConnection = nil

Section:AddToggle({
    Name = "Giảm chất lượng đồ họa (Mượt)",
    Default = false,
    Callback = function(Value)
        FixLagEnabled = Value

        if FixLagEnabled then
            local function Optimize(v)
                pcall(function()
                    if v:IsA("BasePart") then
                        v.Material = Enum.Material.Plastic
                        v.Reflectance = 0
                        v.CastShadow = false
                    elseif v:IsA("ParticleEmitter") or v:IsA("Trail") then
                        v.Enabled = false
                    elseif v:IsA("PointLight") or v:IsA("SpotLight") or v:IsA("SurfaceLight") then
                        v.Enabled = false
                    elseif v:IsA("Explosion") then
                        v.Visible = false
                    end
                end)
            end

            for _, v in pairs(workspace:GetDescendants()) do
                Optimize(v)
            end

            FixConnection = workspace.DescendantAdded:Connect(function(v)
                Optimize(v)
            end)

            local Lighting = game:GetService("Lighting")
            Lighting.GlobalShadows = false
            Lighting.FogEnd = 9e9
            Lighting.Brightness = 0

            for _, v in pairs(Lighting:GetChildren()) do
                if v:IsA("PostEffect") then
                    v.Enabled = false
                end
            end

        else
            if FixConnection then
                FixConnection:Disconnect()
                FixConnection = nil
            end
        end
    end
})

-- =========================
-- 🔥 XÓA TEXTURE (MƯỢT)
-- =========================
local TextureEnabled = false
local TextureConnection = nil

Section:AddToggle({
    Name = "Xóa texture (Mượt)",
    Default = false,
    Callback = function(Value)
        TextureEnabled = Value

        if TextureEnabled then
            local function RemoveTexture(v)
                pcall(function()
                    if v:IsA("Decal") or v:IsA("Texture") then
                        v:Destroy()
                    elseif v:IsA("SpecialMesh") then
                        v.TextureId = ""
                    end
                end)
            end

            for _, v in pairs(workspace:GetDescendants()) do
                RemoveTexture(v)
            end

            TextureConnection = workspace.DescendantAdded:Connect(function(v)
                RemoveTexture(v)
            end)

        else
            if TextureConnection then
                TextureConnection:Disconnect()
                TextureConnection = nil
            end
        end
    end
})

-- =========================
-- 🌑 TẮT BÓNG (MƯỢT)
-- =========================
local ShadowEnabled = false
local ShadowConnection = nil

Section:AddToggle({
    Name = "Tắt bóng",
    Default = false,
    Callback = function(Value)
        ShadowEnabled = Value

        if ShadowEnabled then
            local function RemoveShadow(v)
                pcall(function()
                    if v:IsA("BasePart") then
                        v.CastShadow = false
                    end
                end)
            end

            for _, v in pairs(workspace:GetDescendants()) do
                RemoveShadow(v)
            end

            ShadowConnection = workspace.DescendantAdded:Connect(function(v)
                RemoveShadow(v)
            end)

            game:GetService("Lighting").GlobalShadows = false

        else
            if ShadowConnection then
                ShadowConnection:Disconnect()
                ShadowConnection = nil
            end
        end
    end
})

-- 🔔 CHỈ 1 THÔNG BÁO DUY NHẤT
OrionLib:MakeNotification({
    Name = "Le Ngoc Linh",
    Content = "Hao Dang x Le Linh",
    Time = 4
})

OrionLib:Init()                            if v:IsA("Decal") or v:IsA("Texture") then
                                v:Destroy()
                            end

                            -- Mesh bỏ texture
                            if v:IsA("SpecialMesh") then
                                v.TextureId = ""
                            end

                        end

                    end)

                    task.wait(3)
                end
            end)

        else
            OrionLib:MakeNotification({
                Name = "Texture",
                Content = "Không thể hoàn tác texture (cần rejoin)",
                Time = 3
            })
        end
    end
})

OrionLib:Init()
