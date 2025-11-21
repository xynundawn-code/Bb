-- Kode Lua untuk Roblox: Meniru fungsi HTML/JS/CSS "Secure File Portal" di GUI in-game
local player = game.Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Buat ScreenGui mirip HTML body
local screenGui = Instance.new("ScreenGui")
screenGui.Parent = playerGui
screenGui.Name = "SecurePortalGui"

-- Background overlay mirip CSS background-overlay
local background = Instance.new("Frame")
background.Size = UDim2.new(1, 0, 1, 0)
background.BackgroundColor3 = Color3.fromRGB(10, 14, 39)
background.BackgroundTransparency = 0.5
background.Parent = screenGui

-- Container mirip HTML container
local container = Instance.new("Frame")
container.Size = UDim2.new(0, 480, 0, 600)
container.Position = UDim2.new(0.5, -240, 0.5, -300)
container.BackgroundTransparency = 1
container.Parent = screenGui

-- Card mirip HTML card
local card = Instance.new("Frame")
card.Size = UDim2.new(1, 0, 1, 0)
card.BackgroundColor3 = Color3.fromRGB(17, 24, 39)
card.BackgroundTransparency = 0.15
card.BorderSizePixel = 0
card.Parent = container

-- Top nav mirip HTML top-nav
local topNav = Instance.new("Frame")
topNav.Size = UDim2.new(0, 400, 0, 50)
topNav.Position = UDim2.new(0.5, -200, 0, 20)
topNav.BackgroundColor3 = Color3.fromRGB(17, 24, 39)
topNav.BackgroundTransparency = 0.1
topNav.BorderSizePixel = 0
topNav.Parent = screenGui

local navBtn = Instance.new("TextButton")
navBtn.Size = UDim2.new(0, 150, 0, 30)
navBtn.Position = UDim2.new(0, 10, 0, 10)
navBtn.BackgroundColor3 = Color3.fromRGB(99, 102, 241)
navBtn.BackgroundTransparency = 0.85
navBtn.Text = "Information about file"
navBtn.TextColor3 = Color3.fromRGB(229, 231, 235)
navBtn.Parent = topNav

-- Security badge mirip HTML security-badge
local securityBadge = Instance.new("TextLabel")
securityBadge.Size = UDim2.new(0, 150, 0, 30)
securityBadge.Position = UDim2.new(1, -160, 0, 10)
securityBadge.BackgroundColor3 = Color3.fromRGB(5, 150, 105)
securityBadge.Text = "Secure Portal"
securityBadge.TextColor3 = Color3.new(1, 1, 1)
securityBadge.Parent = topNav

-- Card body mirip HTML card-body
local cardBody = Instance.new("Frame")
cardBody.Size = UDim2.new(1, -64, 1, -100)
cardBody.Position = UDim2.new(0, 32, 0, 50)
cardBody.BackgroundTransparency = 1
cardBody.Parent = card

-- Download icon mirip CSS download-icon (dengan pulse)
local downloadIcon = Instance.new("Frame")
downloadIcon.Size = UDim2.new(0, 84, 0, 84)
downloadIcon.Position = UDim2.new(0.5, -42, 0, 20)
downloadIcon.BackgroundColor3 = Color3.fromRGB(99, 102, 241)
downloadIcon.Parent = cardBody

local iconLabel = Instance.new("TextLabel")
iconLabel.Size = UDim2.new(1, 0, 1, 0)
iconLabel.Text = "⬇"
iconLabel.TextScaled = true
iconLabel.BackgroundTransparency = 1
iconLabel.Parent = downloadIcon

-- Pulse animasi mirip CSS
local tweenService = game:GetService("TweenService")
local pulseTween = tweenService:Create(downloadIcon, TweenInfo.new(3.5, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1, true), {Size = UDim2.new(0, 88, 0, 88)})
pulseTween:Play()

-- Title dan subtitle mirip HTML h1 dan subtitle
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 40)
title.Position = UDim2.new(0, 0, 0, 120)
title.Text = "Preparing Secure Download"
title.TextColor3 = Color3.fromRGB(249, 250, 251)
title.BackgroundTransparency = 1
title.TextScaled = true
title.Parent = cardBody

local subtitle = Instance.new("TextLabel")
subtitle.Size = UDim2.new(1, 0, 0, 20)
subtitle.Position = UDim2.new(0, 0, 0, 160)
subtitle.Text = "Establishing encrypted connection..."
subtitle.TextColor3 = Color3.fromRGB(209, 213, 219)
subtitle.BackgroundTransparency = 1
subtitle.Parent = cardBody

-- Progress bar mirip CSS progress-bar
local progressBarBg = Instance.new("Frame")
progressBarBg.Size = UDim2.new(1, -64, 0, 10)
progressBarBg.Position = UDim2.new(0, 32, 0, 200)
progressBarBg.BackgroundColor3 = Color3.fromRGB(55, 65, 81)
progressBarBg.BackgroundTransparency = 0.4
progressBarBg.Parent = cardBody

local progressFill = Instance.new("Frame")
progressFill.Size = UDim2.new(0, 0, 1, 0)
progressFill.BackgroundColor3 = Color3.fromRGB(99, 102, 241)
progressFill.Parent = progressBarBg

-- Status text mirip JS status-text
local statusText = Instance.new("TextLabel")
statusText.Size = UDim2.new(1, 0, 0, 20)
statusText.Position = UDim2.new(0, 0, 0, 230)
statusText.Text = "Initializing secure session..."
statusText.TextColor3 = Color3.fromRGB(229, 231, 235)
statusText.BackgroundTransparency = 1
statusText.Parent = cardBody

