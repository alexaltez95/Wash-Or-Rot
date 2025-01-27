--[[ function STSincreaseClothingWetnessUnderSnow(player)
    --print("Logger: running STSincreaseClothingWetnessUnderSnow function");
    local climateManager = getClimateManager();
    local snowIntensity = climateManager:getSnowIntensity();
    local windIntensity = climateManager:getWindIntensity();
    local fogIntensity = climateManager:getFogIntensity();
    local wornItems = player:getWornItems();

    if snowIntensity > 0 and player:isOutside() and player:getVehicle() == nil then
        -- SECOND FOR
        for i = 0, wornItems:size() - 1 do
            local item = wornItems:get(i):getItem();
            if item:IsClothing() then
                STSincreaseItemWetnessBySnow(item, snowIntensity, windIntensity, fogIntensity, 1);
                --print("El item " .. item:getName() .. " tiene " .. item:getWetness() .. " de humedad");
                --print("El item " .. item:getName() .. " tiene " .. item:getWaterResistance() .. " de impermeabilidad");
                --print("El item " .. item:getName() .. " tiene " .. item:getWindresistance() .. " de resistencia al viento");
                --print("El item " .. item:getName() .. " tiene " .. item:getInsulation() .. " de aislamiento");
            end
        end
    end
end

function STSincreaseItemWetnessBySnow(item, snowIntensity, windIntensity, fogIntensity, extraValue)
    --print("Logger: running STSincreaseItemWetnessBySnow function");
    local currentWetness = item:getWetness();
    if currentWetness == 0 then
        currentWetness = 10;
    end
    local waterResistance = item:getWaterResistance();
    local windResistance = item:getWindresistance();
    local insulation = item:getInsulation();
    local newWetness = currentWetness + snowIntensity + windIntensity + fogIntensity + extraValue - waterResistance - windResistance - insulation;
    if newWetness >= 100 then
        item:setWetness(100);
    else
        item:setWetness(newWetness);
    end
end ]]