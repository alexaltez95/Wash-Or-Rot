function KYCTestAddDirtinessAndBloodToAllClothing(playernum, character)
    local player = getPlayer()
    -- Get the player's worn items
    local wornItems = player:getWornItems()

    -- Calculate the total dirtiness from all worn clothing
    for i = 0, wornItems:size() - 1 do
        local item = wornItems:get(i):getItem()
        if item:IsClothing() then
            item:setDirtyness(100)
            item:setBloodLevel(100)
        end
    end
end

Events.OnGameStart.Add(KYCTestAddDirtinessAndBloodToAllClothing)