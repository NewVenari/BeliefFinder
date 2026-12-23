include("BF_Search")
include("BF_Filters")
local filters, options, page = {}, {}, 0
local channel
local rows, mode = {}, 0
local settlementKey = "LOC_BELIEF_RELIGIOUS_SETTLEMENTS_NAME"
local settlementAvailable = false
local sortLabels = {[0]="LOC_BF_DEFAULT", [1]="LOC_BF_ASC", [-1]="LOC_BF_DESC"}

local function updateSettlement(pantheon)
    settlementAvailable = false
    Controls.Settlement:SetHide(not pantheon)
    if not pantheon then return end

    settlementAvailable = BF.featuredPantheon(rows, settlementKey)
    local status, tip
    if settlementAvailable then
        status = "[COLOR_GREEN]" .. Locale.Lookup("LOC_BF_AVAILABLE") .. "[ENDCOLOR]"
        tip = "LOC_BF_LOCATE"
    elseif settlementAvailable == false then
        status = "[COLOR_RED]" .. Locale.Lookup("LOC_BF_UNAVAILABLE") .. "[ENDCOLOR]"
        tip = "LOC_BF_BLOCKED"
    else
        status = Locale.Lookup("LOC_BF_MISSING")
        tip = "LOC_BF_ABSENT"
    end
    Controls.Settlement:SetText(Locale.Lookup(settlementKey) .. "  " .. status)
    Controls.Settlement:SetToolTipString(Locale.Lookup(tip))
    Controls.Settlement:SetDisabled(not settlementAvailable)
end

local function refresh()
    local matches, count = {}, 0
    local query = Controls.Query:GetText()
    for _, row in ipairs(rows) do
        if BF.matches(row, query, filters) then
            count = count + 1
            matches[row.kind] = count
        end
    end
    local label = count == 0 and Locale.Lookup("LOC_BF_NONE") or Locale.Lookup("LOC_BF_COUNT", count, #rows)
    Controls.Count:SetText(label)
    Controls.FilterCount:SetText(label)
    local names = {}
    for _, key in ipairs(options) do
        if filters[key] then table.insert(names, Locale.Lookup("LOC_BF_" .. key)) end
    end
    Controls.Filters:SetText(Locale.Lookup("LOC_BF_FILTERS") .. " (" .. #names .. ")")
    Controls.Filters:SetToolTipString(#names > 0 and table.concat(names, ", ") or Locale.Lookup("LOC_BF_FILTER_TIP"))
    -- Keep the active state visible on the Details view without obscuring
    -- the original title or the selected beliefs.
    if BF.normalize(query):find("%S") then
        table.insert(names, 1, Locale.Lookup("LOC_BF_SEARCH_ACTIVE"))
    end
    local title = Locale.Lookup("LOC_BF_TITLE")
    if #names > 0 then
        title = title .. "   |   " .. Locale.Lookup("LOC_BF_FILTERED") .. " " .. count .. "/" .. #rows
    end
    Controls.ReturnButton:SetSizeX(#names > 0 and 290 or 150)
    Controls.ReturnButton:SetText(title)
    Controls.ReturnButton:SetToolTipString(table.concat(names, ", "))
    LuaEvents.BF_Display(channel, matches)
end

local function clear()
    Controls.Query:SetText("")
    refresh()
end

local function sort(value)
    mode = value
    BF.sort(rows, mode)
    Controls.Sort:SetText(Locale.Lookup(sortLabels[mode]))
end

local function showFilters(show)
    Controls.FilterPage:SetHide(not show)
    Controls.Tools:SetHide(show)
    if not show then return end
    for i = 1, 8 do
        local key = options[page * 8 + i]
        local button = Controls["Choice" .. i]
        button:SetHide(not key)
        if key then
            button:SetText((filters[key] and "[ICON_Checkmark] " or "") .. Locale.Lookup("LOC_BF_" .. key))
        end
    end
    local pages = math.max(1, math.ceil(#options / 8))
    Controls.Next:SetHide(pages < 2)
    Controls.Next:SetText(Locale.Lookup("LOC_BF_NEXT") .. " " .. (page + 1) .. "/" .. pages)
end

local function reset()
    filters, page = {}, 0
    showFilters(false)
    sort(0)
    clear()
end

local function details(show)
    Controls.Tools:SetHide(show)
    Controls.ReturnButton:SetHide(not show)
    LuaEvents.BF_Details(channel, show)
end

for i = 1, 8 do
    Controls["Choice" .. i]:RegisterCallback(Mouse.eLClick, function()
        local key = options[page * 8 + i]
        if filters[key] then filters[key] = nil else filters[key] = true end
        showFilters(true)
        refresh()
    end)
end
Controls.Filters:RegisterCallback(Mouse.eLClick, function() showFilters(true) end)
Controls.Done:RegisterCallback(Mouse.eLClick, function() showFilters(false) end)
Controls.Next:RegisterCallback(Mouse.eLClick, function()
    page = (page + 1) % math.max(1, math.ceil(#options / 8))
    showFilters(true)
end)
Controls.Sort:RegisterCallback(Mouse.eLClick, function()
    sort(({[0]=1, [1]=-1, [-1]=0})[mode])
    refresh()
end)
Controls.Reset:RegisterCallback(Mouse.eLClick, reset)
Controls.Settlement:RegisterCallback(Mouse.eLClick, function()
    if not settlementAvailable then return end
    filters, page = {}, 0
    Controls.Query:SetText(Locale.Lookup(settlementKey))
    refresh()
end)
Controls.Query:RegisterStringChangedCallback(refresh)
Controls.Clear:RegisterCallback(Mouse.eLClick, clear)
Controls.Details:RegisterCallback(Mouse.eLClick, function() details(true) end)
Controls.ReturnButton:RegisterCallback(Mouse.eLClick, function() details(false) end)
LuaEvents.BF_Show.Add(function(source, types)
    local chooser = ContextPtr:GetParent():GetID() == "TopGrid"
    channel = chooser and "pantheon" or "religion"
    if source ~= channel then return end
    if chooser then
        -- Leave room for the drawer's overlapping banner.
        Controls.Tools:SetOffsetY(40)
        Controls.FilterPage:SetOffsetY(40)
        Controls.ReturnButton:SetOffsetY(38)
    end
    rows = BF.index(types)
    updateSettlement(chooser or (rows[1] ~= nil and rows[1].class == "BELIEF_CLASS_PANTHEON"))
    options = BF.classify(rows)
    details(false)
    reset()
end)
