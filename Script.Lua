-- SWILL Invisibility Script v1.0
-- Полная невидимость для локального игрока

local player = game.Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local invisible = true -- переключатель

-- Функция применения невидимости
local function setInvisible(state)
    for _, part in ipairs(character:GetDescendants()) do
        if part:IsA("BasePart") then
            part.Transparency = state and 1 or 0
            part.CanCollide = not state
            if state then
                part.Material = Enum.Material.SmoothPlastic -- сохраняем визуал
            end
        end
        if part:IsA("Decal") or part:IsA("Texture") then
            part.Transparency = state and 1 or 0
        end
    end
    -- Обработка аксессуаров (шляпы, рюкзаки)
    for _, acc in ipairs(character:GetChildren()) do
        if acc:IsA("Accessory") or acc:IsA("Tool") then
            for _, p in ipairs(acc:GetDescendants()) do
                if p:IsA("BasePart") then
                    p.Transparency = state and 1 or 0
                    p.CanCollide = not state
                end
            end
        end
    end
end

-- Первоначальное применение
setInvisible(true)

-- Переключение по клавише F (можно изменить)
game:GetService("UserInputService").InputBegan:Connect(function(input)
    if input.KeyCode == Enum.KeyCode.F then
        invisible = not invisible
        setInvisible(invisible)
    end
end)

-- Обработка перезагрузки персонажа
player.CharacterAdded:Connect(function(newChar)
    character = newChar
    wait(0.5) -- ждём загрузки частей
    setInvisible(invisible)
end)

-- Защита от сброса (обновление каждый тик, если нужно)
game:GetService("RunService").Heartbeat:Connect(function()
    if invisible and character and character.Parent then
        -- быстрая проверка, чтобы не нагружать
        for _, part in ipairs(character:GetDescendants()) do
            if part:IsA("BasePart") and part.Transparency < 0.9 then
                part.Transparency = 1
                part.CanCollide = false
            end
        end
    end
end)
