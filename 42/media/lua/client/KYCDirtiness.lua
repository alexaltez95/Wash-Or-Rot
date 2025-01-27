function KYCincreaseBodyDirtinessByClothingDirtiness(player)
    --print("Logger: running KYCincreaseBodyDirtinessByClothingDirtiness function");
    
    -- Get the player's worn items
    local wornItems = player:getWornItems()
    local totalClothingDirtiness = 0

    -- Calculate the total dirtiness from all worn clothing
    for i = 0, wornItems:size() - 1 do
        local item = wornItems:get(i):getItem()
        if item:IsClothing() then
            print("The Item " .. item:getName() .. " has " .. item:getDirtyness() .. " of dirtiness")
            totalClothingDirtiness = totalClothingDirtiness + item:getDirtyness() / 100
        end
    end

    -- Get the player's body parts
    local visual = player:getHumanVisual()
    local bodyPartCount = BloodBodyPartType.MAX:index()
    print("bodyPartCount: " .. bodyPartCount)
    local dirtinessPerBodyPart = (totalClothingDirtiness * 0.1) / bodyPartCount -- 5% of total clothing dirtiness
    print("dirtinessPerBodyPart: " .. dirtinessPerBodyPart)

    -- Apply the dirtiness to each body part
    for i = 0, bodyPartCount - 1 do
        local bloodBodyPartType = BloodBodyPartType.FromIndex(i)
        local currentDirtiness = visual:getDirt(bloodBodyPartType)
        visual:setDirt(bloodBodyPartType, math.min(currentDirtiness + dirtinessPerBodyPart, 1))
        print("The Body Part " .. BloodBodyPartType.getDisplayName(bloodBodyPartType) .. " has " .. visual:getDirt(bloodBodyPartType) .. " of dirtiness")
    end
    
    
    
    
    
    
    local wornItems = player:getWornItems();
    local dirtinessByClothes = 0;
    for i = 0, wornItems:size() - 1 do
        local item = wornItems:get(i):getItem();
        if item:IsClothing() then
            print("The Item " .. item:getName() .. " has " .. item:getDirtyness() .. " of dirtiness")
            dirtinessByClothes = dirtinessByClothes + item:getDirtyness();
        end
        --[[ for j = 0, BloodBodyPartType.MAX:index()-1 do
            local bloodBodyPartType = BloodBodyPartType.FromIndex(j)
            item:getBloodlevelForPart(bloodBodyPartType)
            print("The Item " .. item:getName() .. " has " .. item:getBloodlevelForPart(bloodBodyPartType) .. " of bloodLevel for " .. BloodBodyPartType.getDisplayName(bloodBodyPartType))
        end ]]
    end

    --[[ local visual = player:getHumanVisual()
    local playerBodyDamage = player:getBodyDamage()
    local bodyPartAmount = 0
    for i = 0, BloodBodyPartType.MAX:index()-1 do
        bodyPartAmount = bodyPartAmount + 1
        local bloodBodyPartType = BloodBodyPartType.FromIndex(i)
        print("The Body Part " .. BloodBodyPartType.getDisplayName(bloodBodyPartType) .. " has " .. visual:getDirt(bloodBodyPartType) .. " of dirtiness")
        print("The Body Part " .. BloodBodyPartType.getDisplayName(bloodBodyPartType) .. " has " .. visual:getBlood(bloodBodyPartType) .. " of blood")
        local bodyPartDirtiness = visual:getDirt(bloodBodyPartType)
        if bodyPartDirtiness > 0 then
            
        end
    end
    print("bodyPartAmount: " .. bodyPartAmount) ]]
end

function KYCincreaseBodyBloodinessByClothingBloodiness(player)
    --print("Logger: running STSincreaseBodyWetnessByItemWetness function");
        local wornItems = player:getWornItems();
        local dirtinessByClothes = 0;
        for i = 0, wornItems:size() - 1 do
            local item = wornItems:get(i):getItem();
            if item:IsClothing() then
                print("The Item " .. item:getName() .. " has " .. item:getBloodlevel() .. " of bloodLevel");
                --wetnessByClothes = wetnessByClothes + item:getWetness();
            end
        end
end

--[[ function STSincreaseWetness(player, wetness)
    --print("Logger: running STSincreaseWetness function");
    local currentWetness = player:getBodyDamage():getWetness();
    player:getBodyDamage():setWetness(currentWetness + wetness);
    if player:getBodyDamage():getWetness() > 100 then
        player:getBodyDamage():setWetness(100);
    end
end ]]