function WORsickness(player, moodleLevel, bodyDamage, stats)

    if moodleLevel == 3 then
        --WORincreaseFakeInfectionLevel(player, bodyDamage, ZombRand(5), ZombRand(5))
        WORincreaseFakeInfectionLevel(player, bodyDamage, moodleLevel, ZombRand(30), ZombRand(5))
    elseif moodleLevel == 4 then
        --WORincreaseFakeInfectionLevel(player, bodyDamage, ZombRand(3), ZombRand(7))
        WORincreaseFakeInfectionLevel(player, bodyDamage, moodleLevel, ZombRand(20), ZombRand(7))
    else
        WORdecreaseFakeInfectionLevel(player, bodyDamage, moodleLevel, ZombRand(3), ZombRand(3))
    end

    -- Only runs if the fakeInfectionLevel is above 90 (Sickness Moodle Lv4)
    -- This will cause the player to lose health in random body parts.
    local fakeInfectionLevel = bodyDamage:getFakeInfectionLevel()
    if fakeInfectionLevel > 90 then
        WORsicknessMoodleEffect(bodyDamage, ZombRand(3), 3)
    end
end

function WORincreaseFakeInfectionLevel(player, bodyDamage, moodleLevel, chance, fakeInfectionLevelIncrease)
    --print("chance: " .. chance)
    --print("fakeInfectionLevelIncrease: " .. fakeInfectionLevelIncrease)

    local currentFakeInfectionLevel = bodyDamage:getFakeInfectionLevel()

    if chance == 0 then
        if ZombRand(2) == 0 then
            player:playEmote("worpoisonvomit");
        else
            player:playEmote("worsmellgag");
        end

        --print("fakeInfectionLevelIncrease: " .. fakeInfectionLevelIncrease)

        if player:HasTrait("SlowHealer") then
            fakeInfectionLevelIncrease = fakeInfectionLevelIncrease * 1.1;
            --print("player has trait SlowHealer")
            --print("fakeInfectionLevelIncrease: " .. fakeInfectionLevelIncrease)
        elseif player:HasTrait("FastHealer") then
            fakeInfectionLevelIncrease = fakeInfectionLevelIncrease * 0.9;
            --print("player has trait FastHealer")
            --print("fakeInfectionLevelIncrease: " .. fakeInfectionLevelIncrease)
        end
        if player:HasTrait("WeakStomach") then
            fakeInfectionLevelIncrease = fakeInfectionLevelIncrease * 1.2;
            --print("player has trait WeakStomach")
            --print("fakeInfectionLevelIncrease: " .. fakeInfectionLevelIncrease)
        elseif player:HasTrait("IronGut") then
            fakeInfectionLevelIncrease = fakeInfectionLevelIncrease * 0.8;
            --print("player has trait IronGut")
            --print("fakeInfectionLevelIncrease: " .. fakeInfectionLevelIncrease)
        end
        if player:HasTrait("ProneToIllness") then
            fakeInfectionLevelIncrease = fakeInfectionLevelIncrease * 1.3;
            --print("player has trait ProneToIllness")
            --print("fakeInfectionLevelIncrease: " .. fakeInfectionLevelIncrease)
        elseif player:HasTrait("Resilient") then
            fakeInfectionLevelIncrease = fakeInfectionLevelIncrease * 0.7;
            --print("player has trait Resilient")
            --print("fakeInfectionLevelIncrease: " .. fakeInfectionLevelIncrease)
        end

        bodyDamage:setFakeInfectionLevel(currentFakeInfectionLevel + fakeInfectionLevelIncrease)

        if bodyDamage:getFakeInfectionLevel() > 100 then
            bodyDamage:setFakeInfectionLevel(100)
            bodyDamage:setIsFakeInfected(false)
            bodyDamage:setReduceFakeInfection(true)
        end
    end

    if bodyDamage:IsFakeInfected() == false and ZombRand(180 / moodleLevel) == 0 then
        --print("Changed to infected true")
        bodyDamage:setIsFakeInfected(true)
        bodyDamage:setReduceFakeInfection(false)
    end
