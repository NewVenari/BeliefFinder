include("ReligionScreen")
include("BF_List")

local populate, reset = PopulateAvailableBeliefs, ResetState
local adding
local function details(show)
    if adding then
        Controls.AddBeliefsReligionImage:SetHide(not show)
        Controls.AddBeliefsReligionStack:SetHide(not show)
    else
        Controls.ReligionOrPatheonImage:SetHide(not show)
        Controls.ReligionOrPatheonTitle:SetHide(not show)
    end
end

local list = BF_CreateList("religion", details)
function ResetState()
    if adding ~= nil then
        details(true)
        list.hide()
        adding = nil
    end
    reset()
end

function PopulateAvailableBeliefs(class)
    list.collect(populate, class)
    adding = not Controls.AddBeliefs:IsHidden()
    if adding then
        list.show(Controls.AddBeliefs, Controls.AddAvailableBeliefs, Controls.AddAvailableBeliefsScrollbar)
    else
        list.show(Controls.SelectBeliefs, Controls.AvailableBeliefs, Controls.AvailableBeliefsScrollbar)
    end
end
