-- Evidence describes topics, including conditions, not guaranteed positive effects.
BF.categories = {
    "FAITH", "CULTURE", "SCIENCE", "PRODUCTION", "GOLD", "FOOD",
    "TERRAIN", "FEATURE", "RESOURCE", "RIVER", "NATURAL",
    "IMPROVEMENT", "DISTRICT", "BUILDING", "WONDER",
    "GROWTH", "HOUSING", "AMENITIES", "LOYALTY",
    "MILITARY", "RELIGION", "PEOPLE", "TRADE", "OTHER"
}

local arguments = {
    TerrainType="TERRAIN", FeatureType="FEATURE", ResourceType="RESOURCE",
    ResourceClassType="RESOURCE", ImprovementType="IMPROVEMENT",
    DistrictType="DISTRICT", BuildingType="BUILDING", GreatPersonClassType="PEOPLE"
}
local effects = {
    CITY_GROWTH="GROWTH", HOUSING="HOUSING", AMENITIES="AMENITIES",
    LOYALTY="LOYALTY", GREAT_PERSON="PEOPLE", TRADE_ROUTE="TRADE",
    WONDER_ERA_PRODUCTION="WONDER", WONDER_YIELD="WONDER",
    COMBAT_STRENGTH="MILITARY", MILITARY_UNITS="MILITARY",
    RELIGIOUS_SPREAD="RELIGION", RELIGIOUS_UNIT="RELIGION",
    TERRAIN_ADJACENCY="TERRAIN", FEATURE_ADJACENCY="FEATURE",
    FAITH_FROM="FAITH", BUILDING_HOUSING="BUILDING"
}
local terms = {
    en_US = {
        FAITH="faith", CULTURE="culture", SCIENCE="science", PRODUCTION="production",
        GOLD="gold", FOOD="food", GROWTH="growth|grow faster", HOUSING="housing",
        AMENITIES="amenity|amenities", LOYALTY="loyalty", RIVER="river|rivers",
        NATURAL="natural wonder|natural wonders", TRADE="trade route|trade routes",
        PEOPLE="great person|great people|great prophet|great scientist|great general",
        MILITARY="combat strength|military|combat victories|combat units",
        RELIGION="religious|religion|missionaries|apostles|missionary|apostle|religions",
        DISTRICT="district|districts|holy site|holy sites|campus|campuses",
        BUILDING="buildings|building|shrine|shrines|temple|temples",
        TERRAIN="tundra|desert|grassland|plains|snow|coast|mountains|mountain|hills",
        FEATURE="marsh|marshes|rainforest|rainforests|woods|floodplains|oasis",
        RESOURCE="resource|resources",
        IMPROVEMENT="improvements|improvement|mines|mine|camps|camp|pastures|pasture|plantation|plantations|farms|farm|fishing boats|quarries|quarry"
    }
}

local function addText(tags, text)
    local language = Locale.GetCurrentLanguage()
    local dictionary = terms[language and language.Type or "en_US"]
    if not dictionary then return end
    local words = " " .. text:gsub("[^a-z]+", " ") .. " "
    if dictionary == terms.en_US then
        local withoutNatural = words:gsub("natural wonders? ", "")
        if withoutNatural:find(" wonders? ") then tags.WONDER = true end
        words = words:gsub("culture bomb", " "):gsub("barbarian camps?", " ")
    end
    for key, wordsList in pairs(dictionary) do
        for word in wordsList:gmatch("[^|]+") do
            if words:find(" " .. word .. " ", 1, true) then
                tags[key] = true
                break
            end
        end
    end
end

local function group(source, field)
    local groups = {}
    if source then
        for row in source() do
            local key = row[field]
            if key then
                groups[key] = groups[key] or {}
                table.insert(groups[key], row)
            end
        end
    end
    return groups
end

local function indexData()
    return {
        links = group(GameInfo.BeliefModifiers, "BeliefType"),
        mods = group(GameInfo.Modifiers, "ModifierId"),
        args = group(GameInfo.ModifierArguments, "ModifierId"),
        sets = group(GameInfo.RequirementSetRequirements, "RequirementSetId"),
        reqs = group(GameInfo.Requirements, "RequirementId"),
        conditions = group(GameInfo.RequirementArguments, "RequirementId")
    }
end

local data
local function evidence(kind, tags)
    local seen = {}
    local function argument(arg)
        local key = arguments[arg.Name]
        if key then tags[key] = true end
        if arg.Name == "YieldType" then
            local yield = tostring(arg.Value):match("^YIELD_(%u+)$")
            if yield and terms.en_US[yield] then tags[yield] = true end
        elseif arg.Name == "FeatureType" and GameInfo.Features then
            local feature = GameInfo.Features[arg.Value]
            if feature and (feature.NaturalWonder == true or feature.NaturalWonder == 1) then tags.NATURAL = true end
        end
    end
    local function requirements(id)
        for _, link in ipairs(data.sets[id] or {}) do
            for _, req in ipairs(data.reqs[link.RequirementId] or {}) do
                if not req.Inverse or req.Inverse == 0 then
                    local name = req.RequirementType or ""
                    if name:find("_RIVER") then tags.RIVER = true end
                    if name:find("NATURAL_WONDER") then tags.NATURAL = true end
                    for _, arg in ipairs(data.conditions[link.RequirementId] or {}) do
                        argument(arg)
                    end
                end
            end
        end
    end
    local function visit(id)
        if not id or seen[id] then return end
        seen[id] = true
        for _, mod in ipairs(data.mods[id] or {}) do
            for token, key in pairs(effects) do
                if mod.ModifierType:find(token, 1, true) then tags[key] = true end
            end
            requirements(mod.OwnerRequirementSetId)
            requirements(mod.SubjectRequirementSetId)
        end
        for _, arg in ipairs(data.args[id] or {}) do
            if arg.Name == "ModifierId" then visit(arg.Value) else argument(arg) end
        end
    end
    for _, link in ipairs(data.links[kind] or {}) do visit(link.ModifierID) end
end

function BF.classify(rows)
    if not data then data = indexData() end
    local available = {}
    for _, row in ipairs(rows) do
        local tags = {}
        evidence(row.kind, tags)
        addText(tags, row.description)
        if not next(tags) then tags.OTHER = true end
        row.tags = tags
        for key in pairs(tags) do available[key] = true end
    end
    local options = {}
    for _, key in ipairs(BF.categories) do
        if available[key] then table.insert(options, key) end
    end
    return options
end