end

function WORdecreaseFakeInfectionLevel(player, bodyDamage, moodleLevel, chance, fakeInfectionLevelDecrease)
    --print("fakeInfectionLevelDecrease: " .. fakeInfectionLevelDecrease)

    local currentFakeInfectionLevel = bodyDamage:getFakeInfectionLevel()

    if chance == 0 then 
        if player:HasTrait("SlowHealer") then
            fakeInfectionLevelDecrease = fakeInfectionLevelDecrease * 0.9;
            --print("player has trait SlowHealer")
            --print("fakeInfectionLevelDecrease: " .. fakeInfectionLevelDecrease)
        elseif player:HasTrait("FastHealer") then
            fakeInfectionLevelDecrease = fakeInfectionLevelDecrease * 1.1;
            --print("player has trait FastHealer")
            --print("fakeInfectionLevelDecrease: " .. fakeInfectionLevelDecrease)
        end
        if player:HasTrait("WeakStomach") then
            fakeInfectionLevelDecrease = fakeInfectionLevelDecrease * 0.8;
            --print("player has trait WeakStomach")
            --print("fakeInfectionLevelDecrease: " .. fakeInfectionLevelDecrease)
        elseif player:HasTrait("IronGut") then
            fakeInfectionLevelDecrease = fakeInfectionLevelDecrease * 1.2;
            --print("player has trait IronGut")
            --print("fakeInfectionLevelDecrease: " .. fakeInfectionLevelDecrease)
        end
        if player:HasTrait("ProneToIllness") then
            fakeInfectionLevelDecrease = fakeInfectionLevelDecrease * 0.7;
            --print("player has trait ProneToIllness")
            --print("fakeInfectionLevelDecrease: " .. fakeInfectionLevelDecrease)
        elseif player:HasTrait("Resilient") then
            fakeInfectionLevelDecrease = fakeInfectionLevelDecrease * 1.3;
            --print("player has trait Resilient")
            --print("fakeInfectionLevelDecrease: " .. fakeInfectionLevelDecrease)
        end

        bodyDamage:setFakeInfectionLevel(currentFakeInfectionLevel - fakeInfectionLevelDecrease)
        if bodyDamage:getFakeInfectionLevel() < 0 then
            bodyDamage:setFakeInfectionLevel(0)
        end

    end

    if bodyDamage:IsFakeInfected() == true then
        if moodleLevel == 0 then
            --print("Changed to infected false")
            bodyDamage:setIsFakeInfected(false)
            bodyDamage:setReduceFakeInfection(true)
        else
            if ZombRand(120 / moodleLevel) == 0 then
                --print("Changed to infected false")
                bodyDamage:setIsFakeInfected(false)
                bodyDamage:setReduceFakeInfection(true)
            end
        end
        
    end
end

function WORsicknessMoodleEffect(bodyDamage, chance, damage)
    --print("running WORsicknessMoodleEffect function")
    --print("chance: " .. chance)
    --print("health: " .. health)
    if chance == 0 then
        local allBodyPart = {"Head", "Neck", "Hand_L", "Hand_R", "ForeArm_L", "ForeArm_R", "UpperArm_L", "UpperArm_R", "Torso_Lower", "Torso_Upper", "Groin", "UpperLeg_L", "UpperLeg_R", "LowerLeg_L", "LowerLeg_R", "Foot_L", "Foot_R"};
	    local randNumber = ZombRand(1, #allBodyPart + 1)
	    local bodyPart = allBodyPart[randNumber]
        local playerBodyPart = WORgetPlayerBodyPartFromString(bodyDamage, bodyPart)
        local currentHealth = playerBodyPart:getHealth()
        playerBodyPart:SetHealth(currentHealth - damage)
        if playerBodyPart:getHealth() < 0 then
            playerBodyPart:SetHealth(0)
        end
    end
end