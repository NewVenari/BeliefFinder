include("BF_Search")
local rows = {}

local function refresh()
    local matches, count = {}, 0
    local query = Controls.Query:GetText()
    for _, row in ipairs(rows) do
        if BF.matches(row, query) then
            count = count + 1
            matches[row.kind] = count
        end
    end
    Controls.Count:SetText(count == 0 and Locale.Lookup("LOC_BF_NONE")
        or Locale.Lookup("LOC_BF_COUNT", count, #rows))
    LuaEvents.BF_Display(matches)
end

local function clear()
    Controls.Query:SetText("")
    refresh()
end

local function details(show)
    Controls.Tools:SetHide(show)
    Controls.ReturnButton:SetHide(not show)
    LuaEvents.BF_Details(show)
end

Controls.Query:RegisterStringChangedCallback(refresh)
Controls.Clear:RegisterCallback(Mouse.eLClick, clear)
Controls.Details:RegisterCallback(Mouse.eLClick, function() details(true) end)
Controls.ReturnButton:RegisterCallback(Mouse.eLClick, function() details(false) end)
LuaEvents.BF_Show.Add(function(types)
    rows = BF.index(types)
    details(false)
    clear()
end)
