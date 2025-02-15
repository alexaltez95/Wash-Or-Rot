function WORgetPlayerBodyPartFromString(bodyDamage, bodyPartString)
    local bodyPartAux = BodyPartType.FromString(bodyPartString)
    local playerBodyPart = bodyDamage:getBodyPart(bodyPartAux)
    return playerBodyPart
end