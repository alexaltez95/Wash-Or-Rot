-- Dirtiness Sandbox
local dirtinessMechanic = SandboxVars.WashOrRot.EnableDirtinessMechanic
local dirtinessIncreaseDecreaseRateUntilEffects = SandboxVars.WashOrRot.DirtinessIncreaseDecreaseRateUntilEffects

-- Bloodiness Sandbox
local bloodinessMechanic = SandboxVars.WashOrRot.EnableBloodinessMechanic
local bloodinessIncreaseDecreaseRateUntilEffects = SandboxVars.WashOrRot.BloodinessIncreaseDecreaseRateUntilEffects

function WORhandleDirtAndBloodIncrease(player)
    --print("Logger: running WORhandleDirtAndBloodIncrease function");
    
    -- Get the player's worn items
    local wornItems = player:getWornItems()
    -- Get the player's body parts
    local visual = player:getHumanVisual()
    local bodyPartCount = BloodBodyPartType.MAX:index()
    -- Get the player's bodyDamage
    local bodyDamage = player:getBodyDamage()
    -- Get the player's stats
    local stats = player:getStats()

    if dirtinessMechanic then
        local overallBodyDirtiness = WORincreaseBodyDirtinessByClothingDirtiness(player, wornItems, visual, bodyPartCount)
        print("overallBodyDirtiness: " .. overallBodyDirtiness)
        WORhandleDirtinessTimeUntilEffects(player, overallBodyDirtiness, dirtinessIncreaseDecreaseRateUntilEffects)
    end
    
    if bloodinessMechanic then
        local overallBodyBloodiness = WORincreaseBodyBloodinessByClothingBloodiness(player, wornItems, visual, bodyPartCount)
        print("overallBodyBloodiness: " .. overallBodyBloodiness)
        WORhandleBloodinessTimeUntilEffects(player, overallBodyBloodiness, bloodinessIncreaseDecreaseRateUntilEffects)
    end
    
    player:resetModelNextFrame()
end

function WOREveryOneMinuteMain()

    for playerIndex = 0, getNumActivePlayers()-1 do
        local player = getSpecificPlayer(playerIndex)
        
        WORhandleDirtAndBloodIncrease(player)
        WORgrimedMoodleUpdate(player)
    end
end

Events.EveryOneMinute.Add(WOREveryOneMinuteMain)