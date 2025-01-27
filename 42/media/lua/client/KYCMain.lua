--[[ function STSEveryOneMinuteMain()
    for playerIndex = 0, getNumActivePlayers()-1 do
        local player = getSpecificPlayer(playerIndex);
        STSincreaseClothingWetnessUnderRain(player);
        STSincreaseClothingWetnessUnderSnow(player)
    end

end

Events.EveryOneMinute.Add(STSEveryOneMinuteMain); ]]

--[[ function KYCEveryTenMinutesMain()

    for playerIndex = 0, getNumActivePlayers()-1 do
        local player = getSpecificPlayer(playerIndex);
        KYCincreaseBodyDirtinessByItemDirtiness(player);
    end
end

Events.EveryTenMinutes.Add(KYCEveryTenMinutesMain); ]]

function KYCEveryOneMinuteMain()

    for playerIndex = 0, getNumActivePlayers()-1 do
        local player = getSpecificPlayer(playerIndex);
        KYCincreaseBodyDirtinessByClothingDirtiness(player);
    end
end

Events.EveryOneMinute.Add(KYCEveryOneMinuteMain)