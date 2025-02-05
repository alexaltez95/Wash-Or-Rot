function WORsickness(player, moodle, bodyDamage, stats)

    local moodleLevel = moodle:getLevel()
    if moodleLevel == 3 then
        WORincreaseFakeInfectionLevel(player, bodyDamage, ZombRand(5), ZombRand(5))
    elseif moodleLevel == 4 then
        WORincreaseFakeInfectionLevel(player, bodyDamage, ZombRand(3), ZombRand(7))
    end

end

function WORincreaseFakeInfectionLevel(player, bodyDamage, chance, fakeInfectionLevelIncrease)

    if chance == 0 then
        if ZombRand(2) == 0 then
            player:playEmote("worpoisonvomit");
        else
            player:playEmote("worsmellgag");
        end

        if player:HasTrait("SlowHealer") then
            fakeInfectionLevelIncrease = fakeInfectionLevelIncrease * 1.1;
            --print("DT Logger: player has trait SlowHealer");
            --print("DT Logger: Poison: " .. poison);
        elseif player:HasTrait("FastHealer") then
            fakeInfectionLevelIncrease = fakeInfectionLevelIncrease * 0.9;
            --print("DT Logger: player has trait FastHealer");
            --print("DT Logger: Poison: " .. poison);
        end
        if player:HasTrait("WeakStomach") then
            fakeInfectionLevelIncrease = fakeInfectionLevelIncrease * 1.2;
            --print("DT Logger: player has trait WeakStomach");
            --print("DT Logger: Poison: " .. poison);
        elseif player:HasTrait("IronGut") then
            fakeInfectionLevelIncrease = fakeInfectionLevelIncrease * 0.8;
            --print("DT Logger: player has trait IronGut");
            --print("DT Logger: Poison: " .. poison);
        end
        if player:HasTrait("ProneToIllness") then
            fakeInfectionLevelIncrease = fakeInfectionLevelIncrease * 1.3;
            --print("DT Logger: player has trait ProneToIllness");
            --print("DT Logger: Poison: " .. poison);
        elseif player:HasTrait("Resilient") then
            fakeInfectionLevelIncrease = fakeInfectionLevelIncrease * 0.7;
            --print("DT Logger: player has trait Resilient");
            --print("DT Logger: Poison: " .. poison);
        end

        local currentFakeInfectionLevel = bodyDamage:getFakeInfectionLevel()
        bodyDamage:setFakeInfectionLevel(currentFakeInfectionLevel + fakeInfectionLevelIncrease);

        if bodyDamage:getFakeInfectionLevel() > 100 then
            bodyDamage:setFakeInfectionLevel(100)
            --bodyDamage:setReduceFakeInfection(true)
        end
    end
end