--local LightFrame = CreateFrame("FRAME",Minimap,"MinimapLightFrame")
--LightFrame:SetAllPoints()
local name,self = ...

local LightTex = Minimap:CreateTexture("MinimapLight","OVERLAY")
LightTex:SetTexture("Interface/AddOns/"..name.."/minimap-light",nil,nil,"TRILINEAR")
LightTex:SetAlpha(0.2)
LightTex:SetAllPoints()

local F=CreateFrame("FRAME","MiniMapLightControl",UIParent)
F:SetScript("OnUpdate",function(self)
	LightTex:SetRotation(GetPlayerFacing() or 0)
end)