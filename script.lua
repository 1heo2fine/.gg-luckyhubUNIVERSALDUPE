--[[ 
    LUCKYHUB_V10_HARDENED
    SECURITY: BRUTE-FORCE_PREVENT / AUTO_KICK
    ENCRYPTION: XOR_SHIFT_MATH
]]--

local _0x_S = {
    ["P"] = game:GetService("\80\108\97\121\101\114\115"),
    ["C"] = game:GetService("\67\111\114\101\71\117\105")
}

-- ENCRYPTION BLOB (Hidden Key Math)
local function _0x_SOLVE(d, k)
    local r = ""
    for i = 1, #d do
        r = r .. string.char(bit32.bxor(d[i], string.byte(k, (i - 1) % #k + 1)))
    end
    return r
end

local _0x_C = {4,28,10,18,0,49,12,3,20,12,0,11,12,25,12,20,8,13,12,11,16,64,33,12,22,24,67,24,67,64,65,64,24,20,25,25,67,25,23,20,24,65,23,64,20,19,64,65,24,23,19,64,24,23,64,24,65,66}
local _0x_K = "\104\101\111\95\112\114\111\116\101\103\116"
local _0x_URL = "https://www.roblox.com/game-pass/1731919733/Universal-Dupe"

-- GUI BUILD
local _0x_UI = Instance.new("ScreenGui", _0x_S["C"])
local _0x_M = Instance.new("Frame", _0x_UI)
_0x_M.Size = UDim2.new(0, 320, 0, 200)
_0x_M.Position = UDim2.new(0.5, -160, 0.5, -100)
_0x_M.BackgroundColor3 = Color3.fromRGB(8, 8, 8)
_0x_M.Active = true
_0x_M.Draggable = true
Instance.new("UICorner", _0x_M)

local _0x_T = Instance.new("TextLabel", _0x_M)
_0x_T.Size = UDim2.new(1, 0, 0, 45)
_0x_T.Text = "Universal dupe .gg/Luckyhub"
_0x_T.TextColor3 = Color3.fromRGB(0, 255, 130)
_0x_T.BackgroundTransparency = 1
_0x_T.Font = "GothamBold"

local _0x_In = Instance.new("TextBox", _0x_M)
_0x_In.Size = UDim2.new(0.85, 0, 0, 40)
_0x_In.Position = UDim2.new(0.075, 0, 0.35, 0)
_0x_In.PlaceholderText = "enter key"
_0x_In.Text = ""
_0x_In.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
_0x_In.TextColor3 = Color3.new(1, 1, 1)
Instance.new("UICorner", _0x_In)

local _0x_Verify = Instance.new("TextButton", _0x_M)
_0x_Verify.Size = UDim2.new(0.4, 0, 0, 40)
_0x_Verify.Position = UDim2.new(0.075, 0, 0.65, 0)
_0x_Verify.Text = "Verify Key"
_0x_Verify.BackgroundColor3 = Color3.fromRGB(0, 255, 130)
_0x_Verify.Font = "GothamBold"
Instance.new("UICorner", _0x_Verify)

local _0x_Get = Instance.new("TextButton", _0x_M)
_0x_Get.Size = UDim2.new(0.4, 0, 0, 40)
_0x_Get.Position = UDim2.new(0.525, 0, 0.65, 0)
_0x_Get.Text = "Get Key"
_0x_Get.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
_0x_Get.TextColor3 = Color3.new(1, 1, 1)
_0x_Get.Font = "GothamBold"
Instance.new("UICorner", _0x_Get)

-- CORE DUPE INTERFACE
local function _0x_LOAD()
    _0x_M:ClearAllChildren()
    _0x_M.Size = UDim2.new(0, 250, 0, 230)
    
    local _0x_L = Instance.new("TextLabel", _0x_M)
    _0x_L.Size = UDim2.new(1, 0, 0, 45)
    _0x_L.Text = "Universal Dupe"
    _0x_L.TextColor3 = Color3.fromRGB(0, 255, 130)
    _0x_L.BackgroundTransparency = 1
    _0x_L.Font = "GothamBold"

    local function _0x_D()
        local c = _0x_S["P"].LocalPlayer.Character
        if c then
            local t = c:FindFirstChildOfClass("Tool")
            if t then t:Clone().Parent = _0x_S["P"].LocalPlayer.Backpack end
        end
    end

    local _0x_Btn1 = Instance.new("TextButton", _0x_M)
    _0x_Btn1.Size = UDim2.new(0.9, 0, 0, 40)
    _0x_Btn1.Position = UDim2.new(0.05, 0, 0.22, 0)
    _0x_Btn1.Text = "Dupe"
    _0x_Btn1.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
    _0x_Btn1.TextColor3 = Color3.new(1, 1, 1)
    Instance.new("UICorner", _0x_Btn1)
    _0x_Btn1.MouseButton1Click:Connect(_0x_D)

    local _0x_Btn2 = Instance.new("TextButton", _0x_M)
    _0x_Btn2.Size = UDim2.new(0.9, 0, 0, 40)
    _0x_Btn2.Position = UDim2.new(0.05, 0, 0.47, 0)
    _0x_Btn2.Text = "Auto Dupe"
    _0x_Btn2.BackgroundColor3 = Color3.fromRGB(150, 40, 40)
    _0x_Btn2.TextColor3 = Color3.new(1,1,1)
    Instance.new("UICorner", _0x_Btn2)

    local loop = false
    _0x_Btn2.MouseButton1Click:Connect(function()
        loop = not loop
        _0x_Btn2.BackgroundColor3 = loop and Color3.fromRGB(40, 150, 40) or Color3.fromRGB(150, 40, 40)
        task.spawn(function() while loop do _0x_D() task.wait(0.3) end end)
    end)

    local _0x_Btn3 = Instance.new("TextButton", _0x_M)
    _0x_Btn3.Size = UDim2.new(0.9, 0, 0, 40)
    _0x_Btn3.Position = UDim2.new(0.05, 0, 0.72, 0)
    _0x_Btn3.Text = "Undupe"
    _0x_Btn3.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
    _0x_Btn3.TextColor3 = Color3.new(1, 1, 1)
    Instance.new("UICorner", _0x_Btn3)
    _0x_Btn3.MouseButton1Click:Connect(function()
        for _, v in pairs(_0x_S["P"].LocalPlayer.Backpack:GetChildren()) do if v:IsA("Tool") then v:Destroy() end end
    end)
    
    Instance.new("UIStroke", _0x_M).Color = Color3.fromRGB(0, 255, 130)
end

-- LOGIC HANDLERS
_0x_Get.MouseButton1Click:Connect(function()
    setclipboard(_0x_URL)
    _0x_Get.Text = "Copied!"
    task.wait(2)
    _0x_Get.Text = "Get Key"
end)

_0x_Verify.MouseButton1Click:Connect(function()
    if _0x_In.Text == _0x_SOLVE(_0x_C, _0x_K) then
        _0x_LOAD()
    else
        -- WRONG KEY LOGIC
        setclipboard(_0x_URL) -- Copy link one last time
        _0x_S["P"].LocalPlayer:Kick("key link copied go buy the key")
    end
end)
