-- Use the installed screen and its original instance managers.
include("ReligionScreen")

local populate, icon, disable, reset = PopulateAvailableBeliefs, SetBeliefIcon, SetBeliefSlotDisabled, ResetState
local panel, collecting, active
local buttons, types, icons = {}, {}, {}

function SetBeliefIcon(control, kind, size)
    icon(control, kind, size)
    if collecting then icons[tostring(control)] = kind end
end

function SetBeliefSlotDisabled(slot, disabled)
    disable(slot, disabled)
    if collecting and not disabled then
        local kind = icons[tostring(slot.BeliefIcon)]
        if kind then
            types[#types + 1] = kind
            buttons[kind] = slot.BeliefButton
        end
    end
end

local function showDetails(details)
    if not active then return end
    if active.adding then
        Controls.AddBeliefsReligionImage:SetHide(not details)
        Controls.AddBeliefsReligionStack:SetHide(not details)
    else
        Controls.ReligionOrPatheonImage:SetHide(not details)
        Controls.ReligionOrPatheonTitle:SetHide(not details)
    end
end

local function display(matches)
    if not active then return end
    local rank = {}
    for kind, button in pairs(buttons) do
        rank[tostring(button)] = matches[kind]
        button:SetHide(not matches[kind])
    end
    -- Hidden pooled instances have no rank and belong after visible rows.
    active.stack:SortChildren(function(a, b)
        return (rank[tostring(a)] or math.huge) < (rank[tostring(b)] or math.huge)
    end)
    RealizeStack(active.stack, active.scroll)
    active.scroll:SetScrollValue(0)
end

function ResetState()
    if active then
        showDetails(true)
        panel:SetHide(true)
        active = nil
    end
    reset()
end

function PopulateAvailableBeliefs(class)
    buttons, types, icons = {}, {}, {}
    collecting = true
    populate(class)
    collecting = false

    local adding = not Controls.AddBeliefs:IsHidden()
    local parent = adding and Controls.AddBeliefs or Controls.SelectBeliefs
    if not panel then
        panel = ContextPtr:LoadNewContext("BF_Panel", parent)
        if not panel then return end
    else
        panel:ChangeParent(parent)
    end
    active = {
        adding = adding,
        stack = adding and Controls.AddAvailableBeliefs or Controls.AvailableBeliefs,
        scroll = adding and Controls.AddAvailableBeliefsScrollbar or Controls.AvailableBeliefsScrollbar
    }
    panel:SetHide(false)
    LuaEvents.BF_Show(types)
end

LuaEvents.BF_Display.Add(display)
LuaEvents.BF_Details.Add(showDetails)
