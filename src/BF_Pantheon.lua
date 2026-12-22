include("PantheonChooser")
include("BF_List")

local realize, selection = Realize, RealizeCurrentSelection
local detailsVisible = false
local function details(show)
    detailsVisible = show
    Controls.ReligionOrPatheonImage:SetHide(not show)
    Controls.ReligionOrPatheonTitle:SetHide(not show)
end

local list = BF_CreateList("pantheon", details)
function Realize()
    list.collect(realize)
    -- BeliftStack is the actual spelling in PantheonChooser.xml.
    list.show(Controls.TopGrid, Controls.BeliftStack, Controls.BeliftStack:GetParent())
end

function RealizeCurrentSelection()
    selection()
    -- Give back the whole header during native confirmation. Cancel restores search.
    local selected = not Controls.SelectedBeliefGrid:IsHidden()
    list.suspend(selected)
    Controls.ReligionOrPatheonImage:SetHide(not (selected or detailsVisible))
    Controls.ReligionOrPatheonTitle:SetHide(not (selected or detailsVisible))
end
