function WORhandleOverallBodyDirtiness(player, bodyOverallBodyDirtiness)
    
end

function WORincreaseBodyDirtinessByClothingDirtiness(player, wornItems, visual, bodyPartCount)
    --print("Logger: running WORincreaseBodyDirtinessByClothingDirtiness function");

    -- Dirtiness Sandbox
    local minimumClothingDirtinessRequired = SandboxVars.WashOrRot.MinimumClothingDirtinessRequired
    --print("minimumClothingDirtinessRequired: " .. minimumClothingDirtinessRequired)
    local percentage = SandboxVars.WashOrRot.ClothingDirtinessPercentageToTransfer / 100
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
    local overallBodyDirtiness = 0

    -- Apply the dirtiness to each body part
    for i = 0, bodyPartCount - 1 do
        local bloodBodyPartType = BloodBodyPartType.FromIndex(i)
        local currentDirtiness = visual:getDirt(bloodBodyPartType)
        local newDirtiness = math.min(currentDirtiness + dirtinessPerBodyPart, 1)
        visual:setDirt(bloodBodyPartType, newDirtiness)
        --print("The Body Part " .. BloodBodyPartType.getDisplayName(bloodBodyPartType) .. " has " .. visual:getDirt(bloodBodyPartType) .. " of dirtiness")
        overallBodyDirtiness = overallBodyDirtiness + newDirtiness
        print("overallBodyDirtiness: " .. overallBodyDirtiness)
    end

    return overallBodyDirtiness
end