--[[ function STSincreaseClothingWetnessUnderRain(player)
    --print("Logger: running STSincreaseClothingWetnessUnderRain function");
    local climateManager = getClimateManager();
    local rainIntensity = climateManager:getRainIntensity();
    local windIntensity = climateManager:getWindIntensity();
    local wornItems = player:getWornItems();
    local wearingPoncho = false;
    local primaryItem = player:getPrimaryHandItem();
    local secondaryItem = player:getSecondaryHandItem();
    local umbrellaPrimary = primaryItem and primaryItem:isProtectFromRainWhileEquipped();
    local umbrellaSecondary = secondaryItem and secondaryItem:isProtectFromRainWhileEquipped();

    -- FIRST FOR
    for i = 0, wornItems:size() - 1 do
        local item = wornItems:get(i):getItem();
        if string.find(item:getClothingItemName(), "Poncho") then
            wearingPoncho = true;
        end
    end
    if rainIntensity > 0 and player:isOutside() and player:getVehicle() == nil then
        -- SECOND FOR
        for i = 0, wornItems:size() - 1 do
            local item = wornItems:get(i):getItem();
            if item:IsClothing() then
                -- Wearing umbrella
                if umbrellaPrimary or umbrellaSecondary then
                    if wearingPoncho == true then
                        --print("Wearing both Umbrella and Poncho");
                        -- Very high protection against rain.
                        if string.find(item:getClothingItemName(), "Poncho") then
                            STSincreaseItemWetnessByRain(item, rainIntensity, windIntensity, 1);
                        else
                            STSincreaseItemWetnessByRain(item, rainIntensity, windIntensity, 0);
                        end
                    else
                        --print("Wearing only Umbrella");
                        -- Medium protection against rain, increase wetness.
                        STSincreaseItemWetnessByRain(item, rainIntensity, windIntensity, 0.25);
                    end
                    -- Don't wearing umbrella
                else
                    if wearingPoncho == true then
                        --print("Wearing only Poncho");
                        -- Little protection against rain, slightly increase wetness.
                        -- The Poncho covers most of the wetness for clothes under it.
                        if string.find(item:getClothingItemName(), "Poncho") then
                            STSincreaseItemWetnessByRain(item, rainIntensity, windIntensity, 1.5);
                        else
                            STSincreaseItemWetnessByRain(item, rainIntensity, windIntensity, 0.5);
                        end
                    else
                        --print("Neither Umbrella and Poncho are wear");
                        -- No protection against rain, greatly increase wetness.
                        STSincreaseItemWetnessByRain(item, rainIntensity, windIntensity, 3);
                    end
                end
                --print("El item " .. item:getName() .. " tiene " .. item:getWetness() .. " de humedad");
                --print("El item " .. item:getName() .. " tiene " .. item:getWaterResistance() .. " de impermeabilidad");
                --print("El item " .. item:getName() .. " tiene " .. item:getWindresistance() .. " de resistencia al viento");
            end
        end
    end
end

function STSincreaseItemWetnessByRain(item, rainIntensity, windIntensity, extraValue)
    --print("Logger: running STSincreaseItemWetness function");
    local currentWetness = item:getWetness();
    local waterResistance = item:getWaterResistance();
    local windResistance = item:getWindresistance();
    local newWetness = currentWetness + rainIntensity + windIntensity + extraValue - waterResistance - windResistance;
    if newWetness >= 100 then
        item:setWetness(100);
    else
        item:setWetness(newWetness);
    end
end ]]