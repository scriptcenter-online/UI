local ENV = getgenv()
local Krypt = {}
Krypt.__index = Krypt
local CollectionService = game:GetService("CollectionService")
local tweens = game:GetService("TweenService")
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local Character, HumanoidRootPart, Humanoid, job
ENV.AutoFarm = false
ENV.MoveMode = "Walk"
local JobLabel
local function refresh()
    Character = LocalPlayer.Character
    HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")
    Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
    job = Character and Character:GetAttribute("Job")
    return HumanoidRootPart and Humanoid and Humanoid.Health > 0
end
refresh()

function Krypt:WalkTo(Target, speed)
    if not refresh() then return false end
    local root, human = HumanoidRootPart, Humanoid
    local position = Target.Position
    local dist = (root.Position - position).Magnitude
    local mode = ENV.MoveMode
    speed = speed or (mode == "Tween" and 50 or 16)
    local deadline = os.clock() + math.max(5, dist / speed * 2 + 3)
    local tween
    local oldSpeed = human.WalkSpeed
    if mode == "Tween" then
        tween = tweens:Create(root, TweenInfo.new(dist / speed, Enum.EasingStyle.Linear), {CFrame = CFrame.new(position)})
        tween:Play()
    else
        human.WalkSpeed = speed
    end
    while ENV.AutoFarm and root.Parent and human.Health > 0 and LocalPlayer.Character == Character and os.clock() < deadline do
        if (root.Position - position).Magnitude <= 2.5 then break end
        if not tween then human:MoveTo(position) end
        task.wait(0.15)
    end
    if tween then tween:Cancel() else
        if human.Parent then
            human.WalkSpeed = oldSpeed
            if root.Parent then human:MoveTo(root.Position) end
        end
    end
    return root.Parent ~= nil and (root.Position - position).Magnitude <= 2.5
end

function Krypt:FindPromptJob()
    for _, prompt in ipairs(CollectionService:GetTagged("JobPrompt")) do
        if prompt:IsA("ProximityPrompt") and prompt.Enabled and prompt:GetAttribute("JobRole") == "clock" and prompt:GetAttribute("Workplace") == "market" then
            return prompt
        end
    end
end

function Krypt:GrabBox()
    local best, bestDist = nil, math.huge
    for _, prompt in ipairs(CollectionService:GetTagged("JobPrompt")) do
        if prompt:IsA("ProximityPrompt") and prompt:GetAttribute("JobRole") == "storeroom"
        and prompt:GetAttribute("Workplace") == "market"
        and prompt:GetAttribute("Heavy") ~= true and prompt.Enabled then
            local part = prompt.Parent
            if part and part:IsA("BasePart") then
                local dist = (HumanoidRootPart.Position - part.Position).Magnitude
                if dist < bestDist then best, bestDist = prompt, dist end
            end
        end
    end
    return best, bestDist
end

function Krypt:IsCarrying()
    for _, prompt in ipairs(CollectionService:GetTagged("JobPrompt")) do
        if prompt:IsA("ProximityPrompt") and prompt:GetAttribute("JobRole") == "storeroom" and prompt:GetAttribute("Workplace") == "market" then
            return not prompt.Enabled
        end
    end
    return false
end

function Krypt:FindShelfTarget()
    for _, part in ipairs(workspace:GetDescendants()) do
        if part:IsA("BasePart") and part:GetAttribute("Kind") == "shelf" then
            local wp = part:FindFirstChild("WorkPad")
            local ring = wp and wp:FindFirstChild("WorkPadRing")
            local light = ring and ring:FindFirstChild("WorkPadLight")
            if light and light:IsA("Light") and light.Enabled then return part end
        end
    end
end

local function activate(prompt)
    if not ENV.AutoFarm or not prompt or not prompt.Parent or not prompt.Enabled then return end
    prompt:InputHoldBegin()
    task.wait(prompt.HoldDuration + 0.1)
    prompt:InputHoldEnd()
end

local UIS = game:GetService("UserInputService")
local gui = Instance.new("ScreenGui")
gui.Name = "HoodsideNative"
gui.ResetOnSpawn = false
gui.DisplayOrder = 50
local parent = LocalPlayer:WaitForChild("PlayerGui")
local old = parent:FindFirstChild(gui.Name)
if old then old:Destroy() end
gui.Parent = parent
local function make(class, parentObject, props)
    local obj = Instance.new(class)
    for k,v in pairs(props) do obj[k] = v end
    obj.Parent = parentObject
    return obj
end
local dark = Color3.fromRGB(17,25,42)
local blue = Color3.fromRGB(37,99,235)
local muted = Color3.fromRGB(39,52,75)
local white = Color3.fromRGB(235,243,255)
local function round(o,r) make("UICorner",o,{CornerRadius=UDim.new(0,r or 9)}) end
local frame = make("Frame",gui,{Size=UDim2.fromOffset(300,250),Position=UDim2.new(0.5,-150,0.5,-125),BackgroundColor3=dark,BorderSizePixel=0,ClipsDescendants=true})
round(frame,14)
make("UIStroke",frame,{Color=Color3.fromRGB(65,92,137),Thickness=1})
local function text(p,s,x,y,w,h,size)
 return make("TextLabel",p,{Text=s,Position=UDim2.fromOffset(x,y),Size=UDim2.fromOffset(w,h),BackgroundTransparency=1,TextColor3=white,Font=Enum.Font.Gotham,TextSize=size,TextXAlignment=Enum.TextXAlignment.Left})
