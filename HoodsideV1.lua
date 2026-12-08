local ENV = getgenv()
local URL = "https://sc-cloud.scriptcenter.online/sc-ui/raw/SC-UI.lua"
local ok, SC = pcall(function()
    local source = game:HttpGet(URL)
    local chunk, err = loadstring(source)
    assert(chunk, err)
    return chunk()
end)
if not ok or not SC then
    warn("[SC] UI load failed: " .. tostring(SC))
    return
end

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

local uiOK, uiError = pcall(function()
    local Window = SC:CreateWindow({
        ScriptName = "Script Center", BrandName = "Hoodside", ScriptVersion = "1.0.0",
        Logo = "rbxassetid://97517292167647", Developer = "SC",
        Config = {Namespace = "hoodside-sevenjob", AutoSave = true, AutoLoad = true},
        GetHomeData = function()
            return {Status = ENV.AutoFarm and "Farming" or "Idle"}
        end,
    })
    local Main = Window:CreateTab({Name = "Seven Job", Icon = "gamepad"})
    Main:CreateSection({Name = "Auto Farm"})
    Main:CreateToggle({Name = "Auto Stocker", Flag = "AutoFarm", Default = false,
        Callback = function(Value) ENV.AutoFarm = Value end})
    Main:CreateSegmentedControl({Name = "Move Mode", Options = {"Walk", "Tween"}, Default = "Walk", Flag = "MoveMode",
        Callback = function(Value) ENV.MoveMode = Value end})
    Main:CreateSection({Name = "Info"})
    JobLabel = Main:CreateLabel({Name = "Job", Text = "Job: " .. tostring(job)})
    Window:ApplySavedConfig()
end)
if not uiOK then warn("[SC] UI setup failed: " .. tostring(uiError)); return end
print("[SC] UI loaded successfully")

local lastError
task.spawn(function()
    while task.wait(0.25) do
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
