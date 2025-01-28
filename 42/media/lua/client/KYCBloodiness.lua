function KYCincreaseBodyBloodinessByClothingBloodiness(player)
    --print("Logger: running KYCincreaseBodyBloodinessByClothingBloodiness function");
    
    -- Get the player's worn items
    local wornItems = player:getWornItems()
    -- Get the player's body parts
    local visual = player:getHumanVisual()
    local bodyPartCount = BloodBodyPartType.MAX:index()

    -- Dirtiness Sandbox
    local minimumClothingBloodinessRequired = SandboxVars.KeepYourselfClean.MinimumClothingBloodinessRequired
    --print("minimumClothingBloodinessRequired: " .. minimumClothingBloodinessRequired)
    local percentage = SandboxVars.KeepYourselfClean.ClothingBloodinessPercentageToTransfer / 100
    --print("percentage: " .. percentage)

    -- Calculate the total bloodiness from all worn clothing
    local totalClothingBloodiness = 0

    for i = 0, wornItems:size() - 1 do
        local item = wornItems:get(i):getItem()
        if item:IsClothing() then
            local itemBloodiness = item:getBloodlevel()
            --print("itemBloodiness: " .. itemBloodiness)
            --print("The Item " .. item:getName() .. " has " .. item:getBloodlevel() .. " of bloodLevel")
            if itemBloodiness > minimumClothingBloodinessRequired then
                totalClothingBloodiness = totalClothingBloodiness + itemBloodiness / 100

                -- Decrease the bloodiness of the item by the percentage used for transfer
                local percentageAux = 1 - percentage
                item:setBloodLevel(itemBloodiness * percentageAux)
                if item:getBloodlevel() < minimumClothingBloodinessRequired then
                    item:setBloodLevel(minimumClothingBloodinessRequired)
                end
            end
        end
    end

    local bloodinessPerBodyPart = (totalClothingBloodiness * percentage) / bodyPartCount
    --print("bloodinessPerBodyPart: " .. bloodinessPerBodyPart)

    -- Apply the bloodiness to each body part
    for i = 0, bodyPartCount - 1 do
        local bloodBodyPartType = BloodBodyPartType.FromIndex(i)
        local currentDirtiness = visual:getBlood(bloodBodyPartType)
        visual:setBlood(bloodBodyPartType, math.min(currentDirtiness + bloodinessPerBodyPart, 1))
        --print("The Body Part " .. BloodBodyPartType.getDisplayName(bloodBodyPartType) .. " has " .. visual:getBlood(bloodBodyPartType) .. " of bloodiness")
    end
end