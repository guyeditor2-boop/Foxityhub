
local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "DevelopmentNotice"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = CoreGui

local Main = Instance.new("Frame")
Main.Size = UDim2.new(0, 310, 0, 165)
Main.Position = UDim2.new(0.5, -155, 0.5, -82)
Main.BackgroundColor3 = Color3.fromRGB(22, 20, 30)
Main.BorderSizePixel = 0
Main.Parent = ScreenGui

Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 12)

local Stroke = Instance.new("UIStroke")
Stroke.Color = Color3.fromRGB(155, 90, 255)
Stroke.Thickness = 1.5
Stroke.Parent = Main

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -20, 0, 30)
Title.Position = UDim2.new(0, 10, 0, 12)
Title.BackgroundTransparency = 1
Title.Text = "SCRIPT UNDER DEVELOPMENT"
Title.TextColor3 = Color3.fromRGB(190, 140, 255)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 15
Title.Parent = Main

local Description = Instance.new("TextLabel")
Description.Size = UDim2.new(1, -30, 0, 48)
Description.Position = UDim2.new(0, 15, 0, 48)
Description.BackgroundTransparency = 1
Description.Text = "Our script is currently under development\nfollowing the Christmas update.\nJoin our Discord for more information!"
Description.TextColor3 = Color3.fromRGB(220, 220, 230)
Description.Font = Enum.Font.Gotham
Description.TextSize = 11
Description.TextWrapped = true
Description.Parent = Main

local DiscordButton = Instance.new("TextButton")
DiscordButton.Size = UDim2.new(1, -30, 0, 32)
DiscordButton.Position = UDim2.new(0, 15, 0, 108)
DiscordButton.BackgroundColor3 = Color3.fromRGB(135, 75, 230)
DiscordButton.Text = "COPY DISCORD LINK"
DiscordButton.TextColor3 = Color3.fromRGB(255, 255, 255)
DiscordButton.Font = Enum.Font.GothamBold
DiscordButton.TextSize = 12
DiscordButton.BorderSizePixel = 0
DiscordButton.Parent = Main

Instance.new("UICorner", DiscordButton).CornerRadius = UDim.new(0, 7)

DiscordButton.MouseButton1Click:Connect(function()
    if setclipboard then
        setclipboard("https://discord.gg/X3vVvcmwaf")
        DiscordButton.Text = "LINK COPIED!"
    else
        DiscordButton.Text = "COPY NOT SUPPORTED"
    end
end)

Main.Size = UDim2.new(0, 0, 0, 0)
TweenService:Create(Main, TweenInfo.new(0.4, Enum.EasingStyle.Back), {
    Size = UDim2.new(0, 310, 0, 165)
}):Play()
