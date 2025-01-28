function WORhandleDirtAndBloodIncrease(player)
    --print("Logger: running WORhandleDirtAndBloodIncrease function");
    WORincreaseBodyDirtinessByClothingDirtiness(player)
    WORincreaseBodyBloodinessByClothingBloodiness(player)
    player:resetModelNextFrame()
end

function WOREveryOneMinuteMain()

    for playerIndex = 0, getNumActivePlayers()-1 do
        local player = getSpecificPlayer(playerIndex)

        local dirtinessMechanic = SandboxVars.WashOrRot.EnableDirtinessMechanic
        if dirtinessMechanic then
            WORhandleDirtAndBloodIncrease(player)
        end

        local bloodinessMechanic = SandboxVars.WashOrRot.EnableBloodinessMechanic
        if bloodinessMechanic then
            WORhandleDirtAndBloodIncrease(player)
        end
    end
end

Events.EveryOneMinute.Add(WOREveryOneMinuteMain)