-- Offline stand-ins. No engine, real UI, or player operations.
local function control()
    local c = { text = "" }
    function c:SetHide(v) self.hidden = v end
    function c:IsHidden() return self.hidden end
    function c:RegisterCallback(k, f) self[k] = f end
    function c:RegisterStringChangedCallback(f) self.changed = f end
    function c:SetText(v) self.text = v end
    function c:GetText() return self.text end
    function c:ChangeParent(parent) self.parent = parent end
    function c:SortChildren(compare) table.sort(self.children, compare) end
    function c:LocalizeAndSetText(v) self:SetText(v) end
    function c:SetScrollValue(v) self.scroll = v end
    function c:SetToolTipString(v) self.tip = v end
    return c
end
local function controls()
    return setmetatable({}, {__index=function(t,k) t[k]=control() return t[k] end})
end
LuaEvents = setmetatable({}, {__index=function(t,k)
    local handler
    t[k]=setmetatable({Add=function(f) handler=f end}, {__call=function(_,...) return handler(...) end})
    return t[k]
end})
Locale.GetCurrentLanguage=function() return {Type="en_US"} end
Locale.ToUpper=string.upper
Locale.Compare=function(a,b) return a==b and 0 or a<b and -1 or 1 end
Mouse={eLClick="click",eMouseEnter="hover"}
local base, child = controls(), controls()
Controls=base
ContextPtr={}
function ContextPtr:LoadNewContext(name,parent)
    local env=setmetatable({Controls=child},{__index=_G})
    assert(loadfile("src/"..name..".lua","t",env))()
    local panel=control()
    panel:ChangeParent(parent)
    return panel
end
function include(name)
    if name~="ReligionScreen" then dofile("src/"..name..".lua") end
end
local data={}
local function add(kind,name,desc,class)
    local row={Index=#data+1,BeliefType=kind,Name=name,Description=desc,BeliefClassType=class}
    data[row.Index],data[kind]=row,row
end
add("A","Zen","desert faith","BELIEF_CLASS_PANTHEON")
add("B","Arc","river gold","BELIEF_CLASS_PANTHEON")
add("C","Taken","gold","BELIEF_CLASS_PANTHEON")
add("D","Hill","food","BELIEF_CLASS_FOLLOWER")
add("E","Sea","gold","BELIEF_CLASS_WORSHIP")
GameInfo.Beliefs=setmetatable(data,{__call=function()
    local i=0
    return function() i=i+1 return data[i] end
end})
m_pGameReligion={
    IsInSomePantheon=function(_,id) return id==3 end,
    IsInSomeReligion=function() return false end,
    IsTooManyForReligion=function() return false end
}
m_SelectedBeliefs={}
local selected
function OnBeliefSelected(id) selected=id end
function SetBeliefIcon() end
function SetBeliefSlotDisabled() end
function ResetState() end
function RealizeStack() end
local im={}
function im:ResetInstances() m_Beliefs.Stack.children={} end
function im:GetInstance()
    local slot=controls()
    table.insert(m_Beliefs.Stack.children,slot.BeliefButton)
    return slot
end
function choose(adding,class)
    ResetState()
    base.AddBeliefs:SetHide(not adding)
    local stack=adding and base.AddAvailableBeliefs or base.AvailableBeliefs
    m_Beliefs={IM=im,Stack=stack}
    PopulateAvailableBeliefs(class)
    return stack.children
end
dofile("src/BF_Religion.lua")
local list=choose(false,"BELIEF_CLASS_PANTHEON")
assert(#list==2)
local first, second=list[1],list[2]
child.Sort.click()
assert(list[1]==second)
child.Sort.click()
assert(list[1]==first)
child.Query:SetText("river")
child.Query.changed()
assert(first.hidden and not second.hidden)
child.Query:SetText("no matches")
child.Query.changed()
assert(list[1].hidden and list[2].hidden and child.Count.text=="LOC_BF_NONE")
child.Clear.click()
assert(not list[1].hidden and not list[2].hidden and not selected)
child.Sort.click()
child.Reset.click()
assert(list[1]==first and not selected)
child.Filters.click()
child.Choice1.click()
assert(not first.hidden and second.hidden)
child.Choice2.click()
assert(first.hidden and second.hidden)
child.Done.click()
child.Reset.click()
assert(not first.hidden and not second.hidden)
child.Details.click()
assert(not base.ReligionOrPatheonTitle.hidden)
child.ReturnButton.click()
list[2].click()
assert(selected==2)
selected=nil
assert(#choose(false,"BELIEF_CLASS_FOLLOWER")==1)
m_SelectedBeliefs={4}
assert(#choose(true,nil)==1 and base.AddBeliefsReligionStack.hidden)
ResetState()
assert(not selected and not base.AddBeliefsReligionStack.hidden)
