-- Dirtiness Sandbox
local dirtinessMechanic = SandboxVars.WashOrRot.EnableDirtinessMechanic
local dirtinessIncreaseDecreaseRateUntilEffects = SandboxVars.WashOrRot.DirtinessIncreaseDecreaseRateUntilEffects

-- Bloodiness Sandbox
local bloodinessMechanic = SandboxVars.WashOrRot.EnableBloodinessMechanic
local bloodinessIncreaseDecreaseRateUntilEffects = SandboxVars.WashOrRot.BloodinessIncreaseDecreaseRateUntilEffects

-- Itching Sandbox 
local itchingMechanic = SandboxVars.WashOrRot.EnableItchingMechanic

-- Sickness Sandbox
local sicknessMechanic = SandboxVars.WashOrRot.EnableSicknessMechanic

function WORdirtAndBloodMain(player)
    --print("Logger: running WORhandleDirtAndBloodIncrease function");
    
    -- Get the player's worn items
    local wornItems = player:getWornItems()
    -- Get the player's body parts
    local visual = player:getHumanVisual()
    local bodyPartCount = BloodBodyPartType.MAX:index()

    if dirtinessMechanic then
        local overallBodyDirtiness = WORincreaseBodyDirtinessByClothingDirtiness(player, wornItems, visual, bodyPartCount)
        --print("overallBodyDirtiness: " .. overallBodyDirtiness)
        WORhandleDirtinessTimeUntilEffects(player, overallBodyDirtiness, dirtinessIncreaseDecreaseRateUntilEffects)
    end
    
    if bloodinessMechanic then
        local overallBodyBloodiness = WORincreaseBodyBloodinessByClothingBloodiness(player, wornItems, visual, bodyPartCount)
        --print("overallBodyBloodiness: " .. overallBodyBloodiness)
        WORhandleBloodinessTimeUntilEffects(player, overallBodyBloodiness, bloodinessIncreaseDecreaseRateUntilEffects)
    end
    
    player:resetModelNextFrame()
end

function WORdirtAndBloodEffects(player)

    -- Get the player's bodyDamage
    local bodyDamage = player:getBodyDamage()
    -- Get the player's Grimed Moodle
    local moodle = MF.getMoodle("worgrimed", player:getPlayerNum())
    local moodleLevel = moodle:getLevel()
    --print("moodleLevel: " .. moodleLevel)

    if itchingMechanic then
        WORitching(player, moodleLevel)
    end
    if sicknessMechanic then
        WORsickness(player, moodleLevel, bodyDamage)
    end

end

function WOREveryOneMinuteMain()

    for playerIndex = 0, getNumActivePlayers()-1 do
        local player = getSpecificPlayer(playerIndex)
        
        WORgrimedMoodleUpdate(player)
        WORdirtAndBloodEffects(player)
        
    end
end

function WOREveryTenMinuteMain()

    for playerIndex = 0, getNumActivePlayers()-1 do
        local player = getSpecificPlayer(playerIndex)
        
        WORdirtAndBloodMain(player)
        
    end
end

--[[ function WOREveryHourMain()

    for playerIndex = 0, getNumActivePlayers()-1 do
        local player = getSpecificPlayer(playerIndex)
        
        
    end
end ]]

Events.EveryOneMinute.Add(WOREveryOneMinuteMain)
Events.EveryTenMinutes.Add(WOREveryTenMinuteMain)
--Events.EveryHours.Add(WOREveryHourMain)