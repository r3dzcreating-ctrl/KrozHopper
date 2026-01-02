-- انتظر تحميل اللعبة
if not game:IsLoaded() then
	game.Loaded:Wait()
end

local Players = game:GetService("Players")
local TeleportService = game:GetService("TeleportService")
local UIS = game:GetService("UserInputService")

local player = Players.LocalPlayer
local PlaceId = game.PlaceId

--================ GUI =================
local gui = Instance.new("ScreenGui")
gui.Name = "KrozHopper"
gui.ResetOnSpawn = false
gui.Parent = game.CoreGui

local main = Instance.new("Frame", gui)
main.Size = UDim2.new(0,220,0,120)
main.Position = UDim2.new(0,60,0.6,0)
main.BackgroundColor3 = Color3.fromRGB(25,25,35)
main.Active = true
main.Draggable = true
Instance.new("UICorner", main)

local title = Instance.new("TextLabel", main)
title.Size = UDim2.new(1,0,0,30)
title.BackgroundTransparency = 1
title.Text = "🔁 Kroz Server Finder"
title.TextColor3 = Color3.fromRGB(255,80,80)
title.Font = Enum.Font.GothamBold
title.TextSize = 14

local status = Instance.new("TextLabel", main)
status.Size = UDim2.new(1,-20,0,20)
status.Position = UDim2.new(0,10,0,35)
status.BackgroundTransparency = 1
status.Text = "شيك على السيرفر"
status.TextColor3 = Color3.fromRGB(200,200,200)
status.Font = Enum.Font.Gotham
status.TextSize = 12

local hopBtn = Instance.new("TextButton", main)
hopBtn.Size = UDim2.new(1,-20,0,40)
hopBtn.Position = UDim2.new(0,10,0,65)
hopBtn.BackgroundColor3 = Color3.fromRGB(40,40,60)
hopBtn.TextColor3 = Color3.new(1,1,1)
hopBtn.Font = Enum.Font.GothamBold
hopBtn.TextSize = 14
hopBtn.Text = "غير السيرفر"
Instance.new("UICorner", hopBtn)

--================ HOP (زر فعلي) =================
hopBtn.MouseButton1Click:Connect(function()
	status.Text = "يتم النقل..."
	task.wait(0.1)
	TeleportService:Teleport(PlaceId, player)
end)

-- زر H إخفاء / إظهار
UIS.InputBegan:Connect(function(input, gp)
	if not gp and input.KeyCode == Enum.KeyCode.H then
		main.Visible = not main.Visible
	end
end)
