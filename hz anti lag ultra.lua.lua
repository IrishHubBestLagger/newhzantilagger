-- ts file was generated at discord.gg/25ms

local scriptEnv = getfenv()
local lighting = game:GetService('Lighting')
local workspaceSrv = game:GetService('Workspace')
local runService = game:GetService('RunService')

local playerGui = game:GetService('Players').LocalPlayer.PlayerGui
local screenGui = Instance.new('ScreenGui')

screenGui.Name = 'AntiLagGUI'
screenGui.ResetOnSpawn = false

screenGui.Parent = playerGui

local mainFrame = Instance.new('Frame')

mainFrame.Draggable = true
mainFrame.Position = UDim2.new(0.02, 0, 0.3, 0)
mainFrame.Active = true
mainFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
mainFrame.Size = UDim2.new(0, 220, 0, 125)

mainFrame.Parent = screenGui

local frameCorner = Instance.new('UICorner')

frameCorner.CornerRadius = UDim.new(0, 12)


frameCorner.Parent = mainFrame

local colorSeq = ColorSequence.new({
    [1] = ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)),
    [2] = ColorSequenceKeypoint.new(0.5, Color3.fromRGB(128, 0, 255)), -- Changed to purple
    [3] = ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 0)),
})
local uiGradient = Instance.new('UIGradient')

uiGradient.Color = colorSeq
uiGradient.Rotation = 45

uiGradient.Parent = mainFrame

local uiStroke = Instance.new('UIStroke')

uiStroke.Thickness = 2
uiStroke.Color = Color3.fromRGB(128, 0, 255) -- Changed to purple

uiStroke.Parent = mainFrame

local titleLabel = Instance.new('TextLabel')

titleLabel.Font = Enum.Font.LuckiestGuy
titleLabel.BackgroundTransparency = 1
titleLabel.TextColor3 = Color3.fromRGB(128, 0, 255) -- Changed to purple
titleLabel.Text = 'HZ ANTI LAGGER' -- Changed name
titleLabel.TextSize = 16
titleLabel.Size = UDim2.new(1, 0, 0, 26)

titleLabel.Parent = mainFrame

local toggleBtn = Instance.new('TextButton')

toggleBtn.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
toggleBtn.Font = Enum.Font.LuckiestGuy
toggleBtn.TextColor3 = Color3.fromRGB(128, 0, 255) -- Changed to purple
toggleBtn.Position = UDim2.new(0.05, 0, 0.32999999999993, 0)
toggleBtn.Text = 'ANTI LAG: OFF'
toggleBtn.TextSize = 14
toggleBtn.Size = UDim2.new(0.9, 0, 0, 34)

toggleBtn.Parent = mainFrame

local buttonCorner = Instance.new('UICorner')

buttonCorner.CornerRadius = UDim.new(0, 8)

buttonCorner.Parent = toggleBtn

local actionBtn = Instance.new('TextButton')

actionBtn.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
actionBtn.Font = Enum.Font.LuckiestGuy
actionBtn.TextColor3 = Color3.fromRGB(128, 0, 255) -- Changed to purple
actionBtn.Position = UDim2.new(0.05, 0, 0.65, 0)
actionBtn.Text = 'ULTRA MODE: OFF'
actionBtn.TextSize = 13
actionBtn.Size = UDim2.new(0.9, 0, 0, 30)

actionBtn.Parent = mainFrame

local actionCorner = Instance.new('UICorner')

actionCorner.CornerRadius = UDim.new(0, 8)

actionCorner.Parent = actionBtn

-- Variables to track state
local antiLagEnabled = false
local ultraModeEnabled = false

