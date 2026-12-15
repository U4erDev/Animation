-- part1_ui.lua
-- KONTOLL raksasa + tombol + bar + teks akhir

local KONTOLL = "KONTOLL"

local function makeLabel(parent, text, size, pos)
    local l = Instance.new("TextLabel")
    l.Size = UDim2.new(size.X, 0, size.Y, 0)
    l.Position = UDim2.new(pos.X, 0, pos.Y, 0)
    l.BackgroundTransparency = 1
    l.Text = text
    l.TextColor3 = Color3.fromRGB(255, 0, 0)
    l.TextScaled = true
    l.Font = Enum.Font.SourceSansBold
    l.Parent = parent
    return l
end

local function buildUI(parent)
    local gui = Instance.new("ScreenGui")
    gui.Name = "KONTOLL_GUI"
    gui.ResetOnSpawn = false
    gui.Parent = parent

    -- background gelap
    local bg = Instance.new("Frame")
    bg.Size = UDim2.new(1, 0, 1, 0)
    bg.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    bg.BackgroundTransparency = 0.25
    bg.Parent = gui

    -- KONTOLL raksasa
    local title = makeLabel(bg, KONTOLL, {1, 0.3}, {0, 0.02})
    title.TextColor3 = Color3.fromRGB(255, 0, 0)

    -- tombol gooning
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0.5, 0, 0.12, 0)
    btn.Position = UDim2.new(0.25, 0, 0.4, 0)
    btn.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Text = "GOONING"
    btn.TextScaled = true
    btn.Font = Enum.Font.SourceSansBold
    btn.Parent = bg

    -- bar
    local barFrame = Instance.new("Frame")
    barFrame.Size = UDim2.new(0.6, 0, 0.05, 0)
    barFrame.Position = UDim2.new(0.2, 0, 0.7, 0)
    barFrame.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    barFrame.Parent = bg

    local fill = Instance.new("Frame")
    fill.Size = UDim2.new(0, 0, 1, 0)
    fill.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
    fill.Parent = barFrame

    -- teks counter
    local counter = makeLabel(bg, "1/25", {1, 0.08}, {0, 0.78})

    -- teks akhir
    local final = makeLabel(bg, "MUANI BAKALAN MUNCRAT", {1, 0.15}, {0, 0.86})
    final.TextColor3 = Color3.fromRGB(255, 255, 0)
    final.Visible = false

    return gui, btn, fill, counter, final
end

return buildUI
-- part2_logic.lua
-- logika gooning + counter + animasi

local function goonAnimation(char)
    if not char or not char:FindFirstChild("HumanoidRootPart") then return end
    local hrp = char.HumanoidRootPart
    local orig = hrp.CFrame

    local steps = 25
    for i = 1, steps do
        if not hrp.Parent then break end
        local t = i / steps
        local offset = Vector3.new(math.sin(t * math.pi * 4) * 0.5, 0, 0)
        hrp.CFrame = orig + offset
        task.wait(0.02)
    end
    hrp.CFrame = orig
end

local function startGooning(btn, fill, counter, final, char)
    local count = 0
    local running = false

    btn.MouseButton1Click:Connect(function()
        if running then return end
        running = true
        count = 0

        while count < 25 do
            count = count + 1
            counter.Text = count .. "/25"
            fill.Size = UDim2.new(count / 25, 0, 1, 0)
            goonAnimation(char)
            task.wait(0.2)
        end

        final.Visible = true
        final.Text = "MUANI BAKALAN MUNCRAT"
        running = false
    end)
end

return startGooning
-- part3_exec.lua
-- eksekusi: load part1 + part2, pasang ke LocalPlayer

local buildUI = require(script.Parent.part1_ui)
local startGooning = require(script.Parent.part2_logic)

local player = game:GetService("Players").LocalPlayer

local gui, btn, fill, counter, final = buildUI(player:WaitForChild("PlayerGui"))

startGooning(btn, fill, counter, final, player.Character)
