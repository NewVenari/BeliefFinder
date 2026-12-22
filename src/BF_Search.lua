BF = {}

function BF.normalize(text)
    local plain = Locale.ToLower(text or "")
    plain = plain:gsub("%[icon_([^%]]+)%]", " %1 "):gsub("%b[]", " ")
    return (plain:gsub("[_%s]+", " "))
end

function BF.index(types)
    local rows, groups = {}, {}
    for i, kind in ipairs(types) do
        local belief = GameInfo.Beliefs[kind]
        local name = Locale.Lookup(belief.Name)
        local description = BF.normalize(Locale.Lookup(belief.Description))
        local class = belief.BeliefClassType
        groups[class] = groups[class] or i
        rows[i] = {
            group = groups[class], original = i,
            kind = kind, name = name, class = belief.BeliefClassType,
            description = description, text = BF.normalize(name) .. " " .. description
        }
    end
    return rows
end

function BF.sort(rows, mode)
    table.sort(rows, function(a, b)
        if mode == 0 then return a.original < b.original end
        if a.group ~= b.group then return a.group < b.group end
        local comparison = Locale.Compare(a.name, b.name)
        if comparison == 0 then return a.original < b.original end
        return comparison * mode < 0
    end)
end

function BF.matches(row, query, filters)
    for key in pairs(filters or {}) do
        if not row.tags[key] then return false end
    end
    for word in BF.normalize(query):gmatch("%S+") do
        if not row.text:find(word, 1, true) then return false end
    end
    return true
end
