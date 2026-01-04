--Unused in the end
truelch_ArchiveAlly = Pawn:new{
	Name = "Archive ally",
	Health = 1,
	MoveSpeed = 3,
	Image = "SmallTank1",
	SkillList = { "Deploy_TankShot" },
	SoundLocation = "/mech/brute/tank",
	DefaultTeam = TEAM_PLAYER,
	ImpactMaterial = IMPACT_METAL,
	Corpse = false,
	Neutral = true,
}
AddPawn("truelch_ArchiveAlly")

--Deploy uncontrollable allied archive tank
function truelch_ArchiveMode:fire(p1, p2, se)
	local damage = SpaceDamage(p2, 0)
	damage.sPawn = "truelch_ArchiveAlly"
	se:AddArtillery(damage, "effects/shotup_tank.png")
end


--se:AddVoice("TODO_RST", -1) --TODO

--local pop = VoicePopup()
--pop.pawn = pawnId
--pop.text = "Some text"
--Game:AddVoicePopup(pop) --what's the difference?

--TriggerVoiceEvent(VoiceEvent(voiceId, PAWN_ID_CEO, 0))

--I found the following in tosx Cauldron Pilots:

--ret:AddScript([[
--	local cast = { main = ]]..Pawn:GetId()..[[ }
--	modapiext.dialog:triggerRuledDialog("Pilot_Skill_AZ", cast)
--]])

--se:AddVoice("Truelch_Trap_Requested", -1) --doesn't work

