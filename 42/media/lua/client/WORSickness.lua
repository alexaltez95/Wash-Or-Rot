function WORsickness(player, moodleLevel, bodyDamage, stats)

    if moodleLevel == 3 then
        --WORincreaseFakeInfectionLevel(player, bodyDamage, ZombRand(5), ZombRand(5))
        WORincreaseFakeInfectionLevel(player, bodyDamage, 0, 1)
    elseif moodleLevel == 4 then
        --WORincreaseFakeInfectionLevel(player, bodyDamage, ZombRand(3), ZombRand(7))
        WORincreaseFakeInfectionLevel(player, bodyDamage, 0, 1)
    end

end

function WORincreaseFakeInfectionLevel(player, bodyDamage, chance, fakeInfectionLevelIncrease)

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

        local currentFakeInfectionLevel = bodyDamage:getFakeInfectionLevel()
        bodyDamage:setFakeInfectionLevel(currentFakeInfectionLevel + fakeInfectionLevelIncrease);

        if bodyDamage:getFakeInfectionLevel() > 100 then
            bodyDamage:setFakeInfectionLevel(100)
            --bodyDamage:setReduceFakeInfection(true)
        end
    end
end