-- Function to apply anti-lag settings
local function applyAntiLag(enable)
    if enable then
        -- Apply anti-lag settings
        lighting.GlobalShadows = false
        lighting.FogEnd = 8999999488
        lighting.Brightness = 1
        lighting.EnvironmentDiffuseScale = 0
        lighting.EnvironmentSpecularScale = 0

        for i, j in pairs(lighting:GetChildren())do
            if j:IsA('BloomEffect') or j:IsA('BlurEffect') or j:IsA('SunRaysEffect') or j:IsA('ColorCorrectionEffect') or j:IsA('DepthOfFieldEffect') then
                j.Enabled = false
            end
        end
        for k, l in pairs(workspaceSrv:GetDescendants())do
            if l:IsA('ParticleEmitter') or l:IsA('Trail') or l:IsA('Smoke') or l:IsA('Fire') then
                l.Enabled = false
            end

            if l:IsA('Decal') or l:IsA('Texture') then
                l.Transparency = 1
            end

            if l:IsA('BasePart') then
                l.Material = Enum.Material.Plastic
                l.Reflectance = 0
                l.CastShadow = false
            end
        end

        workspaceSrv.DescendantAdded:Connect(function(param)
            if param:IsA('ParticleEmitter') or param:IsA('Trail') or param:IsA('Smoke') or param:IsA('Fire') then
                param.Enabled = false
            end

            if param:IsA('Decal') or param:IsA('Texture') then
                param.Transparency = 1
            end

            if param:IsA('BasePart') then
                param.Material = Enum.Material.Plastic
                param.Reflectance = 0
                param.CastShadow = false
            end
        end)
        runService:Set3dRenderingEnabled(true)

        local rendering = settings().Rendering
        rendering.QualityLevel = Enum.QualityLevel.Level01
    else
        -- Revert settings (optional - add what you want to restore)
        lighting.GlobalShadows = true
        lighting.FogEnd = 100000
        lighting.Brightness = 2
        lighting.EnvironmentDiffuseScale = 1
        lighting.EnvironmentSpecularScale = 1
        runService:Set3dRenderingEnabled(true)
        local rendering = settings().Rendering
        rendering.QualityLevel = Enum.QualityLevel.Level10
    end
end

-- Function to apply ultra mode settings
local function applyUltraMode(enable)
    if enable then
        -- Apply ultra mode settings
        lighting.GlobalShadows = false
        lighting.FogEnd = 8999999488
        lighting.Brightness = 1
        lighting.EnvironmentDiffuseScale = 0
        lighting.EnvironmentSpecularScale = 0

        for m, n in pairs(lighting:GetChildren())do
            if n:IsA('BloomEffect') or n:IsA('BlurEffect') or n:IsA('SunRaysEffect') or n:IsA('ColorCorrectionEffect') or n:IsA('DepthOfFieldEffect') then
                n.Enabled = false
            end
        end
        for o, p in pairs(workspaceSrv:GetDescendants())do
            if p:IsA('ParticleEmitter') or p:IsA('Trail') or p:IsA('Smoke') or p:IsA('Fire') then
                p.Enabled = false
            end

            if p:IsA('Decal') or p:IsA('Texture') then
                p.Transparency = 1
            end

            if p:IsA('BasePart') then
                p.Material = Enum.Material.Plastic
                p.Reflectance = 0
                p.CastShadow = false
            end

            if p:IsA('Accessory') then
                p:Destroy()
            end
        end
    else
        -- Revert settings (optional)
    end
end

toggleBtn.MouseButton1Click:Connect(function()
    antiLagEnabled = not antiLagEnabled  -- Toggle state
    
    if antiLagEnabled then
        toggleBtn.Text = 'ANTI LAG: ON'
        applyAntiLag(true)
    else
        toggleBtn.Text = 'ANTI LAG: OFF'
        applyAntiLag(false)
    end
end)

actionBtn.MouseButton1Click:Connect(function()
    ultraModeEnabled = not ultraModeEnabled  -- Toggle state
    
    if ultraModeEnabled then
        actionBtn.Text = 'ULTRA MODE: ON'
        applyUltraMode(true)
    else
        actionBtn.Text = 'ULTRA MODE: OFF'
        applyUltraMode(false)
    end
end)

print('\u{2705} HZ ANTI LAGGER LOADED (SMALL)')