--V1: Mass swap + 20 acid
function truelch_DetritusMode:targetingOld(point)
	local points = {}
	
	for j = 0, 7 do
		for i = 0, 7 do
			local curr = Point(i, j)
			points[#points+1] = curr
		end
	end

	return points
end

--V1: Mass swap + 20 acid
function truelch_DetritusMode:fireOld(p1, p2, se)
	---- MASS SWAP ----	

	--1st step: save all pawns positions
	local posList = {}
	local pawns = extract_table(Board:GetPawns(TEAM_ANY))
	for _, id in ipairs(pawns) do
		LOG("pawn: "..Board:GetPawn(id):GetMechName()..", point: "..Board:GetPawn(id):GetSpace():GetString())
		LOG("type(_): "..type(_))
		LOG("string(_): "..tostring(_))
		--table.insert(posList, Board:GetPawn(id):GetSpace())
		if not Board:GetPawn(id):IsGuarding() then
			posList[#posList+1] = Board:GetPawn(id):GetSpace()
		end
	end

	LOG("posList count: "..tostring(#posList))
	--2nd step: teleport toward the next (or previous??) position in the list
	for _, pos in pairs(posList) do
		local index = _ + 1
		--if index >= #posList then
		if index > #posList then
			index = 1
		end

		LOG("_: "..tostring(_)..", index: "..tostring(index))
		LOG("posList["..tostring(_).."]: "..posList[_]:GetString())

		local pawn = Board:GetPawn(pawns[_])
		if pawn ~= nil then
			LOG("pawn exists! -> pos: "..pawn:GetSpace():GetString())
		else
			LOG("pawn is nil!")
		end

		local p1 = pawn:GetSpace()
		local p2 = posList[index]

		LOG("p1: "..p1:GetString())
		LOG("p2: "..p2:GetString())

		--se:AddScript(Board:GetPawn(pawns[_]):SetSpace(posList[index]))
		--ret:AddTeleport(p1, p2, FULL_DELAY)

		--ae_weapons.lua, function Science_TC_SwapOther:GetFinalEffect(p1, p2, p3) (line 3416)
		--[[
		local delay = Board:IsPawnSpace(p3) and 0 or FULL_DELAY
		ret:AddTeleport(p2,p3, delay)
		
		if delay ~= FULL_DELAY then
			ret:AddTeleport(p3,p2, FULL_DELAY)
		end
		]]
	end

	---- A.C.I.D. ----
	--1st step: register all authorized position (unoccupied)
	local posList = {}
	for j = 0, Board:GetSize().y - 1 do
		for i = 0, Board:GetSize().x - 1 do
			local curr = Point(i, j)
			if not Board:IsBlocked(curr, PATH_PROJECTILE) then
				posList[#posList+1] = curr
			end
		end
	end

	for i = 0, math.min(#posList, 20) do
		LOG("list count: "..tostring(#posList))
		--local randIndex = math.random(1, #posList)
		--posList
	end

end


local function canBeFlooded(point)
	return Board:IsValid(point)
		--Let's try this instead:
		and not Board:IsBlocked(point, PATH_PROJECTILE)
		and Board:GetTerrain(point) ~= TERRAIN_CHASM
		--Maybe the stuff below won't take account of custom tiles:
		--[[
		and (Board:GetTerrain(point) == TERRAIN_ROAD
			or Board:GetTerrain(point) == TERRAIN_FOREST
			or Board:GetTerrain(point) == TERRAIN_SAND
			or Board:GetTerrain(point) == TERRAIN_WATER --idk about the water though...
			or Board:GetTerrain(point) == TERRAIN_ICE   --if I add water, I'll add this
			or Board:GetTerrain(point) == TERRAIN_LAVA) --LOL maybe it'll look stupid, idk
			--What about chasms?
		and not Board:IsPawnSpace(point)
		]]
end

se:AddScript([[
	local cast = { main = ]]..Board:GetPawn(p1):GetId()..[[ }
	modapiext.dialog:triggerRuledDialog("Truelch_Airstrike_Requested", cast)
]])

--[[
ISLAND NAMES:
Archive:    archive
R.S.T.:     rst
Pinnacle:   pinnacle
Detritus:   detritus

Meridia:    Meridia
Nautilus:   Nautilus_island_id
Candy:      tatu_Candy_Island

Farline:    FarLine
Watchtower: Watchtower
Vertex:     ????
]]

LOG(atlas_FiringModeWeaponFramework)
LOG(save_table(atlas_FiringModeWeaponFramework))

LOG(atlas_FiringModeWeaponFramework.move)
LOG(save_table(atlas_FiringModeWeaponFramework.move))

LOG(atlas_FiringModeWeaponFramework.move.aFM_ModeList)
LOG(save_table(atlas_FiringModeWeaponFramework.move.aFM_ModeList))

LOG(atlas_FiringModeWeaponFramework.move.aFM_ModeList[1])
LOG(save_table(atlas_FiringModeWeaponFramework.move.aFM_ModeList[1]))

---------------------------------------------------------------------------------

LOG(GetCurrentMission().atlas_FMW)
LOG(save_table(GetCurrentMission().atlas_FMW))

GetCurrentMission().atlas_FMW.Curr[0][50]

---------------------------------------------------------------------------------

Naut_Trapped_Building
Trapped_Building

archive_trapped_1
archive_trapped_2
rst_trapped_1
rst_trapped_2
pinnacle_trapped_1
pinnacle_trapped_2
detritus_trapped_1
detritus_trapped_2
Meridia_trapped_1
Meridia_trapped_2
Nautilus_island_id_trapped_1
Nautilus_island_id_trapped_2
tatu_Candy_Island_trapped_1
tatu_Candy_Island_trapped_2
FarLine_trapped_1
FarLine_trapped_2
Watchtower_trapped_1
Watchtower_trapped_2
Vertex_trapped_1
Vertex_trapped_2

truelch_PinnacleAlly
truelch_MeridiaWall
truelch_WatchtowerAlly

--What does that do:
Board:ClearSpace(p)





--TODO: do a loop
modApi:appendAsset("img/units/mission/Nautilus_island_id_trapped_1.png",  mod.resourcePath .."img/units/mission/Nautilus_island_id_trapped_1.png")
modApi:appendAsset("img/units/mission/Nautilus_island_id_trapped_1d.png", mod.resourcePath .."img/units/mission/Nautilus_island_id_trapped_1d.png")
modApi:appendAsset("img/units/mission/Nautilus_island_id_trapped_2.png",  mod.resourcePath .."img/units/mission/Nautilus_island_id_trapped_2.png")
modApi:appendAsset("img/units/mission/Nautilus_island_id_trapped_2d.png", mod.resourcePath .."img/units/mission/Nautilus_island_id_trapped_2d.png")

--Note: keep Loop = true
ANIMS.BaseUnit = Animation:new { Image = "units/player/mech_punch_1.png", PosX = -24, PosY = 0, Loop = true, Time = 0.3 } --wtf
--ANIMS.BaseUnit = Animation:new { Image = "units/player/mech_punch_1.png", PosX = -24, PosY = 0, Loop = false, Time = 0.3 } --wtf

ANIMS.archive_trapped_1  = ANIMS.BaseUnit:new          { Image = "units/mission/archive_trapped_1.png" --[[, PosX = -24, PosY = 0]], Loop = false }
ANIMS.archive_trapped_1a = ANIMS.archive_trapped_1:new { Image = "units/mission/archive_trapped_1.png", Loop = false }
ANIMS.archive_trapped_1d = ANIMS.archive_trapped_1:new { Image = "units/mission/archive_trapped_1d.png", NumFrames = 12, Loop = false }

modApi:runLater(function()
	LOG("1 frame later")
	if pawn ~= nil then LOG(pawn:GetSpace():GetString()) end
    modApi:runLater(function()
    LOG("2 frames later")
    if pawn ~= nil then LOG(pawn:GetSpace():GetString()) end
    modApi:runLater(function()
    LOG("3 frames later")
    if pawn ~= nil then LOG(pawn:GetSpace():GetString()) end
    modApi:runLater(function()
    LOG("4 frames later")
    if pawn ~= nil then LOG(pawn:GetSpace():GetString()) end
    modApi:runLater(function()
    LOG("5 frames later")
    if pawn ~= nil then LOG(pawn:GetSpace():GetString()) end
    modApi:runLater(function()
    LOG("6 frames later")
    if pawn ~= nil then LOG(pawn:GetSpace():GetString()) end
    modApi:runLater(function()
    LOG("7 frames later")
    if pawn ~= nil then LOG(pawn:GetSpace():GetString()) end
    modApi:runLater(function()
    LOG("8 frames later")
    if pawn ~= nil then LOG(pawn:GetSpace():GetString()) end
    modApi:runLater(function()
    LOG("9 frames later")
    if pawn ~= nil then LOG(pawn:GetSpace():GetString()) end
    modApi:runLater(function()
    LOG("10 frames later")
    if pawn ~= nil then LOG(pawn:GetSpace():GetString()) end
    modApi:runLater(function()
    LOG("11 frames later")
    if pawn ~= nil then LOG(pawn:GetSpace():GetString()) end
    modApi:runLater(function()
    LOG("12 frames later")
    if pawn ~= nil then LOG(pawn:GetSpace():GetString()) end
    modApi:runLater(function()
    LOG("13 frames later")
    if pawn ~= nil then LOG(pawn:GetSpace():GetString()) end
    modApi:runLater(function()
    LOG("14 frames later")
    if pawn ~= nil then LOG(pawn:GetSpace():GetString()) end
    modApi:runLater(function()
    LOG("15 frames later")
    if pawn ~= nil then LOG(pawn:GetSpace():GetString()) end
    end)
    end)
    end)
    end)
    end)
    end)
    end)
    end)
    end)
    end)
	end)
    end)
    end)
    end)
    end)
