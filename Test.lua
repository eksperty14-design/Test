-- Пример создания легитимного эффекта левитации для персонажа
local function НазначитьПолет(character)
    local rootPart = character:FindFirstChild("HumanoidRootPart")
    local humanoid = character:FindFirstChildOfClass("Humanoid")
    
    if rootPart and humanoid then
        -- Отключаем стандартное состояние падения, чтобы анимация не ломалась
        humanoid:ChangeState(Enum.HumanoidStateType.Physics)
        
        -- Создаем объект для управления скоростью
        local linearVelocity = Instance.new("LinearVelocity")
        linearVelocity.Name = "FlightVelocity"
        linearVelocity.MaxForce = math.huge -- Позволяет преодолеть гравитацию
        linearVelocity.Velocity = Vector3.new(0, 10, 0) -- Скорость движения вверх
        
        -- Привязываем к главному элементу персонажа
        local attachment = rootPart:FindFirstChildOfClass("Attachment") or Instance.new("Attachment", rootPart)
        linearVelocity.Attachment0 = attachment
        linearVelocity.Parent = rootPart
    end
end
