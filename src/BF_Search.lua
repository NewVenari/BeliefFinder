BF = {}

function BF.normalize(text)
    local plain = Locale.ToLower(text or "")
    plain = plain:gsub("%[icon_([^%]]+)%]", " %1 "):gsub("%b[]", " ")
    return (plain:gsub("[_%s]+", " "))
end

function BF.index(types)
    local rows = {}
    for i, kind in ipairs(types) do
        local belief = GameInfo.Beliefs[kind]
        local name = Locale.Lookup(belief.Name)
        rows[i] = {
            kind = kind, name = name, class = belief.BeliefClassType,
            text = BF.normalize(name .. " " .. Locale.Lookup(belief.Description))
        }
    end
    return rows
end

function BF.matches(row, query)
    for word in BF.normalize(query):gmatch("%S+") do
        if not row.text:find(word, 1, true) then return false end
    end
    return true
end
