function KYCDoNewCharacterInitializations(playernum, character)
    local player = getSpecificPlayer(playernum)
    if player:getModData().KYCbodyDirtiness == nil then
        player:getModData().KYCbodyDirtiness = 0;
    end
    if player:getModData().KYCbodyBloodiness == nil then
        player:getModData().KYCbodyBloodiness = 0;
    end
end

Events.OnCreatePlayer.Add(KYCDoNewCharacterInitializations)