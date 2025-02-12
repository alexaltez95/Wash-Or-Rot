function WORsickness(player, moodleLevel, bodyDamage, stats)

    if moodleLevel == 3 then
        --WORincreaseFakeInfectionLevel(player, bodyDamage, ZombRand(5), ZombRand(5))
        WORincreaseFakeInfectionLevel(player, bodyDamage, ZombRand(60), ZombRand(5))
    elseif moodleLevel == 4 then
        --WORincreaseFakeInfectionLevel(player, bodyDamage, ZombRand(3), ZombRand(7))
        WORincreaseFakeInfectionLevel(player, bodyDamage, ZombRand(40), ZombRand(7))
    else
        WORdecreaseFakeInfectionLevel(player, bodyDamage, ZombRand(3), ZombRand(3))
    end
end

function WORincreaseFakeInfectionLevel(player, bodyDamage, chance, fakeInfectionLevelIncrease)
    print("chance: " .. chance)
    print("fakeInfectionLevelIncrease: " .. fakeInfectionLevelIncrease)

    local currentFakeInfectionLevel = bodyDamage:getFakeInfectionLevel()

    if chance == 0 then
        if ZombRand(2) == 0 then
            player:playEmote("worpoisonvomit");
        else
            player:playEmote("worsmellgag");
        end

        print("fakeInfectionLevelIncrease: " .. fakeInfectionLevelIncrease)

        if player:HasTrait("SlowHealer") then
            fakeInfectionLevelIncrease = fakeInfectionLevelIncrease * 1.1;
            print("player has trait SlowHealer")
            print("fakeInfectionLevelIncrease: " .. fakeInfectionLevelIncrease)
        elseif player:HasTrait("FastHealer") then
            fakeInfectionLevelIncrease = fakeInfectionLevelIncrease * 0.9;
            print("player has trait FastHealer")
            print("fakeInfectionLevelIncrease: " .. fakeInfectionLevelIncrease)
        end
        if player:HasTrait("WeakStomach") then
            fakeInfectionLevelIncrease = fakeInfectionLevelIncrease * 1.2;
            print("player has trait WeakStomach")
            print("fakeInfectionLevelIncrease: " .. fakeInfectionLevelIncrease)
        elseif player:HasTrait("IronGut") then
            fakeInfectionLevelIncrease = fakeInfectionLevelIncrease * 0.8;
            print("player has trait IronGut")
            print("fakeInfectionLevelIncrease: " .. fakeInfectionLevelIncrease)
        end
        if player:HasTrait("ProneToIllness") then
            fakeInfectionLevelIncrease = fakeInfectionLevelIncrease * 1.3;
            print("player has trait ProneToIllness")
            print("fakeInfectionLevelIncrease: " .. fakeInfectionLevelIncrease)
        elseif player:HasTrait("Resilient") then
            fakeInfectionLevelIncrease = fakeInfectionLevelIncrease * 0.7;
            print("player has trait Resilient")
            print("fakeInfectionLevelIncrease: " .. fakeInfectionLevelIncrease)
        end

        bodyDamage:setFakeInfectionLevel(currentFakeInfectionLevel + fakeInfectionLevelIncrease)

        if bodyDamage:getFakeInfectionLevel() > 100 then
            bodyDamage:setFakeInfectionLevel(100)
            bodyDamage:setIsFakeInfected(false)
            bodyDamage:setReduceFakeInfection(true)
        end
    end

    if currentFakeInfectionLevel > 75 and bodyDamage:isIsFakeInfected() == false then
        if ZombRand(180) == 0 then 
            print("Changed to infected true")
            bodyDamage:setIsFakeInfected(true)
        end
    end
end

function WORdecreaseFakeInfectionLevel(player, bodyDamage, chance, fakeInfectionLevelDecrease)
    print("fakeInfectionLevelDecrease: " .. fakeInfectionLevelDecrease)

    local currentFakeInfectionLevel = bodyDamage:getFakeInfectionLevel()

    if chance == 0 then 
        if player:HasTrait("SlowHealer") then
            fakeInfectionLevelDecrease = fakeInfectionLevelDecrease * 0.9;
            print("player has trait SlowHealer")
            print("fakeInfectionLevelDecrease: " .. fakeInfectionLevelDecrease)
        elseif player:HasTrait("FastHealer") then
            fakeInfectionLevelDecrease = fakeInfectionLevelDecrease * 1.1;
            print("player has trait FastHealer")
            print("fakeInfectionLevelDecrease: " .. fakeInfectionLevelDecrease)
        end
        if player:HasTrait("WeakStomach") then
            fakeInfectionLevelDecrease = fakeInfectionLevelDecrease * 0.8;
            print("player has trait WeakStomach")
            print("fakeInfectionLevelDecrease: " .. fakeInfectionLevelDecrease)
        elseif player:HasTrait("IronGut") then
            fakeInfectionLevelDecrease = fakeInfectionLevelDecrease * 1.2;
            print("player has trait IronGut")
            print("fakeInfectionLevelDecrease: " .. fakeInfectionLevelDecrease)
        end
        if player:HasTrait("ProneToIllness") then
            fakeInfectionLevelDecrease = fakeInfectionLevelDecrease * 0.7;
            print("player has trait ProneToIllness")
            print("fakeInfectionLevelDecrease: " .. fakeInfectionLevelDecrease)
        elseif player:HasTrait("Resilient") then
            fakeInfectionLevelDecrease = fakeInfectionLevelDecrease * 1.3;
            print("player has trait Resilient")
            print("fakeInfectionLevelDecrease: " .. fakeInfectionLevelDecrease)
        end

        bodyDamage:setFakeInfectionLevel(currentFakeInfectionLevel - fakeInfectionLevelDecrease)
        if bodyDamage:getFakeInfectionLevel() < 0 then
            bodyDamage:setFakeInfectionLevel(0)
        end

    end

    if ZombRand(180) == 0 then 
        bodyDamage:setIsFakeInfected(false)
        bodyDamage:setReduceFakeInfection(true)
    end
end