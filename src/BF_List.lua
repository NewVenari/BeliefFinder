-- Both installed BeliefSlot templates put BeliefIcon directly under BeliefButton.
-- Only observe the native population pass. Never allocate, release or click a slot.
function BF_CreateList(channel, details)
    local list = {}
    local collecting, panel, stack, scroll
    local buttons, types
    local icon = SetBeliefIcon
    function SetBeliefIcon(control, kind, size)
        icon(control, kind, size)
        if collecting then
            local button = control:GetParent()
            if button:GetID() == "BeliefButton" then
                types[#types + 1] = kind
                buttons[kind] = button
            end
        end
    end

    function list.collect(populate, ...)
        buttons, types = {}, {}
        collecting = true
        populate(...)
        collecting = false
    end

    function list.show(parent, target, scroller)
        stack, scroll = target, scroller
        if not panel then
            panel = ContextPtr:LoadNewContext("BF_Panel", parent)
            if not panel then return end
        elseif panel:GetParent() ~= parent then
            panel:ChangeParent(parent)
        end
        panel:SetHide(false)
        LuaEvents.BF_Show(channel, types)
    end

    function list.hide()
        if panel then panel:SetHide(true) end
        stack = nil
    end

    function list.suspend(selected)
        if panel then panel:SetHide(selected) end
    end

    LuaEvents.BF_Details.Add(function(source, show)
        if source == channel and stack then details(show) end
    end)

    LuaEvents.BF_Display.Add(function(source, matches)
        if source ~= channel or not stack then return end
        local rank = {}
        for kind, button in pairs(buttons) do
            rank[tostring(button)] = matches[kind]
            button:SetHide(not matches[kind])
        end
        -- Pooled and filtered instances sort after visible buttons.
        stack:SortChildren(function(a, b)
            return (rank[tostring(a)] or math.huge) < (rank[tostring(b)] or math.huge)
        end)
        stack:CalculateSize()
        stack:ReprocessAnchoring()
        scroll:CalculateSize()
        scroll:ReprocessAnchoring()
        scroll:SetScrollValue(0)
    end)
    return list
end
