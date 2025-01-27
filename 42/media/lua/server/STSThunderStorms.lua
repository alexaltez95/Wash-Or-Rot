--[[ function STSworldSoundsByThunderstorms(x, y, strike, light, rumble)
    print("Storm coordinates: " .. x)
    print("Storm coordinates: " .. y)
    if strike and rumble then
        addSound(nil, x, y, 0, SandboxVars.SurvivingTheStorm.ThunderSoundRadius, SandboxVars.SurvivingTheStorm.ThunderSoundRadius);
    end

end

Events.OnThunderEvent.Add(STSworldSoundsByThunderstorms) ]]