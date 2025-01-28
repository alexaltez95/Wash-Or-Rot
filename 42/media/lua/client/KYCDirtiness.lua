function KYCincreaseBodyDirtinessByClothingDirtiness(player)
    --print("Logger: running KYCincreaseBodyDirtinessByClothingDirtiness function");
    
    -- Get the player's worn items
    local wornItems = player:getWornItems()
    -- Get the player's body parts
    local visual = player:getHumanVisual()
    local bodyPartCount = BloodBodyPartType.MAX:index()

    -- Dirtiness Sandbox
    local minimumClothingDirtinessRequired = SandboxVars.KeepYourselfClean.MinimumClothingDirtinessRequired
    --print("minimumClothingDirtinessRequired: " .. minimumClothingDirtinessRequired)
    local percentage = SandboxVars.KeepYourselfClean.ClothingDirtinessPercentageToTransfer / 100
    --print("percentage: " .. percentage)

    -- Calculate the total dirtiness from all worn clothing
    local totalClothingDirtiness = 0

    for i = 0, wornItems:size() - 1 do
        local item = wornItems:get(i):getItem()
        if item:IsClothing() then
            local itemDirtiness = item:getDirtyness()
            --print("itemDirtiness: " .. itemDirtiness)
            --print("The Item " .. item:getName() .. " has " .. itemDirtiness .. " of dirtiness")
            if itemDirtiness > minimumClothingDirtinessRequired then
                totalClothingDirtiness = totalClothingDirtiness + itemDirtiness / 100

                -- Decrease the dirtiness of the item by the percentage used for transfer
                local percentageAux = 1 - percentage
                item:setDirtyness(itemDirtiness * percentageAux)
                if item:getDirtyness() < minimumClothingDirtinessRequired then
                    item:setDirtyness(minimumClothingDirtinessRequired)
                end
            end
        end
    end

    local dirtinessPerBodyPart = (totalClothingDirtiness * percentage) / bodyPartCount
    --print("dirtinessPerBodyPart: " .. dirtinessPerBodyPart)

    -- Apply the dirtiness to each body part
    for i = 0, bodyPartCount - 1 do
        local bloodBodyPartType = BloodBodyPartType.FromIndex(i)
        local currentDirtiness = visual:getDirt(bloodBodyPartType)
        visual:setDirt(bloodBodyPartType, math.min(currentDirtiness + dirtinessPerBodyPart, 1))
        --print("The Body Part " .. BloodBodyPartType.getDisplayName(bloodBodyPartType) .. " has " .. visual:getDirt(bloodBodyPartType) .. " of dirtiness")
    end
end