end
local function button(p,s,x,y,w,h,fn)
 local b=make("TextButton",p,{Text=s,Position=UDim2.fromOffset(x,y),Size=UDim2.fromOffset(w,h),BackgroundColor3=muted,TextColor3=white,Font=Enum.Font.GothamBold,TextSize=13,AutoButtonColor=true,BorderSizePixel=0})
 round(b); b.Activated:Connect(fn); return b
end
local header=make("Frame",frame,{Size=UDim2.new(1,0,0,52),BackgroundColor3=Color3.fromRGB(24,39,66),BorderSizePixel=0,Active=true})
text(header,"HOODSIDE  /  Seven Job",12,4,250,24,16).Font=Enum.Font.GothamBold
text(header,"Native UI  •  Local",12,28,220,16,11)
local collapsed=false
local mini
mini=button(header,"−",258,10,30,30,function()
 collapsed=not collapsed; frame.Size=UDim2.fromOffset(300,collapsed and 52 or 250); mini.Text=collapsed and "+" or "−"
end)
local status=text(frame,"Status: Idle",14,60,272,24,13)
local jobText=text(frame,"Job: --",14,84,272,20,12)
local toggle,walk,tween
local function paint()
 toggle.Text=ENV.AutoFarm and "Auto Stocker: ON" or "Auto Stocker: OFF"
 toggle.BackgroundColor3=ENV.AutoFarm and blue or muted
 walk.BackgroundColor3=ENV.MoveMode=="Walk" and blue or muted
 tween.BackgroundColor3=ENV.MoveMode=="Tween" and blue or muted
 status.Text=ENV.AutoFarm and "Status: Farming" or "Status: Idle"
 status.TextColor3=ENV.AutoFarm and Color3.fromRGB(96,165,250) or white
end
toggle=button(frame,"Auto Stocker: OFF",14,112,272,42,function() ENV.AutoFarm=not ENV.AutoFarm; paint() end)
text(frame,"MOVE MODE",14,160,270,19,11)
walk=button(frame,"Walk",14,182,132,36,function() ENV.MoveMode="Walk"; paint() end)
tween=button(frame,"Tween",154,182,132,36,function() ENV.MoveMode="Tween"; paint() end)
text(frame,"No external UI dependency",14,225,272,16,10)
paint()
local dragging,start,origin,dragInput
header.InputBegan:Connect(function(input)
 if input.UserInputType==Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch then
  dragging=true; start=input.Position; origin=frame.AbsolutePosition; dragInput=input
  input.Changed:Connect(function() if input.UserInputState==Enum.UserInputState.End then dragging=false end end)
 end
end)
local dragConnection=UIS.InputChanged:Connect(function(input)
 if not dragging or not gui.Parent then return end
 if input.UserInputType~=Enum.UserInputType.MouseMovement and input~=dragInput then return end
 local delta=input.Position-start
 local bounds=gui.AbsoluteSize
 frame.Position=UDim2.fromOffset(math.clamp(origin.X+delta.X,0,math.max(0,bounds.X-frame.AbsoluteSize.X)),math.clamp(origin.Y+delta.Y,0,math.max(0,bounds.Y-frame.AbsoluteSize.Y)))
end)
gui.Destroying:Connect(function() ENV.AutoFarm=false; dragConnection:Disconnect() end)
task.spawn(function()
 while gui.Parent do
  local char=LocalPlayer.Character
  jobText.Text="Job: "..tostring(char and char:GetAttribute("Job") or "--")
  paint(); task.wait(0.5)
 end
end)

local lastError
task.spawn(function()
    while gui.Parent and task.wait(0.25) do
        if ENV.AutoFarm then
            local success, err = pcall(function()
                if not refresh() then return end
                if job == "reponedor" then
                    if Krypt:IsCarrying() then
                        local shelf = Krypt:FindShelfTarget()
                        if shelf then Krypt:WalkTo(shelf.CFrame * CFrame.new(0, 1, 0), 20) end
                    else
                        local prompt, dist = Krypt:GrabBox()
                        if prompt then
                            if dist > 3 then
                                Krypt:WalkTo(prompt.Parent.CFrame, 20)
                            else activate(prompt) end
                        end
                    end
                else
                    local target = CFrame.new(61, 12, -215)
                    if (HumanoidRootPart.Position - target.Position).Magnitude > 3 then
                        Krypt:WalkTo(target, 20)
                    else
                        activate(Krypt:FindPromptJob())
                        task.wait(1)
                    end
                end
            end)
            if not success then
                if lastError ~= tostring(err) then warn("[SC] AutoFarm: " .. tostring(err)); lastError = tostring(err) end
                task.wait(1)
            else lastError = nil end
        end
    end
end)

-- Preserve original NoClip behavior only while farming; restore on stop.
local original = setmetatable({}, {__mode = "k"})
task.spawn(function()
    while task.wait(0.2) do
        local char = LocalPlayer.Character
        for part, value in pairs(original) do
            if not ENV.AutoFarm or not char or not part:IsDescendantOf(char) then
                if part.Parent then part.CanCollide = value end
                original[part] = nil
            end
        end
        if not gui.Parent then break end
        if ENV.AutoFarm and char then
            for _, part in ipairs(char:GetDescendants()) do
                if part:IsA("BasePart") then
                    if original[part] == nil then original[part] = part.CanCollide end
                    part.CanCollide = false
                end
            end
        end
    end
end)
