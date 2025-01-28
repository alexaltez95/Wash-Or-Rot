function KYChandleDirtAndBloodIncrease(player)
    --print("Logger: running KYChandleDirtAndBloodIncrease function");
    KYCincreaseBodyDirtinessByClothingDirtiness(player)
    KYCincreaseBodyBloodinessByClothingBloodiness(player)
    player:resetModelNextFrame()
end

function KYCEveryOneMinuteMain()

    for playerIndex = 0, getNumActivePlayers()-1 do
        local player = getSpecificPlayer(playerIndex)

        local dirtinessMechanic = SandboxVars.KeepYourselfClean.EnableDirtinessMechanic
        if dirtinessMechanic then
            KYChandleDirtAndBloodIncrease(player)
        end

        local bloodinessMechanic = SandboxVars.KeepYourselfClean.EnableBloodinessMechanic
        if bloodinessMechanic then
            KYChandleDirtAndBloodIncrease(player)
        end
    end
end

Events.EveryOneMinute.Add(KYCEveryOneMinuteMain)