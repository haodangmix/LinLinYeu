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

-- Toggle 1: Giảm chất lượng đồ họa
local FixLagEnabled = false

Section:AddToggle({
    Name = "Giảm chất lượng đồ họa",
    Default = false,
    Callback = function(Value)
        FixLagEnabled = Value

        if FixLagEnabled then
            OrionLib:MakeNotification({
                Name = "Giảm chất lượng đồ họa",
                Content = "Đã bật tối ưu",
                Time = 3
            })

            task.spawn(function()
                while FixLagEnabled do
                    pcall(function()

                        for _, v in pairs(game:GetDescendants()) do

                            if v:IsA("BasePart") then
                                v.Material = Enum.Material.Plastic
                                v.Reflectance = 0
                                v.CastShadow = false
                            end

                            if v:IsA("ParticleEmitter") or v:IsA("Trail") then
                                v.Enabled = false
                            end

                            if v:IsA("PointLight") or v:IsA("SpotLight") or v:IsA("SurfaceLight") then
                                v.Enabled = false
                            end

                            if v:IsA("Explosion") then
                                v.Visible = false
                            end

                        end

                        local Lighting = game:GetService("Lighting")
                        Lighting.GlobalShadows = false
                        Lighting.FogEnd = 9e9
                        Lighting.Brightness = 0

                        for _, v in pairs(Lighting:GetChildren()) do
                            if v:IsA("PostEffect") then
                                v.Enabled = false
                            end
                        end

                    end)

                    task.wait(3)
                end
            end)

        else
            OrionLib:MakeNotification({
                Name = "Giảm chất lượng đồ họa",
                Content = "Đã tắt",
                Time = 3
            })
        end
    end
})

-- 🔥 Toggle 2: XÓA TEXTURE HOÀN TOÀN (mạnh nhất)
local TextureLowEnabled = false

Section:AddToggle({
    Name = "Xóa texture (FPS cao)",
    Default = false,
    Callback = function(Value)
        TextureLowEnabled = Value

        if TextureLowEnabled then
            OrionLib:MakeNotification({
                Name = "Texture",
                Content = "Đã xóa toàn bộ texture",
                Time = 3
            })

            task.spawn(function()
                while TextureLowEnabled do
                    pcall(function()

                        for _, v in pairs(game:GetDescendants()) do

                            -- ❌ XÓA TEXTURE HOÀN TOÀN
                            if v:IsA("Decal") or v:IsA("Texture") then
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