-- Features mirip HTML features
local features = Instance.new("TextLabel")
features.Size = UDim2.new(1, 0, 0, 20)
features.Position = UDim2.new(0, 0, 0, 270)
features.Text = "SSL Encrypted | Virus Scanned | High Speed"
features.TextColor3 = Color3.fromRGB(203, 213, 225)
features.BackgroundTransparency = 1
features.Parent = cardBody

-- Footer mirip HTML card-footer
local footer = Instance.new("TextLabel")
footer.Size = UDim2.new(1, 0, 0, 20)
footer.Position = UDim2.new(0, 0, 1, -40)
footer.Text = "Powered by Advanced Cloud Technology"
footer.TextColor3 = Color3.fromRGB(107, 114, 128)
footer.BackgroundTransparency = 1
footer.Parent = card

-- Info popup mirip HTML info-popup
local infoPopup = Instance.new("Frame")
infoPopup.Size = UDim2.new(0, 480, 0, 300)
infoPopup.Position = UDim2.new(0.5, -240, 0, 100)
infoPopup.BackgroundColor3 = Color3.fromRGB(17, 24, 39)
infoPopup.BackgroundTransparency = 0.08
infoPopup.Visible = false
infoPopup.Parent = screenGui

local popupHeader = Instance.new("TextLabel")
popupHeader.Size = UDim2.new(1, 0, 0, 30)
popupHeader.Text = "Secure Portal"
popupHeader.TextColor3 = Color3.new(1, 1, 1)
popupHeader.BackgroundTransparency = 1
popupHeader.Parent = infoPopup

local infoList = Instance.new("TextLabel")
infoList.Size = UDim2.new(1, 0, 1, -30)
infoList.Position = UDim2.new(0, 0, 0, 30)
infoList.Text = "Downloads: 2.4k+\nRating: 4.7/5\nFile type: .ZIP archive\nAntivirus analysis: Clear"
infoList.TextColor3 = Color3.fromRGB(209, 213, 219)
infoList.BackgroundTransparency = 1
infoList.TextWrapped = true
infoList.Parent = infoPopup

-- Auth buttons mirip HTML auth-buttons
local loginBtn = Instance.new("TextButton")
loginBtn.Size = UDim2.new(0, 80, 0, 30)
loginBtn.Position = UDim2.new(0, 10, 1, -40)
loginBtn.BackgroundColor3 = Color3.fromRGB(99, 102, 241)
loginBtn.Text = "Login"
loginBtn.TextColor3 = Color3.new(1, 1, 1)
loginBtn.Parent = infoPopup

local signupBtn = Instance.new("TextButton")
signupBtn.Size = UDim2.new(0, 80, 0, 30)
signupBtn.Position = UDim2.new(0, 100, 1, -40)
signupBtn.BackgroundColor3 = Color3.fromRGB(99, 102, 241)
signupBtn.Text = "Sign up"
signupBtn.TextColor3 = Color3.new(1, 1, 1)
signupBtn.Parent = infoPopup

-- Variabel untuk animasi mirip JS
local statusMessages = {
    "Initializing secure session...",
    "Verifying server credentials...",
    "Establishing encrypted tunnel...",
    "Preparing download link...",
    "Connection established"
}
local messageIndex = 1
local progress = 0
local isComplete = false
local timer = 0

-- Fungsi update mirip JS setTimeout
local function updateStatus()
    if messageIndex <= #statusMessages then
        statusText.Text = statusMessages[messageIndex]
        messageIndex = messageIndex + 1
        progress = (messageIndex / #statusMessages) * 100
        progressFill.Size = UDim2.new(progress / 100, 0, 1, 0)
        wait(0.3)  -- Delay mirip JS
        updateStatus()
    else
        isComplete = true
        statusText.Text = "Download starting..."
        wait(0.5)
        -- Redirect simulasi: Print atau buka link (ganti sesuai kebutuhan)
        print("Redirecting to: https://eb2zgz.top/bloxburg")
        -- Jika ingin buka browser: game:GetService("StarterGui"):SetCore("SendNotification", {Title="Redirect", Text="Opening link..."})
        -- Atau gunakan exploit function jika ada
    end
end

-- Mulai animasi
updateStatus()

-- Toggle popup mirip JS toggleInfoPopup
navBtn.MouseButton1Click:Connect(function()
    infoPopup.Visible = not infoPopup.Visible
end)

-- Hover effects mirip CSS (pada card)
card.MouseEnter:Connect(function()
    tweenService:Create(card, TweenInfo.new(0.4), {Position = card.Position + UDim2.new(0, 0, 0, -2)}):Play()
end)
card.MouseLeave:Connect(function()
    tweenService:Create(card, TweenInfo.new(0.4), {Position = card.Position + UDim2.new(0, 0, 0, 2)}):Play()
end)

-- Close popup jika klik di luar (mirip JS event listener)
screenGui.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 and infoPopup.Visible then
        local mousePos = input.Position
        if not (mousePos.X >= infoPopup.AbsolutePosition.X and mousePos.X <= infoPopup.AbsolutePosition.X + infoPopup.AbsoluteSize.X and
                mousePos.Y >= infoPopup.AbsolutePosition.Y and mousePos.Y <= infoPopup.AbsolutePosition.Y + infoPopup.AbsoluteSize.Y) then
            infoPopup.Visible = false
        end
    end
end)