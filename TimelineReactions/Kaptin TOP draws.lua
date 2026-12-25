local tbl = 
{
	[3] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "Kaptin TOP",
				uuid = "fc6bcf60-c2d4-0128-87c0-43485e2bf536",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "Kaptin TOP",
				name = "P1",
				uuid = "32f88f90-bc85-ede3-828c-4090e64b958b",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
				},
				conditions = 
				{
				},
				displayPath = "Kaptin TOP/P1",
				eventType = 13,
				execute = "self.used = true\nlocal s = data.kptDrawLoop\nif not s or not s.visible or TimeSince(s.visible) > 160 then return end\nlocal p = TensorCore.mGetPlayer()\nif not p or not p.alive or not p.incombat or p.localmapid ~= 1122 or p.id ~= s.me then return end\nlocal w, h = GUI:GetScreenSize()\ns.flags = s.flags or (GUI.WindowFlags_NoTitleBar + GUI.WindowFlags_AlwaysAutoResize +\n    GUI.WindowFlags_NoMove + GUI.WindowFlags_NoInputs + GUI.WindowFlags_NoSavedSettings +\n    GUI.WindowFlags_NoFocusOnAppearing + GUI.WindowFlags_NoBringToFrontOnFocus)\nGUI:SetNextWindowPos(w*0.5, h*0.68, GUI.SetCond_Always, 0.5, 0.5)\nlocal visible = GUI:Begin(\"##KptDrawLoop\", true, s.flags)\nif visible then\n    GUI:SetWindowFontScale(1.04)\n    GUI:Text(s.label)\nend\nGUI:End()",
				executeType = 2,
				loop = true,
				mechanicTime = 15,
				name = "Program Loop - CW or CCW from 4",
				timeRange = true,
				timelineIndex = 3,
				timerEndOffset = 44,
				timerStartOffset = -3,
				uuid = "94f3f22f-b723-ba0d-be29-bedfd31251d3",
				version = 2.1,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "self.used = true\ndata.kptDrawLoop = nil",
							name = "Clear personal guide",
							uuid = "959f8f4b-a212-2e5d-ae18-4743b74df4d3",
							version = 2.2,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "Kaptin TOP/P1",
				eventType = 17,
				mechanicTime = 15,
				name = "Program Loop - Clear on cancel",
				timeRange = true,
				timelineIndex = 3,
				timerEndOffset = 45,
				timerStartOffset = -15,
				uuid = "12a364e1-03e0-5376-9d01-2664b88f43ae",
				version = 2.1,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
				},
				conditions = 
				{
				},
				displayPath = "Kaptin TOP/P1",
				eventType = 12,
				execute = "self.used = true\nlocal s = data.kptDrawLoop\nif not s then return end\ns.visible = nil\nlocal p = TensorCore.mGetPlayer()\nif not p or not p.incombat then return end\nif not p.alive or p.id ~= s.me or p.localmapid ~= 1122 then\n    data.kptDrawLoop = nil\n    return\nend\nlocal now = Now()\nlocal age = 1000*(TensorReactions_CurrentTimer - s.started)\nlocal wave = s.wave\nif age<0 then return end\nif age>42150 then\n    data.kptDrawLoop = nil\n    return\nend\n-- Recover a missed Blaster only when the next pair is actually present.\nwhile wave<4 and age>14850+9000*(wave-1) and s.rounds[wave+1].count==2 do\n    wave=wave+1\n    s.wave=wave\nend\nif not Argus then return end\nif not s.rosterOK and (now >= s.nextRoster or not s.retry or TensorReactions_CurrentTimer>=s.retry) then\n    s.rosterOK = s.roster()\n    s.nextRoster = now + 120\n    s.retry = TensorReactions_CurrentTimer+0.12\nend\nif not s.number then return end\ns.visible=now\ns.label=s.caption(wave)\nif not s.rosterOK then return end\nif s.scan and (s.number==wave or s.tether==wave) then s.label=s.wait[wave] end\nlocal tower = s.number == wave\nif not tower and wave~=s.tether then return end\nlocal round = s.rounds[wave]\nif round.hit then return end\nlocal dir = s.destination(round, tower)\nif round.invalid or (tower and not dir) then return end\nlocal boss = TensorCore.mGetEntity(s.boss)\nif not boss or not boss.alive or boss.contentid ~= 7695 or not boss.pos or not p.pos then return end\n\nlocal mode\nif tower then\n    local pos = round.towers[dir]\n    s.point(p.pos,pos.x,pos.y,pos.z)\n    mode = \"TOWER\"\nelse\n    local origin = boss.pos\n    local a, b = s.carriers()\n    local mine, target, other\n    if dir and not (a and b) then\n        local direct=false\n        for _,t in pairs(Argus.getTethersOnEnt(s.me) or {}) do\n            if t.type==89 and t.sourceid==s.me and t.targetid==s.boss then direct=true;break end\n        end\n        if direct then\n            s.point(p.pos,100+18*s.dx[dir],origin.y,100+18*s.dz[dir])\n            s.label=s.labels[dir]..\"   DROP\"\n            return\n        end\n    end\n    if a and b then\n        local first, second = TensorCore.mGetEntity(a), TensorCore.mGetEntity(b)\n        if not first or not second or not first.alive or not second.alive or not first.pos or not second.pos then return end\n        -- Before the tower pair spawns, only known ownership can identify the assignment.\n        if not dir and a ~= s.me and b ~= s.me and a ~= s.mate and b ~= s.mate then return end\n        mine = s.pick(round, a, b, origin, first.pos, second.pos)\n        if not mine then return end\n        target = mine == a and first.pos or second.pos\n        other = mine == a and second.pos or first.pos\n    else\n        -- During a handoff the other tether can briefly be absent. Trust only a sole local 89.\n        local held = false\n        for _, t in pairs(Argus.getTethersOnEnt(s.boss) or {}) do\n            if t.type == 89 then\n                if held or t.sourceid ~= s.me or t.partnerid ~= s.me or t.targetid ~= s.boss then return end\n                held = true\n            end\n        end\n        if not held then return end\n        mine, target = s.me, p.pos\n        round.mine, round.other, round.ambiguous = mine, nil, false\n    end\n\n    local dx, dz = target.x-origin.x, target.z-origin.z\n    local length = math.sqrt(dx*dx + dz*dz)\n    local start = 0\n    if other then\n        -- Clip the rails outside a capsule around the entire finite partner tether.\n        local ox, oz = other.x-origin.x, other.z-origin.z\n        local otherSq = ox*ox + oz*oz\n        local dot = dx*ox + dz*oz\n        if s.clearRail(1,dx,dz,ox,oz,dot,otherSq) then\n            local low, high = 0, 1\n            for i = 1, 10 do\n                local mid = (low+high)*0.5\n                if s.clearRail(mid,dx,dz,ox,oz,dot,otherSq) then high = mid else low = mid end\n            end\n            start = high\n        else\n            start = 1\n        end\n    end\n\n    if mine ~= s.me and length > 0 and start < 1 then\n        -- Type 89 exposes actor IDs and no bone positions. Match its raised ends on P1 Omega.\n        local bossY, carrierY = origin.y + 3.8, target.y + 1.4\n        local dy = carrierY-bossY\n        local sideX, sideZ = 0.37*dz/length, -0.37*dx/length\n        -- Explicit XYZ endpoints keep the rails on the same slope at every heading.\n        -- Short spans let the visible part render when an end crosses the camera edge.\n        local span = (1-start)*math.sqrt(length*length+dy*dy)\n        local pieces = math.max(1, math.ceil(span/2))\n        local x1, y1, z1 = origin.x+start*dx, bossY+start*dy, origin.z+start*dz\n        for i = 1, pieces do\n            local t = start+(1-start)*i/pieces\n            local x2, y2, z2 = origin.x+t*dx, bossY+t*dy, origin.z+t*dz\n            Argus.addLineFilled(x1+sideX, y1, z1+sideZ, x2+sideX, y2, z2+sideZ, 0xFF28FF30, 5, 0)\n            Argus.addLineFilled(x1-sideX, y1, z1-sideZ, x2-sideX, y2, z2-sideZ, 0xFF28FF30, 5, 0)\n            x1, y1, z1 = x2, y2, z2\n        end\n    end\n    if not dir then\n        if mine==s.me then s.label=s.early and \"HELD   |   CW from 4\" or \"HELD   |   CCW from 4\" end\n        return\n    end\n    if mine == s.me then\n        mode = \"DROP\"\n        local x, y, z = 100 + 18*s.dx[dir], origin.y, 100 + 18*s.dz[dir]\n        s.point(p.pos,x,y,z)\n    else\n        if start >= 1 or length == 0 then return end\n        mode = \"TAKE GREEN\"\n        if other and s.separated(origin,target,other) then\n            s.point(p.pos,origin.x+0.60*dx,origin.y,origin.z+0.60*dz)\n        end\n    end\nend\nif s.mode ~= mode or s.dir ~= dir or s.labelWave ~= wave then\n    local place = mode==\"TAKE GREEN\" and (\"then drop \"..s.labels[dir]) or s.labels[dir]\n    s.instruction = mode..\"  \"..place..\"    |    \"..s.scan\n    s.mode, s.dir, s.labelWave = mode, dir, wave\nend\ns.label=s.instruction",
				executeType = 2,
				loop = true,
				mechanicTime = 15,
				name = "Program Loop - Personal ground guide",
				timeRange = true,
				timelineIndex = 3,
				timerEndOffset = 44,
				timerStartOffset = -3,
				uuid = "6f4da868-7445-f2be-ae2d-04adb86fa3fd",
				version = 2.1,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "self.used = true\nlocal s = data.kptDrawLoop\nif s then\n    s.record(eventArgs.x, eventArgs.y, eventArgs.z, 1000*(TensorReactions_CurrentTimer-s.started))\n    if s.rounds[s.wave].invalid then s.visible = nil end\nend",
							conditions = 
							{
								
								{
									"6731f7f8-3ed0-5131-ada3-e87d3134ed6e",
									true,
								},
								
								{
									"a2b71d57-35bd-bd80-926a-6396c9b1da51",
									true,
								},
								
								{
									"7a80c952-5649-7e9b-b280-217efd95d329",
									true,
								},
							},
							name = "Record offset tower center",
							uuid = "ade9645c-1cc1-a436-928b-77c3b8847eea",
							version = 2.2,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							comparator = 3,
							dequeueIfLuaFalse = true,
							eventArgType = 5,
							eventIntValue = 2013245,
							name = "Loop tower effect",
							uuid = "6731f7f8-3ed0-5131-ada3-e87d3134ed6e",
							version = 5,
						},
					},
					
					{
						data = 
						{
							category = "Event",
							comparator = 3,
							dequeueIfLuaFalse = true,
							eventArgType = 2,
							eventIntValue = 7,
							name = "Tower spawn type",
							uuid = "a2b71d57-35bd-bd80-926a-6396c9b1da51",
							version = 5,
						},
					},
					
					{
						data = 
						{
							category = "Event",
							comparator = 3,
							dequeueIfLuaFalse = true,
							eventArgType = 3,
							eventIntValue = 5,
							name = "Tower spawn flags",
							uuid = "7a80c952-5649-7e9b-b280-217efd95d329",
							version = 5,
						},
					},
				},
				displayPath = "Kaptin TOP/P1",
				eventType = 29,
				loop = true,
				mechanicTime = 15,
				name = "Program Loop - Record tower pairs",
				timeRange = true,
				timelineIndex = 3,
				timerEndOffset = 36,
				uuid = "69abbd3d-f637-2e2c-8770-7e7f081139fc",
				version = 2.1,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "self.used = true\nlocal s = data.kptDrawLoop\nif s then\n    s.nextTether, s.a, s.b = 0, nil, nil\n    if s.mode ~= \"Tower\" then s.visible = nil end\nend",
							name = "Refresh live tether ownership",
							uuid = "d43db9f3-8916-ffe0-97d2-76e22b487dbe",
							version = 2.2,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "Kaptin TOP/P1",
				eventType = 15,
				loop = true,
				mechanicTime = 15,
				name = "Program Loop - Refresh tether holders",
				timeRange = true,
				timelineIndex = 3,
				timerEndOffset = 44,
				uuid = "9fb96637-6ca8-bb1f-a047-8a9ed619b530",
				version = 2.1,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "self.used = true\nlocal s = data.kptDrawLoop\nif not s or eventArgs.entityID ~= s.boss then return end\nlocal wave = s.batch(1000*(TensorReactions_CurrentTimer-s.started), 14200)\nif not wave or wave < s.wave or (wave == 4) ~= (eventArgs.spellID == 31497) then return end\ns.visible = nil\nif wave == 4 then\n    data.kptDrawLoop = nil\nelse\n    s.wave, s.nextTether, s.a, s.b = wave + 1, 0, nil, nil\nend",
							conditions = 
							{
								
								{
									"71375d04-e61d-d2af-a3b1-66a88e658643",
									true,
								},
								
								{
									"34158349-bb66-0f58-807c-05c788e792c7",
									true,
								},
							},
							name = "Advance on Omega's cast",
							uuid = "2b229a17-530b-cf42-a8e7-f4a7a91ad7e7",
							version = 2.2,
						},
					},
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "self.used = true\nlocal s = data.kptDrawLoop\nif not s then return end\nlocal wave = s.batch(1000*(TensorReactions_CurrentTimer-s.started), 14200)\nif wave == s.wave then\n    s.rounds[wave].hit = true\n    s.visible = nil\nend",
							conditions = 
							{
								
								{
									"88c6db06-fa6d-cfa3-af53-b26aa632cbfd",
									true,
								},
								
								{
									"34158349-bb66-0f58-807c-05c788e792c7",
									true,
								},
							},
							name = "Clear resolved guidance",
							uuid = "11c76caf-fef6-5064-ad4f-fa34bdd8b181",
							version = 2.2,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							name = "Blaster wave end",
							spellIDList = 
							{
								31496,
								31497,
							},
							uuid = "71375d04-e61d-d2af-a3b1-66a88e658643",
							version = 5,
						},
					},
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							name = "Loop impact",
							spellIDList = 
							{
								31492,
								31494,
								31498,
							},
							uuid = "88c6db06-fa6d-cfa3-af53-b26aa632cbfd",
							version = 5,
						},
					},
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 2,
							eventEntityContentID = 7695,
							name = "Omega",
							uuid = "34158349-bb66-0f58-807c-05c788e792c7",
							version = 5,
						},
					},
				},
				displayPath = "Kaptin TOP/P1",
				eventType = 2,
				loop = true,
				mechanicTime = 15,
				name = "Program Loop - Resolve waves",
				timeRange = true,
				timelineIndex = 3,
				timerEndOffset = 45,
				timerStartOffset = 8,
				uuid = "d52edd35-ff45-c61d-9af0-bb54e8fdea3b",
				version = 2.1,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "self.used = true\nlocal p = TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid ~= 1122 or not p.incombat then return end\nlocal s = {\n    started = 15, boss = eventArgs.entityID, me = p.id, wave = 1,\n    slots = {\"M1\",\"M2\",\"T1\",\"T2\",\"R1\",\"R2\",\"H1\",\"H2\"},\n    buffs = {3004,3005,3006,3451}, members = {},\n    labels = {\"N\",\"E\",\"S\",\"W\"}, dx = {0,1,0,-1}, dz = {-1,0,1,0},\n    rounds = {}, nextRoster = 0, nextTether = 0\n}\ndata.kptDrawLoop = s\nfor i = 1, 4 do s.rounds[i] = {towers = {}, count = 0} end\n\n-- Clock windows identify a spawn/impact batch. Only Omega's real cast advances a wave.\nfunction s.batch(age, first)\n    local wave = math.floor((age - first + 4500) / 9000) + 1\n    if wave >= 1 and wave <= 4 and math.abs(age - first - (wave - 1) * 9000) < 2250 then\n        return wave\n    end\nend\n\nfunction s.sector(dx, dz)\n    local ax, az = math.abs(dx), math.abs(dz)\n    if math.max(ax, az) < 3 or math.abs(ax - az) < 0.18 * math.max(ax, az) then return end\n    if ax > az then return dx > 0 and 2 or 4 end\n    return dz > 0 and 3 or 1\nend\n\nfunction s.record(x, y, z, age)\n    local i = s.batch(age, 4300)\n    if not i or i < s.wave or i > 4 then return end\n    local round = s.rounds[i]\n    if type(x) ~= \"number\" or type(y) ~= \"number\" or type(z) ~= \"number\" or\n       not (math.abs(x) < math.huge and math.abs(y) < math.huge and math.abs(z) < math.huge) then\n        round.invalid = true\n        return\n    end\n    local dx, dz = x - 100, z - 100\n    local dir = s.sector(dx, dz)\n    local major, minor = math.max(math.abs(dx), math.abs(dz)), math.min(math.abs(dx), math.abs(dz))\n    if not dir or math.abs(major - 12) > 0.6 or math.abs(minor - 3) > 0.6 then\n        round.invalid = true\n        return\n    end\n    local previous = round.towers[dir]\n    if previous then\n        if math.abs(previous.x-x) > 0.1 or math.abs(previous.y-y) > 0.1 or math.abs(previous.z-z) > 0.1 then\n            round.invalid = true\n        end\n        return\n    end\n    round.towers[dir] = {x=x, y=y, z=z}\n    round.count = round.count + 1\n    if round.count > 2 then round.invalid = true end\nend\n\n-- Match the two numbered players while their debuffs are active. A partial\n-- roster can still determine a tank's order against every other job group.\nlocal function numberOf(e)\n    local n\n    for i,b in ipairs(s.buffs) do\n        if TensorCore.hasBuff(e,b) then\n            if n then return end\n            n=i\n        end\n    end\n    return n\nend\ns.members[p.id]=true\nfunction s.roster()\n    local R=AnyoneCore and AnyoneCore.Roster\n    local me=TensorCore.mGetPlayer()\n    if not me or me.id~=s.me then return false end\n    if not s.number then\n        local n=numberOf(me)\n        if not n then return false end\n        s.number=n\n        s.tether=(n+1)%4+1\n        s.order=\"TOWER \"..n..\"   /   TETHER \"..s.tether\n    end\n    if s.mate then return true end\n    local slot=R and R.mySlot and R.mySlot()\n    local known=slot and R.idOf(slot)\n    if known and known~=s.me then return false end\n    local mate,priority,myRank\n    if slot and R.isReady() and R.current() then\n        for rank,name in ipairs(s.slots) do\n            local id=R.idOf(name)\n            if type(id)~=\"number\" or id<=0 or id==3758096384 or R.slotOf(id)~=name then return false end\n            s.members[id]=true\n            if id==s.me then\n                myRank=rank\n            elseif TensorCore.hasBuff(id,s.buffs[s.number]) then\n                if mate then return false end\n                mate,priority=id,rank\n            end\n        end\n        if not mate or not myRank then return false end\n        s.early=myRank<priority\n    else\n        local prio={meleeDPS=1,tanks=2,physicalRangedDPS=3,magicalRangedDPS=3,healers=4}\n        local own=me.job and prio[TensorCore.getJobGroup(me.job)]\n        if not own then return false end\n        local group\n        for _,e in pairs(TensorCore.getEntityGroupList(\"Party\") or {}) do\n            if e.id and e.id>0 and e.id~=3758096384 then\n                s.members[e.id]=true\n                if e.id~=s.me and numberOf(e)==s.number then\n                    if mate or not e.job then return false end\n                    mate,group=e.id,TensorCore.getJobGroup(e.job)\n                end\n            end\n        end\n        if not mate then return false end\n        local other=prio[group]\n        if not other then return false end\n        if own~=other then s.early=own<other\n        else\n            local prefix=({\"M\",\"T\",\"R\",\"H\"})[own]\n            if slot~=prefix..\"1\" and slot~=prefix..\"2\" then return false end\n            s.early=slot==prefix..\"1\"\n        end\n        s.partial=true\n    end\n    s.mate=mate\n    s.scan=s.early and \"CW from 4\" or \"CCW from 4\"\n    s.wait={[s.number]=\"TOWER \"..s.number..\"   |   \"..s.scan, [s.tether]=\"TETHER \"..s.tether..\"   |   \"..s.scan}\n    return true\nend\nfunction s.member(id)\n    if s.members[id] then return true end\n    if s.partial then\n        for _,e in pairs(TensorCore.getEntityGroupList(\"Party\") or {}) do\n            if e.id and e.id>0 then s.members[e.id]=true end\n        end\n    end\n    return s.members[id]\nend\n\nfunction s.destination(round, tower)\n    if round.invalid or round.count ~= 2 then return end\n    for j = 1, 4 do\n        local dir = s.early and j or 5-j\n        if (round.towers[dir] ~= nil) == tower then return dir end\n    end\nend\n\nfunction s.carriers()\n    local list = Argus.getTethersOnEnt(s.boss)\n    if not list then return end\n    local first, second\n    for _, t in pairs(list) do\n        if t.type == 89 then\n            local id = t.sourceid\n            if t.targetid ~= s.boss or not id or t.partnerid ~= id or not s.member(id) then return end\n            if not first then first = id\n            elseif first ~= id and not second then second = id\n            else return end\n        end\n    end\n    if first and second then return first, second end\nend\n\n-- Track a line by its surviving endpoint. A double transfer has no persistent line ID.\nfunction s.pick(round, a, b, boss, posA, posB)\n    local chosen\n    if a == s.me or b == s.mate then chosen = a\n    elseif b == s.me or a == s.mate then chosen = b\n    elseif round.mine then\n        if a == round.mine or b == round.other then chosen = a\n        elseif b == round.mine or a == round.other then chosen = b\n        else round.ambiguous = true end\n    elseif not round.ambiguous then\n        local da = s.sector(posA.x-boss.x, posA.z-boss.z)\n        local db = s.sector(posB.x-boss.x, posB.z-boss.z)\n        if da and db and da ~= db then\n            chosen = ((da < db) == s.early) and a or b\n        end\n    end\n    if not chosen then\n        if round.ambiguous then round.mine, round.other = nil, nil end\n        return\n    end\n    round.mine, round.other, round.ambiguous = chosen, chosen == a and b or a, false\n    return chosen\nend\n\n-- Only color a reachable interior portion of the chosen segment clear of the second line.\nfunction s.separated(origin, target, other)\n    local dx, dz = target.x-origin.x, target.z-origin.z\n    local ox, oz = other.x-origin.x, other.z-origin.z\n    local otherLength = ox*ox + oz*oz\n    if dx*dx + dz*dz < 16 or otherLength < 1 then return false end\n    local t = math.max(0, math.min(1, 0.60*(dx*ox + dz*oz)/otherLength))\n    local gapX, gapZ = 0.60*dx - t*ox, 0.60*dz - t*oz\n    return gapX*gapX + gapZ*gapZ >= 4\nend\nfunction s.clearRail(t,dx,dz,ox,oz,dot,otherSq)\n    local u = otherSq > 0 and math.max(0, math.min(1, t*dot/otherSq)) or 0\n    local x,z = t*dx-u*ox, t*dz-u*oz\n    return x*x + z*z >= 0.9*0.9\nend\n-- One arrow from the player's actual feet. Leave the spot visible on arrival.\nfunction s.point(pos,x,y,z)\n    local dx,dz=x-pos.x,z-pos.z\n    local d=math.sqrt(dx*dx+dz*dz)\n    s.red=s.red or TensorCore.getCachedDrawer(0xFF0000FF,0xFF0000FF,0xFF0000FF,0xFFFFFFFF,2)\n    s.ring=s.ring or TensorCore.getCachedDrawer(0x2640FF40,0x2640FF40,0x2640FF40,0xFF40FF40,2.5)\n    local flag=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\n    if s.ring then s.ring:addCircle(x,y,z,0.82,false,flag) end\n    if not s.red or d<0.7 then return end\n    local head=math.min(2.6,d*0.49)\n    local heading=TensorCore.getHeadingToTarget2(pos.x,pos.y,pos.z,x,y,z)\n    s.red:addArrow(pos.x,y,pos.z,heading,d-head,math.min(0.94,head*0.55),head,head*1.12,false,flag)\nend\nfunction s.caption(wave)\n    if s.cachedWave~=wave then\n        local nextAction=s.number==wave and \"TOWER\" or s.tether==wave and \"TETHER\" or \"WAIT\"\n        s.cachedWave=wave\n        s.recap=s.order..\"    |    \"..nextAction\n    end\n    return s.recap\nend\ns.roster()",
							conditions = 
							{
								
								{
									"0ebfa27a-f325-0ba9-8bb7-45555c8c9e17",
									true,
								},
								
								{
									"255e0d42-1530-0926-b2d5-075f380beb00",
									true,
								},
							},
							name = "Initialize personal assignments",
							uuid = "024854ac-178d-5a06-a15b-5948aab01041",
							version = 2.2,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgType = 2,
							eventSpellID = 31491,
							name = "Program Loop",
							uuid = "0ebfa27a-f325-0ba9-8bb7-45555c8c9e17",
							version = 5,
						},
					},
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 2,
							eventEntityContentID = 7695,
							name = "Omega",
							uuid = "255e0d42-1530-0926-b2d5-075f380beb00",
							version = 5,
						},
					},
				},
				displayPath = "Kaptin TOP/P1",
				eventType = 2,
				mechanicTime = 15,
				name = "Program Loop - Start assignments",
				timeRange = true,
				timelineIndex = 3,
				timerEndOffset = 3,
				timerStartOffset = -5,
				uuid = "1d6f0b32-4b5e-9659-b00d-dd83df05121e",
				version = 2.1,
			},
		},
	},
	[15] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "Kaptin TOP",
				uuid = "f22750b1-18fc-b493-be31-2415b9fed767",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "Kaptin TOP",
				name = "P1",
				uuid = "46b20613-7979-d2d7-815f-073e0a72881e",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "self.used = true\ndata.kptDrawPanto = nil",
							name = "Clear missile state",
							uuid = "bfcaec12-133b-8442-990b-dd1fa34f7dd3",
							version = 2.2,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "Kaptin TOP/P1",
				eventType = 17,
				mechanicTime = 69.2,
				name = "Pantokrator - Clear missile on cancel",
				timeRange = true,
				timelineIndex = 15,
				timerEndOffset = 32,
				timerStartOffset = -69.2,
				uuid = "ecb3312f-3d26-b0c0-b6e4-388cad487edf",
				version = 2.1,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "self.used = true\nlocal e = eventArgs\nlocal s = data.kptDrawPanto\nif not s then s = {}; data.kptDrawPanto = s end\nif s.closed then return end\nif e.spellID == 31499 then\n    s.boss,s.cast = e.entityID,true\nelseif e.spellID == 31502 then\n    s.missileHits = s.missileHits or {}\n    s.missileHits[e.targetID] = true\nelseif not s.snapshot then\n    s.early = s.early or {}\n    if #s.early < 40 then\n        s.early[#s.early+1] = {e={\n            spellID=e.spellID, entityID=e.entityID, heading=e.heading,\n            castPosX=e.castPosX, castPosZ=e.castPosZ\n        }, t=TensorReactions_CurrentTimer}\n    end\nelseif e.spellID == 31500 then s.impact(e,TensorReactions_CurrentTimer)\nelse s.snapshot(e,TensorReactions_CurrentTimer) end",
							conditions = 
							{
								
								{
									"e3a9276e-c611-9494-aea2-78703f9d7519",
									true,
								},
								
								{
									"963e52da-0d19-67b7-9803-030e74572a4c",
									true,
								},
							},
							name = "Confirm cone, ground impact or own missile",
							uuid = "3a956261-ff42-deeb-bfc9-1b176f362201",
							version = 2.2,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							name = "Pantokrator, flame, impact or missile",
							spellIDList = 
							{
								31499,
								31501,
								32368,
								31500,
								31502,
							},
							uuid = "e3a9276e-c611-9494-aea2-78703f9d7519",
							version = 5,
						},
					},
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 2,
							eventEntityContentID = 7695,
							name = "Omega",
							uuid = "963e52da-0d19-67b7-9803-030e74572a4c",
							version = 5,
						},
					},
				},
				displayPath = "Kaptin TOP/P1",
				eventType = 2,
				loop = true,
				mechanicTime = 69.2,
				name = "Pantokrator - Fire and missile snapshots",
				timeRange = true,
				timelineIndex = 15,
				timerEndOffset = 33,
				timerStartOffset = -2,
				uuid = "5edd10ad-4d69-a738-90f7-1177494ecc18",
				version = 2.1,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "self.used = true\nlocal s = data.kptDrawPanto\nif not s then s = {}; data.kptDrawPanto = s end\nif s.closed then return end\nif not s.preview then\n    s.early = s.early or {}\n    if #s.early < 40 then\n        local e = eventArgs\n        s.early[#s.early+1] = {e={\n            aoeID=e.aoeID, contentID=e.contentID, heading=e.heading,\n            x=e.x, y=e.y, z=e.z, entityID=e.entityID,\n            duration=e.duration, startTime=e.startTime,\n            aoeLength=e.aoeLength, isAreaTarget=e.isAreaTarget\n        }, t=TensorReactions_CurrentTimer}\n    end\nelseif eventArgs.aoeID == 31500 then s.pool(eventArgs)\nelse s.preview(eventArgs) end",
							conditions = 
							{
								
								{
									"ee8c6818-9512-d42c-ac58-be76bcedc881",
									true,
								},
							},
							name = "Record cast geometry",
							uuid = "837ccf68-5fc1-76dd-a71a-443cc9b48759",
							version = 2.2,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "return eventArgs.contentID == 7695 and (eventArgs.aoeID == 31501 or eventArgs.aoeID == 32368 or eventArgs.aoeID == 31500)",
							dequeueIfLuaFalse = true,
							name = "Pantokrator previews",
							uuid = "ee8c6818-9512-d42c-ac58-be76bcedc881",
							version = 5,
						},
					},
				},
				displayPath = "Kaptin TOP/P1",
				eventType = 18,
				loop = true,
				mechanicTime = 69.2,
				name = "Pantokrator - Fire and puddle previews",
				timeRange = true,
				timelineIndex = 15,
				timerEndOffset = 32,
				uuid = "662f028a-22e7-7e44-96e3-8f8268d6d6f6",
				version = 2.1,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "self.used = true\nlocal s = data.kptDrawPanto\nif not s then s = {}; data.kptDrawPanto = s end\nif s.assign or s.closed then return end\ns.slots = {\"T1\",\"M1\",\"R1\",\"H1\",\"T2\",\"M2\",\"R2\",\"H2\"}\ns.lines, s.missiles = {3004,3005,3006,3451}, {3424,3495,3496,3497}\ns.times, s.ids, s.rankOf, s.counts = {12,18,24,30}, {}, {}, {}\ns.evidence = s.evidence or {}\ns.previews, s.batches, s.batchCounts, s.waiting, s.pendingHits = {}, {}, {}, {}, {}\ns.hit, s.stage, s.volley, s.generation = -1, 1, -1, 0\ns.route = {{4.2135,-2.8198},{8.5947,36.4806},{13.6568,7.8373}}\nlocal pi, step = math.pi, math.pi/6\nlocal function finite(v)\n    return type(v) == \"number\" and v == v and math.abs(v) < math.huge\nend\nlocal function wrap(v, period)\n    return (v+period/2)%period-period/2\nend\n\nfunction s.observe(id, n)\n    local old = s.evidence[id]\n    if old == n or old == 0 then return end\n    s.evidence[id] = old and 0 or n\n    s.dirty = true\nend\n\n-- If the personal slot is known but party names do not resolve, use\n-- the two starting light parties only before the number flex. No list order.\nlocal function startingGroups(R,me)\n    local t=TensorReactions_CurrentTimer\n    if t<68.05 or t>69.28 then return end\n    local mine=R.mySlot()\n    if not mine then return end\n    local roles={tanks=1,meleeDPS=2,physicalRangedDPS=3,magicalRangedDPS=3,healers=4}\n    local north,south,seen={},{},{}\n    for _,e in pairs(TensorCore.getEntityGroupList(\"Party\") or {}) do\n        local pos=e.alive and e.pos\n        if not pos or not finite(e.id) or e.id<=0 or seen[e.id] or\n            not finite(pos.z) or not finite(pos.x) or math.abs(pos.x-100)>10 then return end\n        local job=e.job and TensorCore.getJobGroup(e.job)\n        local k=roles[job]\n        if not k or south[k] then return end\n        seen[e.id]=true\n        local v={id=e.id,z=pos.z-100,job=job}\n        if not north[k] then north[k]=v\n        elseif v.z<north[k].z then south[k],north[k]=north[k],v\n        else south[k]=v end\n    end\n    local ids,rank={},{}\n    for k=1,4 do\n        local n,b=north[k],south[k]\n        if not n or not b or b.z-n.z<5 then return end\n        if n.z>-1.5 or b.z<1.5 then\n            -- LPDU R1 physical and R2 caster can be finishing their approach.\n            if k~=3 or n.job~=\"physicalRangedDPS\" or b.job~=\"magicalRangedDPS\"\n                or n.z>1 or b.z< -1 or (n.z> -5 and b.z<5) then return end\n        end\n        ids[k],ids[k+4]=n.id,b.id\n        rank[n.id],rank[b.id]=k,k+4\n    end\n    if not rank[me] or s.slots[rank[me]]~=mine then return end\n    for i,slot in ipairs(s.slots) do\n        local known=R.idOf(slot)\n        if known and known~=ids[i] then return end\n    end\n    return ids,rank\nend\n\nfunction s.roster(me)\n    if s.localRank and not s.fromSplit then return s.me==me end\n    local R=AnyoneCore and AnyoneCore.Roster\n    if not R then return end\n    if R.isReady() and R.current() then\n        local ids,rank={},{}\n        for i,slot in ipairs(s.slots) do\n            local id=R.idOf(slot)\n            if not finite(id) or id<=0 or rank[id] or R.slotOf(id)~=slot then return end\n            ids[i],rank[id]=id,i\n        end\n        if not rank[me] then return end\n        s.ids,s.rankOf,s.fromSplit=ids,rank,nil\n    elseif s.localRank then\n        return s.me==me\n    else\n        local ids,rank=startingGroups(R,me)\n        if not ids then return end\n        s.ids,s.rankOf,s.fromSplit=ids,rank,true\n    end\n    s.localRank,s.me,s.dirty=s.rankOf[me],me,true\n    return true\nend\n\nfunction s.readNumbers()\n    for i=1,8 do\n        local id = s.ids[i]\n        local actor = TensorCore.mGetEntity(id)\n        if actor and actor.id == id then\n            for n=1,4 do\n                if TensorCore.hasBuff(actor,s.missiles[n]) then\n                    s.missileSeen = true\n                    s.observe(id,n)\n                end\n                if TensorCore.hasBuff(actor,s.lines[n]) then s.observe(id,n) end\n            end\n        end\n    end\nend\n\n-- Try each feasible local number and partner. Two fixed holders per number\n-- make the unassigned seats interchangeable once capacity is checked.\nfunction s.assign()\n    local mine,rank = s.evidence[s.me],s.localRank\n    local counts = s.counts\n    for n=1,4 do counts[n] = 0 end\n    s.group, s.wave, s.turn = nil,nil,nil\n    for i=1,8 do\n        local n = s.evidence[s.ids[i]]\n        if n then\n            if n == 0 or counts[n] == 2 then return end\n            counts[n] = counts[n]+1\n        end\n    end\n    if counts[1]+counts[2]+counts[3]+counts[4] == 0 then return end\n    local group,wave\n    local home = rank <= 4 and 1 or 2\n    for n=1,4 do\n        if not mine or mine == n then\n            for j=1,8 do\n                local mate = s.evidence[s.ids[j]]\n                if j ~= rank and (not mate or mate == n) and\n                    counts[n]+(mine and 0 or 1)+(mate and 0 or 1) == 2 then\n                    local same = (j <= 4) == (rank <= 4)\n                    local g = same and rank < j and 3-home or home\n                    group = group == nil and g or (group == g and g or 0)\n                    wave = wave == nil and n or (wave == n and n or 0)\n                end\n            end\n        end\n    end\n    if group and group ~= 0 then s.group = group end\n    if wave and wave ~= 0 then\n        s.wave, s.turn, s.firstVolley = wave,3*wave,3*(wave-1)\n    end\nend\n\n-- Pairs share an unoriented axis. Keep the two helper IDs and reject\n-- contradictory geometry independent of callback order.\nfunction s.preview(e)\n    if e.contentID ~= 7695 or not finite(e.heading) or not finite(e.x) or\n        not finite(e.y) or not finite(e.z) or not finite(e.entityID) or\n        (e.x-100)^2+(e.z-100)^2 > 36 or not finite(e.duration) or\n        math.abs(e.duration-3.7) > 0.3 or not finite(e.startTime) then return end\n    if e.aoeID == 31501 then s.fireClock = s.fireClock or e.startTime end\n    if not s.fireClock then\n        if not s.waiting[e.entityID] then\n            s.waiting[e.entityID] = {\n                aoeID=e.aoeID, contentID=e.contentID, heading=e.heading,\n                x=e.x, y=e.y, z=e.z, entityID=e.entityID,\n                duration=e.duration, startTime=e.startTime\n            }\n        end\n        return\n    end\n    local phase = (e.startTime-s.fireClock)/2000\n    local n = math.floor(phase+0.5)\n    if n < 0 or n > 13 or math.abs(phase-n) > 0.35 or\n        (n == 0) ~= (e.aoeID == 31501) then return end\n    local bearing = pi-e.heading\n    local row = s.previews[n]\n    if not row then\n        s.previews[n] = {axis=bearing,x=e.x,y=e.y,z=e.z,ids={[e.entityID]=true}}\n    elseif not row.ids[e.entityID] then\n        if row.paired or math.abs(math.abs(wrap(bearing-row.axis,2*pi))-pi) > 0.055 or\n            (row.x-e.x)^2+(row.z-e.z)^2 > 0.25 then row.invalid = true; return end\n        row.ids[e.entityID],row.paired = true,true\n    end\n    if next(s.waiting) then\n        for id,other in pairs(s.waiting) do s.waiting[id] = nil; s.preview(other) end\n    end\nend\n\nfunction s.row(n)\n    local r,first = s.previews[n],s.previews[0]\n    if not r or not r.paired or r.invalid or not first or first.invalid then return end\n    if n > 0 and (not s.sign or\n        math.abs(wrap(r.axis-first.axis-s.sign*n*step,pi)) > 0.055 or\n        (r.x-first.x)^2+(r.z-first.z)^2 > 0.25) then return end\n    return r\nend\n\nfunction s.orientation()\n    local a,b = s.row(0),s.previews[1]\n    if not a then return end\n    local axis = wrap(a.axis,pi)\n    local covered = math.abs(axis) <= step+0.035\n    -- LPDU: only a direct A/C cleave sends both groups clockwise.\n    -- At an edge, sidestep into the nearest opening on the same side.\n    local direct = math.abs(axis) < step/2\n    local side = (direct or axis < 0) and 1 or -1\n    s.northCenter = axis+side*pi/2\n    s.startAngle = not covered and 0 or (direct and s.northCenter or axis+side*1.5*step)\n    if b and b.paired and not b.invalid then\n        local d = wrap(b.axis-a.axis,pi)\n        if math.abs(math.abs(d)-step) <= 0.055 and\n            (a.x-b.x)^2+(a.z-b.z)^2 <= 0.25 then s.sign = d > 0 and 1 or -1 end\n    end\n    return a,covered\nend\n\nfunction s.snapshot(e,t)\n    if not finite(e.heading) then return end\n    local n = math.floor((t-75.3)/2+0.5)\n    if n <= s.hit or n < 0 or n > 13 or math.abs(t-75.3-2*n) > 0.85 or\n        (n == 0) ~= (e.spellID == 31501) then return end\n    -- A later preview can complete an already received cast pair.\n    s.pendingHits[e.entityID] = {n=n,axis=pi-e.heading,expires=t+0.85}\nend\nfunction s.confirmHits(t)\n    for id,h in pairs(s.pendingHits) do\n        local row = s.row(h.n)\n        if row and row.ids[id] and math.abs(wrap(h.axis-row.axis,pi)) <= 0.07 then\n            s.hit = math.max(s.hit,h.n)\n            s.pendingHits[id] = nil\n        elseif t > h.expires then s.pendingHits[id] = nil end\n    end\nend\n-- Volleys share a ground lock. Each observed helper adds a stationary hazard.\n-- Index by the source clock so missing helpers and late queue pulses cannot shift a wave.\n-- Count only an intact, individually identified roster. Freeze the expected\n-- size on first helper so a later death never legitimizes a missed puddle.\ns.lockSize,s.lastHelper = {},{}\nlocal function living()\n    local count,mask=0,0\n    for i=1,8 do\n        local id=s.ids[i]\n        local actor=id and TensorCore.mGetEntity(id)\n        if not actor or actor.id~=id or type(actor.alive)~=\"boolean\" then return end\n        mask=mask*2\n        if actor.alive then mask,count=mask+1,count+1 end\n    end\n    return mask,count\nend\nfunction s.beforeLock(t)\n    local k=math.floor((t-78.25)/2)\n    if k<0 or k>9 or t>78.65+2*k or s.batches[k] then return end\n    s.sampleK,s.sampleMask=k,living()\nend\nfunction s.pool(e)\n    if not s.fireClock or not finite(e.startTime) or not finite(e.entityID)\n        or not finite(e.x) or not finite(e.z) or not finite(e.duration)\n        or math.abs(e.duration-2.7) > 0.15 or not finite(e.aoeLength)\n        or math.abs(e.aoeLength-5) > 0.1 or e.isAreaTarget ~= true then return end\n    local phase = (e.startTime-s.fireClock-7500)/2000\n    local k = math.floor(phase+0.5)\n    if k < 0 or k > 9 or math.abs(phase-k) > 0.22 then return end\n    local batch = s.batches[k]\n    if not batch then\n        batch = {}\n        s.batches[k] = batch\n        if s.sampleK==k and s.sampleMask and TensorReactions_CurrentTimer<=79.45+2*k then\n            local mask,count=living()\n            if mask==s.sampleMask and count>0 then s.lockSize[k]=count end\n        end\n    end\n    if batch[e.entityID] then return end\n    batch[e.entityID] = {x=e.x, z=e.z}\n    s.batchCounts[k] = (s.batchCounts[k] or 0)+1\n    s.lastHelper[k] = TensorReactions_CurrentTimer\n    s.volley = math.max(s.volley,k)\n    s.generation = s.generation+1\nend\n\n-- Release only the matching old ground hazard. A reused helper can have a new cast.\nfunction s.impact(e,t)\n    if not finite(e.castPosX) or not finite(e.castPosZ) then return end\n    for k = 0, s.volley do\n        local batch = s.batches[k]\n        local pool = batch and batch[e.entityID]\n        if pool and not pool.resolved and math.abs(t-81.85-2*k) <= 0.8 and\n            (pool.x-e.castPosX)^2+(pool.z-e.castPosZ)^2 <= 0.04 then\n            pool.resolved = true\n            s.generation = s.generation+1\n            return\n        end\n    end\nend\n\nlocal function clear(x, z)\n    if (x-100)^2+(z-100)^2 > 18.5^2 then return false end\n    for _, batch in pairs(s.batches) do\n        for _, pool in pairs(batch) do\n            if not pool.resolved and (pool.x-x)^2+(pool.z-z)^2 < 5.5^2 then return false end\n        end\n    end\n    return true\nend\n\n-- A snapshot may arrive a pulse before or after its partner. A missing\n-- current lock or an incomplete active batch cannot certify a personal spot.\nlocal function hazardsKnown(t)\n    for k=0,9 do\n        local earliest = 78.65+2*k\n        if (s.batchCounts[k] or t>=earliest) and t<=earliest+3.6 then\n            local count=s.batchCounts[k]\n            if count~=8 and (not count or count~=s.lockSize[k] or t-s.lastHelper[k]<0.12) then\n                return false\n            end\n        end\n    end\n    return true\nend\nfunction s.groupPoint(t,home)\n    local group = home or s.group\n    if not group or s.personal then return end\n    if s.turn and t >= 75.42+2*(s.turn-3) and s.firstVolley == 0 then return end\n    if s.firstVolley and s.firstVolley > 0 and t >= 79.0+2*(s.firstVolley-1) then return end\n    if not s.wave and t >= 75.15 then return end\n    local first = s.row(0)\n    if first and not s.startAngle then s.orientation() end\n    local a = (group-1)*pi\n    local x,y,z = 100,0,100\n    local radius = 10\n    if first then\n        x,y,z = first.x,first.y,first.z\n        local second = s.row(1)\n        a = a+s.startAngle\n        if s.hit >= 0 and second and math.abs(wrap(a-second.axis,pi)) <= step+0.035 then\n            a = (group-1)*pi+s.northCenter\n        end\n        if not second and t >= 75.15 then return end\n        if s.hit >= 1 then\n            -- After the initial dodge the stack rotates. Keep a directional\n            -- group cue at the center until the personal route opens.\n            if t >= 75.35+2*(s.hit+1) or not s.row(s.hit+1) then return end\n            a = (s.group-1)*pi+s.northCenter+s.sign*(s.hit+1)*step\n            radius = 7\n        elseif t >= 77.25 then return end\n    elseif s.hit >= 0 or s.previews[0] or t >= 72.25 then return end\n    local cached = s.groupTip\n    if not cached or cached.angle ~= a or cached.radius ~= radius or\n        cached.cx ~= x or cached.cz ~= z or cached.y ~= y then\n        local dx,dz = math.sin(a),-math.cos(a)\n        local tip = {x=x+radius*dx,y=y,z=z+radius*dz,angle=a,radius=radius,cx=x,cz=z}\n        tip.base = {x=tip.x-7*dx,y=y,z=tip.z-7*dz}\n        tip.heading = TensorCore.getHeadingToTarget(tip.base,tip)\n        s.groupTip = tip\n    end\n    return s.groupTip\nend\n\n-- Alternatives are local to the same missile-front lane and drop. Never advance\n-- a stage based on these checks. Bounds below are movement estimates, not events.\nlocal dropRadii = {\n    {4.2135,4.8,5.5,6.2,6.8,7.3,3.5},\n    {8.5947,9.3,10,10.8,11.5,12,12.4,7.6}\n}\nlocal dropAngles = {0,-6,6,-12,12,-18,18,-24,24,-30,30}\nlocal function segmentDist2(x,z,ax,az,bx,bz)\n    local dx,dz = bx-ax,bz-az\n    local len = dx*dx+dz*dz\n    local f = len>0 and math.max(0,math.min(1,((x-ax)*dx+(z-az)*dz)/len)) or 0\n    return (ax+f*dx-x)^2+(az+f*dz-z)^2\nend\n-- Estimate the portion of a straight run exposed at each imminent impact.\n-- Both the normal point and alternate points use the same test.\nlocal function travel(t,length,when)\n    return length>0 and math.min(1,math.max(0,(when-t-0.15)*6/length)) or 1\nend\nlocal function routeClear(t,deadline,pos,dx,dz,length)\n    for k,batch in pairs(s.batches) do\n        local when=81.85+2*k\n        if when-0.35<deadline and when+0.35>=t then\n            local a,b=travel(t,length,when-0.35),travel(t,length,when+0.35)\n            local ax,az,bx,bz=pos.x+a*dx,pos.z+a*dz,pos.x+b*dx,pos.z+b*dz\n            for _,pool in pairs(batch) do\n                if not pool.resolved and segmentDist2(pool.x,pool.z,ax,az,bx,bz)<5.5^2 then\n                    return false\n                end\n            end\n        end\n    end\n    return true\nend\nlocal function dropDeadline(stage)\n    local volley=s.firstVolley+stage-1\n    if volley<=9 then return 78.65+2*volley end\n    if stage==2 then return 69.2+s.times[s.wave]-0.15 end\n    return 75.42+2*(s.turn+1)\nend\nlocal function selectDrop(t,stage,n,first)\n    local cache = s.dropChoice\n    if not cache or cache.stage~=stage or cache.wave~=s.wave or cache.group~=s.group then\n        cache={stage=stage,wave=s.wave,group=s.group}\n        s.dropChoice=cache\n    end\n    local deadline = dropDeadline(stage)\n    -- Do not start a new move when its lock is due. A player already at the\n    -- selected clear point can hold it until the actual lock changes the stage.\n    local expired=t>=deadline\n    if expired and not cache.tip then return end\n    if cache.hit==s.hit and cache.gen==s.generation and t<(cache.next or 0) then return cache.tip end\n    cache.hit,cache.gen,cache.next=s.hit,s.generation,t+0.12\n    local last=cache.tip\n    cache.tip=nil\n    local player=TensorCore.mGetEntity(s.me)\n    local pos=player and player.alive and player.pos\n    if not pos or not finite(pos.x) or not finite(pos.z) then return end\n\n    -- Only current positions of the verified roster are available before the\n    -- missile/beam snapshot. Recheck their separation while the cue is visible.\n    local people,beams={},{}\n    if stage==2 then\n        local beamNumber=(s.wave+1)%4+1\n        for i=1,8 do\n            local id=s.ids[i]\n            local actor=id and TensorCore.mGetEntity(id)\n            if not actor or actor.id~=id or type(actor.alive)~=\"boolean\" then return end\n            if actor.alive then\n                if not actor.pos or not finite(actor.pos.x) or not finite(actor.pos.z) then return end\n                if id~=s.me then people[#people+1]=actor.pos end\n                if s.evidence[id]==beamNumber then\n                    local dx,dz=actor.pos.x-first.x,actor.pos.z-first.z\n                    local r=math.sqrt(dx*dx+dz*dz)\n                    if r<0.5 then return end\n                    beams[#beams+1]={dx=dx/r,dz=dz/r}\n                end\n            end\n        end\n        if #beams~=2 then return end\n    end\n    local cones={}\n    for j=s.hit+1,math.min(13,s.hit+2) do\n        local when=75.3+2*j\n        if j==s.hit+1 or when-0.25<deadline then\n            local row=s.row(j)\n            if not row then return end\n            cones[#cones+1]={dx=math.sin(row.axis),dz=-math.cos(row.axis),\n                x=row.x,z=row.z,when=when}\n        end\n    end\n    local function coneSide(x,z,c)\n        local rx,rz=x-c.x,z-c.z\n        local across=rz*c.dx-rx*c.dz\n        if math.abs(across)*0.8660254-math.abs(rx*c.dx+rz*c.dz)*0.5<0.5 then return 0 end\n        return across>0 and 1 or -1\n    end\n    local function safe(x,z)\n        if not clear(x,z) then return false end\n        local dx,dz=x-pos.x,z-pos.z\n        local length=math.sqrt(dx*dx+dz*dz)\n        if length>math.max(0.5,(deadline-t-0.10)*6) then return false end\n        for _,c in ipairs(cones) do\n            local side=coneSide(x,z,c)\n            if side==0 then return false end\n            if c.when-0.25<deadline then\n                local a,b=travel(t,length,c.when-0.25),travel(t,length,c.when+0.25)\n                if coneSide(pos.x+a*dx,pos.z+a*dz,c)~=side or\n                    coneSide(pos.x+b*dx,pos.z+b*dz,c)~=side then return false end\n            end\n        end\n        if not routeClear(t,deadline,pos,dx,dz,length) then return false end\n        for _,p in ipairs(people) do\n            if (p.x-x)^2+(p.z-z)^2<5.5^2 then return false end\n        end\n        local rx,rz=x-first.x,z-first.z\n        for _,b in ipairs(beams) do\n            if rx*b.dx+rz*b.dz>0 and math.abs(rx*b.dz-rz*b.dx)<3.5 then return false end\n        end\n        return true\n    end\n    if last and safe(last.x,last.z) then cache.tip=last; return last end\n    if expired then return end\n    local spec=s.route[stage]\n    local angle=s.northCenter+(s.group-1)*pi+s.sign*(n*step+math.rad(spec[2]))\n    local tx,tz=first.x+spec[1]*math.sin(angle),first.z-spec[1]*math.cos(angle)\n    local x,z,chosenAngle=tx,tz,angle\n    if not safe(x,z) then\n        local best\n        for _,degrees in ipairs(dropAngles) do\n            local a=angle+s.sign*math.rad(degrees)\n            local ax,az=math.sin(a),-math.cos(a)\n            for _,r in ipairs(dropRadii[stage]) do\n                local cx,cz=first.x+r*ax,first.z+r*az\n                local delta=(cx-tx)^2+(cz-tz)^2\n                if (not best or delta<best) and safe(cx,cz) then best,x,z,chosenAngle=delta,cx,cz,a end\n            end\n        end\n        if not best then return end\n    end\n    local dx,dz=-math.sin(chosenAngle),math.cos(chosenAngle)\n    if stage==2 then\n        local a=s.northCenter+(s.group-1)*pi+s.sign*(n*step+math.rad(s.route[1][2]))\n        local bx=s.lastDropX or first.x+s.route[1][1]*math.sin(a)\n        local bz=s.lastDropZ or first.z-s.route[1][1]*math.cos(a)\n        local len=math.sqrt((x-bx)^2+(z-bz)^2)\n        if len>0.1 then dx,dz=(x-bx)/len,(z-bz)/len end\n    else\n        s.lastDropX,s.lastDropZ=x,z\n    end\n    local tip={x=x,y=first.y,z=z,base={x=x-7*dx,y=first.y,z=z-7*dz}}\n    tip.heading=TensorCore.getHeadingToTarget(tip.base,tip)\n    cache.tip=tip\n    return tip\nend\n\n-- A short amber bearing at arena center is direction only. Never reuse\n-- the previous red destination once its puddle starts or a cone snaps.\nfunction s.bearing(t)\n    if not s.inRoute or s.checkDrops then return end\n    local n,first=s.turn,s.row(0)\n    local stage=s.stage\n    if stage==3 and not s.detonated then stage=2 end\n    -- A transition preview can bridge the lock and server hit. Don't point\n    -- into an unresolved lane indefinitely if an event is lost.\n    local nextLock=s.firstVolley+stage-1\n    local nearLock=nextLock<=9 and t>=78.65+2*nextLock and t<79.42+2*nextLock\n    local nearHit=t>=74.65+2*(s.hit+1) and t<75.72+2*(s.hit+1)\n    local missilePending=stage==2 and not s.detonated and t>=74.65+2*n and t<75.72+2*n\n    if not nearLock and not nearHit and not missilePending then return end\n    local angle=s.northCenter+(s.group-1)*pi+s.sign*(n*step+math.rad(s.route[stage][2]))\n    local b=s.guide\n    if not b or b.angle~=angle then\n        local dx,dz=math.sin(angle),-math.cos(angle)\n        b={x=first.x+2.6*dx,y=first.y,z=first.z+2.6*dz,angle=angle}\n        b.base={x=first.x,y=first.y,z=first.z}\n        b.heading=TensorCore.getHeadingToTarget(b.base,b)\n        s.guide=b\n    end\n    return b\nend\nfunction s.point(t,pos)\n    s.inRoute,s.checkDrops=nil,nil\n    local n,first = s.turn,s.row(0)\n    if not n or not s.group or not s.row(1) or not first then return end\n    local stage = math.max(1,s.volley-s.firstVolley+2)\n    -- There are ten ground volleys. For number four the terminal transition\n    -- is the actual personal missile and matching flame snapshot.\n    if s.wave == 4 and stage == 2 and s.detonated and s.hit >= n then stage = 3 end\n    if stage > 3 or s.hit >= n+1 then s.personal = true; return end\n    if stage ~= s.stage then\n        s.stage,s.tip,s.checked = stage,nil,nil\n    end\n    if s.hit < n-3 then return end\n    if s.volley < s.firstVolley-1 then\n        if t>=79.42+2*(s.firstVolley-1) and t<75.42+2*(n+1) then\n            s.personal,s.inRoute,s.checkDrops=true,true,true\n        end\n        return\n    end\n    s.personal = true\n    local endRow = stage == 1 and n-1 or (stage == 2 and n or n+1)\n    if t >= 75.42+2*endRow then\n        if t<75.42+2*(n+1) then s.inRoute,s.checkDrops=true,true end\n        return\n    end\n    s.inRoute=true\n    local required = stage == 1 and n-3 or (stage == 2 and n-1 or n)\n    if s.hit < required or (stage == 1 and s.hit >= n-1) or\n        (stage == 2 and s.hit >= n and s.detonated) or\n        (stage == 3 and not s.detonated) then return end\n    -- A clock can retire old guidance, never advance it. Require the actual\n    -- next cone and both source helpers before exposing a precise route point.\n    if t >= 75.35+2*(s.hit+1) or not s.row(required) or not s.row(required+1) then return end\n    if not hazardsKnown(t) then return end\n    s.checkDrops=true\n    if not pos or not finite(pos.x) or not finite(pos.z) then return end\n    -- Once chosen, keep a safe alternate for this drop. Otherwise prefer the\n    -- existing verified route, even when evidence needed only for alternate\n    -- selection (such as a different party member's position) is unavailable.\n    local choice = s.dropChoice\n    if stage<=2 and choice and choice.stage==stage and choice.wave==s.wave and\n        choice.group==s.group and choice.tip then\n        local retained = selectDrop(t,stage,n,first)\n        if retained then return retained end\n    end\n    if not s.tip then\n        local spec = s.route[s.stage]\n        local angle = s.northCenter+(s.group-1)*pi+s.sign*(n*step+math.rad(spec[2]))\n        local dx, dz = math.sin(angle), -math.cos(angle)\n        local x, z = first.x+spec[1]*dx, first.z+spec[1]*dz\n        local tip = {x=x, y=first.y, z=z}\n        if s.stage > 1 then\n            local prev = s.route[s.stage-1]\n            local priorAngle = s.northCenter+(s.group-1)*pi+s.sign*(n*step+math.rad(prev[2]))\n            dx = x-(first.x+prev[1]*math.sin(priorAngle))\n            dz = z-(first.z-prev[1]*math.cos(priorAngle))\n            local length = math.sqrt(dx*dx+dz*dz)\n            dx, dz = dx/length, dz/length\n        else\n            dx, dz = -dx, -dz\n        end\n        tip.base = {x=x-7*dx,y=tip.y,z=z-7*dz}\n        tip.heading = TensorCore.getHeadingToTarget(tip.base,tip)\n        s.tip = tip\n    end\n    -- A blocked point stays fixed. It may open once an older puddle resolves.\n    if s.checked ~= s.generation then\n        s.checked = s.generation\n        s.safe = clear(s.tip.x,s.tip.z)\n    end\n    if s.safe then\n        -- Check every observed unsnapped cone that could resolve before the\n        -- next movement. Later previews can overlap the current cast.\n        local angle = s.northCenter+(s.group-1)*pi+s.sign*(n*step+math.rad(s.route[stage][2]))\n        local nextRow = s.hit+1\n        local row = s.row(nextRow)\n        local dx,dz=s.tip.x-pos.x,s.tip.z-pos.z\n        if row and math.abs(wrap(angle-row.axis,pi)) > step+0.015 and\n            routeClear(t,dropDeadline(stage),pos,dx,dz,math.sqrt(dx*dx+dz*dz)) then\n            if stage==1 then s.lastDropX,s.lastDropZ=s.tip.x,s.tip.z end\n            return s.tip\n        end\n    end\n    if stage<=2 then return selectDrop(t,stage,n,first) end\nend\nif s.early then\n    for _,q in ipairs(s.early) do\n        if q.e.aoeID == 31500 then s.pool(q.e)\n        elseif q.e.aoeID then s.preview(q.e)\n        elseif q.e.spellID == 31500 then s.impact(q.e,q.t)\n        else s.snapshot(q.e,q.t) end\n    end\n    s.early = nil\nend",
							name = "Start personal missile state",
							uuid = "83cc3d9a-7bb1-1f23-a629-ffb1e9cc5278",
							version = 2.2,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "Kaptin TOP/P1",
				loop = true,
				mechanicTime = 69.2,
				name = "Pantokrator - Missile assignments",
				throttleTime = 250,
				timeRange = true,
				timelineIndex = 15,
				timerEndOffset = 33,
				timerStartOffset = -5.2,
				uuid = "b309d878-1963-6625-8354-5b8809c8181b",
				version = 2.1,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
				},
				conditions = 
				{
				},
				displayPath = "Kaptin TOP/P1",
				eventType = 8,
				execute = "self.used = true\nlocal e = eventArgs\nif e.kind ~= \"Gain\" and e.kind ~= \"Start\" and e.kind ~= \"Update\" then return end\nlocal id,b = e.entityID,e.buffID\nlocal n,missile\nif b >= 3004 and b <= 3006 then n = b-3003\nelseif b == 3451 then n = 4\nelseif b == 3424 then n,missile = 1,true\nelseif b >= 3495 and b <= 3497 then n,missile = b-3493,true\nelse return end\nlocal s = data.kptDrawPanto\nif not s then s = {}; data.kptDrawPanto = s end\nif s.closed or (s.localRank and not s.rankOf[id]) then return end\nif not s.evidence then s.evidence = {} end\nlocal old = s.evidence[id]\nif old ~= n and old ~= 0 then s.evidence[id] = old and 0 or n; s.dirty = true end\nif missile then\n    s.proofs = s.proofs or {}\n    s.proofs[id] = true\nend",
				executeType = 2,
				loop = true,
				mechanicTime = 69.2,
				name = "Pantokrator - Record numbered assignments",
				timeRange = true,
				timelineIndex = 15,
				timerEndOffset = 8,
				timerStartOffset = -1,
				uuid = "48046863-c758-1aae-8446-8ea97e6b1166",
				version = 2.1,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
				},
				conditions = 
				{
				},
				displayPath = "Kaptin TOP/P1",
				eventType = 12,
				execute = "self.used = true\nlocal s = data.kptDrawPanto\nif not s or not s.assign or s.closed then return end\nlocal t = TensorReactions_CurrentTimer\nif t > 101.55 then data.kptDrawPanto = {closed=true}; return end\nlocal p = TensorCore.mGetPlayer()\nif not p or not p.alive or not p.incombat or p.localmapid ~= 1122 or (s.me and p.id ~= s.me) then return end\n-- Show the roster side during the cast. Never use it as a guessed flex.\nlocal now = Now()\nif not s.nextRoster or now >= s.nextRoster then\n    s.nextRoster = now+100\n    if s.roster(p.id) and t >= 68.2 then\n        if t>=78.25 and t<=96.65 then s.beforeLock(t) end\n        if not s.wave or not s.group or not s.cast and not s.missileSeen then s.readNumbers() end\n        if s.proofs and not s.missileSeen then\n            for id in pairs(s.proofs) do if s.rankOf[id] then s.missileSeen = true; break end end\n        end\n    end\n    if Argus and t >= 70.5 then\n        for _,e in pairs(Argus.getCurrentDirectionalAOEs()) do\n            if e.contentID == 7695 and (e.aoeID == 31501 or e.aoeID == 32368) then s.preview(e) end\n        end\n        for _,e in pairs(Argus.getCurrentGroundAOEs()) do\n            if e.contentID == 7695 and e.aoeID == 31500 then s.pool(e) end\n        end\n    end\nend\ns.orientation()\ns.confirmHits(t)\nif not s.localRank or not Argus then return end\nlocal tip\nif t < 69.2 and not s.cast and not s.missileSeen and not next(s.evidence) then\n    tip = s.groupPoint(t,s.localRank <= 4 and 1 or 2)\nelse\n    if s.dirty then\n        local oldGroup,oldWave = s.group,s.wave\n        s.assign()\n        s.dirty = false\n        if s.group and s.wave and (not oldGroup or not oldWave) and t < 74.4 then\n            local swap = (s.localRank <= 4) ~= (s.group == 1)\n            local label = s.group == 1 and \"G1 North\" or \"G2 South\"\n            if s.previews[0] then label = s.group == 1 and \"G1\" or \"G2\" end\n            TensorCore.addAlertText(math.min(2200,math.floor((75.3-t)*1000)),\n                (swap and \"SWAP - \" or \"STAY - \")..label,0.56,swap and 2 or 1,false)\n        end\n    end\n    if not s.group or not next(s.evidence) then return end\n    -- A confirmed split doesn't depend on a targetable boss or missile timer.\n    if s.hit >= 0 and (s.cast or s.missileSeen) then\n        s.detonated = s.missileHits and s.missileHits[s.me]\n        tip = s.point(t,p.pos)\n        if not tip and s.inRoute then\n            local bearing=s.bearing(t)\n            if bearing then\n                s.amber=s.amber or TensorCore.getCachedDrawer(0xFF00BFFF,0xFF00BFFF,0xFF00BFFF,0xFF202020,2)\n                if s.amber then\n                    s.amber:addArrow(bearing.base.x,bearing.y,bearing.base.z,bearing.heading,1.3,0.64,1.3,1.6,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\n                end\n            elseif not s.nextWarning or now>=s.nextWarning then\n                s.nextWarning=now+650\n                TensorCore.addAlertText(550,\"CHECK PUDDLES\",0.58,2,false)\n            end\n            return\n        end\n        if tip and not s.detonated then\n            local b = TensorCore.getBuff(p,s.missiles[s.wave])\n            if not b or type(b.duration) ~= \"number\" or b.duration <= 0 or\n                math.abs(t-69.2+b.duration-s.times[s.wave]) > 1.15 then tip = nil end\n        end\n    end\n    tip = tip or s.groupPoint(t)\nend\nif not tip then return end\ns.drawer = s.drawer or TensorCore.getCachedDrawer(0xFF0000FF,0xFF0000FF,0xFF0000FF,0xFFFFFFFF,2)\nif s.drawer then\n    s.drawer:addArrow(tip.base.x,tip.y,tip.base.z,tip.heading,4,1,3,3,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nend",
				executeType = 2,
				loop = true,
				mechanicTime = 69.2,
				name = "Pantokrator - Swap, stay and missile arrow",
				timeRange = true,
				timelineIndex = 15,
				timerEndOffset = 33,
				timerStartOffset = -5.2,
				uuid = "704accf8-d218-28a8-b2e4-17e425a10817",
				version = 2.1,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "self.used=true\nlocal id=eventArgs.entityID\nif not id or id<=0 or id==3758096384 then return end\nlocal t=TensorReactions_CurrentTimer\nlocal w=data.kptKyrios or {targets={},draw={}}\ndata.kptKyrios=w\nif w.finished or w.targets[id] then return end\nw.targets[id]=(w.first or t>109) and 2 or 1\nlocal me=TensorCore.mGetPlayer()\nif me and id==me.id and me.alive and me.localmapid==1122 then\n    TensorCore.addAlertText(1800,\"YOUR LASER   SPREAD\",0.6,2,false)\nend",
							conditions = 
							{
								
								{
									"b2c50e9a-cda9-eba1-a2e8-b9102248cb00",
									true,
								},
							},
							name = "Wave Cannon Kyrios - Record marked players",
							uuid = "39bd64b3-8315-7b1d-961a-45ae3cd6e23c",
							version = 2.2,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgType = 2,
							eventMarkerID = 23,
							name = "Wave Cannon Kyrios - Record marked players",
							uuid = "b2c50e9a-cda9-eba1-a2e8-b9102248cb00",
							version = 5,
						},
					},
				},
				displayPath = "Kaptin TOP/P1",
				eventType = 4,
				loop = true,
				mechanicTime = 69.2,
				name = "Wave Cannon Kyrios - Record marked players",
				timeRange = true,
				timelineIndex = 15,
				timerEndOffset = 47.75,
				timerStartOffset = 30.3,
				uuid = "4974134b-d1a6-f0df-a406-ce0fb9663709",
				version = 2.1,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "self.used=true\nlocal w=data.kptKyrios\nif not w or w.finished or not Argus then return end\nlocal t=TensorReactions_CurrentTimer\nlocal me=TensorCore.mGetPlayer()\nif not me or not me.alive or not me.incombat or me.localmapid~=1122 then return end\nlocal function erase(id)\n    if w.draw[id] then Argus.deleteTimedShape(w.draw[id]); w.draw[id]=nil end\nend\nfor id,group in pairs(w.targets) do\n    local ent=TensorCore.mGetEntity(id)\n    local p=ent and ent.alive and ent.pos\n    if not p or (p.x-100)^2+(p.z-100)^2<0.25 or t>(group==1 and 108.45 or 117.25) then\n        erase(id)\n    else\n        local shade=id==me.id and 0x2545C5FF or 0x200000FF\n        local edge=id==me.id and 0xFF45C5FF or 0xAA2020FF\n        local d=TensorCore.getCachedDrawer(shade,shade,shade,edge,1)\n        if d then\n            local h=TensorCore.getHeadingToTarget2(100,0,100,p.x,0,p.z)\n            if not w.draw[id] or not d:updateTimedRect(w.draw[id],340,100,0,100,50,6,h,0,false,true) then\n                erase(id)\n                w.draw[id]=d:addTimedRect(340,100,0,100,50,6,h,0,false,true)\n            end\n        end\n    end\nend",
							name = "Wave Cannon Kyrios - Personal and party lines",
							uuid = "52d017c5-bb67-175b-b4cd-090511a80a09",
							version = 2.2,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "Kaptin TOP/P1",
				loop = true,
				mechanicTime = 69.2,
				name = "Wave Cannon Kyrios - Personal and party lines",
				throttleTime = 100,
				timeRange = true,
				timelineIndex = 15,
				timerEndOffset = 49.3,
				timerStartOffset = 30.3,
				uuid = "5e5675b8-0caa-13b4-9360-d1ba358ecd27",
				version = 2.1,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "self.used=true\nlocal w=data.kptKyrios\nif not w then return end\nlocal n=TensorReactions_CurrentTimer<112 and 1 or 2\nif n==1 then w.first=true else w.finished=true end\nfor id,group in pairs(w.targets) do\n    if group<=n then\n        if w.draw[id] then Argus.deleteTimedShape(w.draw[id]) end\n        w.draw[id],w.targets[id]=nil,nil\n    end\nend",
							conditions = 
							{
								
								{
									"5cd06eb8-e0e4-6ff2-8b21-f34a78816d2f",
									true,
								},
							},
							name = "Wave Cannon Kyrios - Clear resolved lines",
							uuid = "f1855a4c-0aee-3d9a-b2ef-c0f873c88a1e",
							version = 2.2,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							name = "Wave Cannon Kyrios - Clear resolved lines",
							spellIDList = 
							{
								31505,
							},
							uuid = "5cd06eb8-e0e4-6ff2-8b21-f34a78816d2f",
							version = 5,
						},
					},
				},
				displayPath = "Kaptin TOP/P1",
				eventType = 2,
				loop = true,
				mechanicTime = 69.2,
				name = "Wave Cannon Kyrios - Clear resolved lines",
				timeRange = true,
				timelineIndex = 15,
				timerEndOffset = 48.8,
				timerStartOffset = 36.8,
				uuid = "bb32fd7b-ecf3-6cc0-bf0e-2857ac228f83",
				version = 2.1,
			},
		},
	},
	[35] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "Kaptin TOP",
				uuid = "502360e6-e4d8-8980-9066-fa8f79f50607",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "Kaptin TOP",
				name = "P2",
				uuid = "9c05aad5-8489-111e-bb3e-003d344a4245",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "self.used = true\nlocal s=data.kptDrawPS\nlocal handle=(s and s.arrow)\nif handle then Argus.deleteTimedShape(handle) end\nif s and s.preview and s.preview~=handle then Argus.deleteTimedShape(s.preview) end\nif s and s.launchTip then Argus.deleteTimedShape(s.launchTip) end\ndata.kptDrawPS=nil\ndata.kptDrawPending=nil",
							name = "Clear on cancel",
							uuid = "8355dfb4-a561-ec59-ae31-723157c05fbb",
							version = 2.2,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "Kaptin TOP/P2",
				eventType = 17,
				mechanicTime = 230.9,
				name = "Party Synergy - Clear on cancel",
				timeRange = true,
				timelineIndex = 35,
				timerEndOffset = 31,
				timerStartOffset = -231,
				uuid = "021694c2-4083-1559-805f-b8e4c5060fc1",
				version = 2.1,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "self.used = true\nlocal s=data.kptDrawPS\nlocal handle=(s and s.arrow)\nif handle then Argus.deleteTimedShape(handle) end\nif s and s.preview and s.preview~=handle then Argus.deleteTimedShape(s.preview) end\nif s and s.launchTip then Argus.deleteTimedShape(s.launchTip) end\ndata.kptDrawPS=nil\ndata.kptDrawPending=nil",
							name = "Clear on death",
							uuid = "92028e28-e78f-072d-bb1f-881700c7070d",
							version = 2.2,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "Kaptin TOP/P2",
				eventType = 10,
				loop = true,
				mechanicTime = 230.9,
				name = "Party Synergy - Clear on death",
				timeRange = true,
				timelineIndex = 35,
				timerEndOffset = 31,
				timerStartOffset = -231,
				uuid = "aeb2a18d-6635-e4a0-84bb-5ce76a7ba7a0",
				version = 2.1,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "self.used = true\nlocal s=eventArgs.oldData.kptDrawPS\nlocal handle=(s and s.arrow)\nif handle then Argus.deleteTimedShape(handle) end\nif s and s.preview and s.preview~=handle then Argus.deleteTimedShape(s.preview) end\nif s and s.launchTip then Argus.deleteTimedShape(s.launchTip) end\ndata.kptDrawPS=nil\ndata.kptDrawPending=nil",
							name = "Clear on wipe",
							uuid = "2251bf44-3bf7-e5c0-888b-c72a6672609f",
							version = 2.2,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "Kaptin TOP/P2",
				eventType = 9,
				mechanicTime = 230.9,
				name = "Party Synergy - Clear on wipe",
				timeRange = true,
				timelineIndex = 35,
				timerEndOffset = 31,
				timerStartOffset = -231,
				uuid = "868ad2c5-e45e-3a14-84ad-a1b2ba5d7417",
				version = 2.1,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "self.used = true\nlocal p = TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid ~= 1122 then return end\nlocal old = data.kptDrawPS\nif old and old.me == p.id and old.started and TimeSince(old.started) < 4000 then return end\n-- Drop previous shapes if this mechanic is initialized again.\nlocal previousHandle=(old and old.arrow)\nif previousHandle then Argus.deleteTimedShape(previousHandle) end\nif old and old.preview then Argus.deleteTimedShape(old.preview) end\nif old and old.launchTip then Argus.deleteTimedShape(old.launchTip) end\nlocal s = {me=p.id, started=Now(), marks={}, partners={}, stacks={}, hits={}, slots={\"T1\",\"H1\",\"M1\",\"R1\",\"T2\",\"H2\",\"M2\",\"R2\"}}\ndata.kptDrawPS = s\nlocal rows = {[419]=1,[418]=2,[416]=3,[417]=4}\nlocal function endPreview()\n    if s.preview then Argus.deleteTimedShape(s.preview) end\n    s.preview,s.previewAt=nil,nil\nend\nlocal function clear()\n    if s.launchTip then Argus.deleteTimedShape(s.launchTip); s.launchTip=nil end\n    if s.arrow then Argus.deleteTimedShape(s.arrow) end\n    s.arrow, s.stage = nil, nil\n    s.rangeSample,s.rangeMode,s.rangeMate,s.pendingMode=nil,nil,nil,nil\n    s.lastCue,s.shownX,s.shownZ,s.checkedAt=nil,nil,nil,nil\nend\nlocal function show(stage,x,z,expiry)\n    local same = s.stage==stage and s.arrow and s.shownX==x and s.shownZ==z\n    if same and ((stage~=\"spread\" and stage~=\"launch\") or (s.checkedAt and TimeSince(s.checkedAt)<420)) then return end\n    local ms=math.floor((expiry-TensorReactions_CurrentTimer)*1000)\n    if ms<=0 then return end\n    local drawer=TensorCore.getCachedDrawer(0xFF0000FF,0xFF0000FF,0xFF0000FF,0xFFFFFFFF,2)\n    if not drawer then return end\n    local dx,dz=x-100,z-100\n    local radius=math.sqrt(dx*dx+dz*dz)\n    if radius<0.1 then return end\n    -- Long red LJ shaft stays visible toward centre. Its tip is the fixed personal slot.\n    -- The knockback shaft starts at center, entirely on the assigned side.\n    local length=stage==\"launch\" and 5 or (stage==\"spread\" and math.max(7,radius-4) or 7)\n    local bx,bz=x-length*dx/radius,z-length*dz/radius\n    local h=TensorCore.getHeadingToTarget2(bx,0,bz,x,0,z)\n    local flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\n    if s.stage and s.stage~=stage then clear() end\n    if s.arrow and drawer:updateTimedArrow(s.arrow,ms,bx,0,bz,h,length-3,1,3,3,0,false,flags) then\n        s.shownX,s.shownZ,s.checkedAt=x,z,Now()\n        return\n    end\n    if s.arrow then clear() end\n    local handle=drawer:addTimedArrow(ms,bx,0,bz,h,length-3,1,3,3,0,false,flags)\n    if type(handle)==\"string\" and handle~=\"\" then\n        s.arrow,s.stage=handle,stage\n        s.shownX,s.shownZ,s.checkedAt=x,z,Now()\n        d(string.format(\"[TOP PS] %s %.3f tip %.2f / %.2f handle %s\",stage,TensorReactions_CurrentTimer,x,z,handle))\n    end\nend\nlocal function eye()\n    if s.eye then\n        local a=(s.eye-1)*math.pi/4\n        return math.sin(a),-math.cos(a)\n    end\n    local nx,nz\n    for _,e in pairs(TensorCore.entityList(\"contentid=7640\") or {}) do\n        local pos=e.pos\n        if pos then\n            local x,z=pos.x-100,pos.z-100\n            local r=math.sqrt(x*x+z*z)\n            if r>43 and r<47 then\n                if nx and nx*x/r+nz*z/r<0.999 then return end\n                nx,nz=x/r,z/r\n            end\n        end\n    end\n    return nx,nz\nend\nlocal function roster()\n    if s.fullRoster then return end\n    local r=AnyoneCore and AnyoneCore.Roster\n    local ids,rank={},{}\n    local full=true\n    for i,slot in ipairs(s.slots) do\n        local id=r and r.idOf(slot)\n        if type(id)==\"number\" and id>0 then\n            ids[i]=id\n            if rank[id]~=nil then rank[id],full=false,false else rank[id]=i end\n        else\n            full=false\n        end\n    end\n    -- For the icon spread the tank's own assigned slot wins, even with partial party data.\n    local slot=r and r.mySlot()\n    local k=slot==\"T1\" and 1 or slot==\"T2\" and 5 or nil\n    if k then\n        if rank[s.me]~=k then full=false end\n        if not ids[k] then ids[k]=s.me end\n        rank[s.me]=k\n    end\n    s.ids,s.rank,s.fullRoster=ids,rank,full and rank[s.me]~=nil\nend\nlocal function remember(id,icon)\n    local old=s.marks[id]\n    if old==icon or old==false then return false end\n    if old==nil then s.marks[id]=icon else s.marks[id]=false end\n    return true\nend\nlocal function link(id,mate)\n    local old=s.partners[id]\n    if old==mate or old==false then return false end\n    if old==nil then s.partners[id]=mate else s.partners[id]=false end\n    return true\nend\nlocal function collect()\n    -- Rebuild deductions from observed shapes. A late contradiction overrides an inference.\n    local icons,counts={},{}\n    for _,id in pairs(s.ids) do\n        if s.marks[id]==nil then\n            local e=TensorCore.mGetEntity(id)\n            if e and rows[e.marker] then remember(id,e.marker) end\n        end\n        icons[id]=s.marks[id]\n    end\n    -- The native 222 remains visible on pull 25 even if a queued event was missed.\n    if icons[s.me]==nil and s.partners[s.me]==nil and (not s.tetherScan or TimeSince(s.tetherScan)>=500) then\n        s.tetherScan=Now()\n        for source,tethers in pairs(Argus.getCurrentTethers() or {}) do\n            if s.rank[source] then\n                for _,tether in pairs(tethers) do\n                    local target=tether.targetid\n                    if tether.type==222 and source~=target and s.rank[target] then\n                        link(source,target)\n                        link(target,source)\n                    end\n                end\n            end\n        end\n    end\n    for _,id in pairs(s.ids) do\n        if icons[id]==false or s.rank[id]==false then return \"conflicting shape or roster\" end\n        local mate=s.partners[id]\n        if mate==false then return \"conflicting 222 partners\" end\n        if mate and s.rank[mate] then\n            if s.partners[mate]~=id then return \"conflicting 222 partners\" end\n            if icons[id] and icons[mate] and icons[id]~=icons[mate] then return \"222 shape mismatch\" end\n            icons[id]=icons[id] or icons[mate]\n        end\n    end\n    local total,missing=0,nil\n    for _,id in pairs(s.ids) do\n        local icon=icons[id]\n        if icon then\n            counts[icon]=(counts[icon] or 0)+1\n            if counts[icon]>2 then return \"more than two of one shape\" end\n            total=total+1\n        else\n            missing=id\n        end\n    end\n    if s.fullRoster and total==7 then\n        for icon in pairs(rows) do\n            if counts[icon]==1 then icons[missing]=icon end\n        end\n    end\n    s.icons=icons\nend\nlocal function assignment(id)\n    local i=s.rank[id]\n    local icon=s.icons[id]\n    if not i or not icon then return end\n    local side=i<=4 and -1 or 1\n    local first=i<=4 and 1 or 5\n    local unknown=false\n    for j=first,i-1 do\n        local other=s.icons[s.ids[j]]\n        if other==icon then return -side,rows[icon] end\n        if not other then unknown=true end\n    end\n    if unknown then\n        for j,other in pairs(s.ids) do\n            if j~=i and s.icons[other]==icon then return side,rows[icon] end\n        end\n        return\n    end\n    return side,rows[icon]\nend\nlocal function spreadRow(side,row)\n    return s.far and side==1 and 5-row or row\nend\n-- Resolve the partner independently of THMR priority. Only observed icons count here.\nlocal function distanceMate(icon)\n    if not s.fullRoster and (not s.distanceRoster or TimeSince(s.distanceRoster)>=500) then\n        s.distanceRoster=Now()\n        roster()\n    end\n    local mate=s.partners[s.me]\n    if mate==nil and s.observedMate==nil and (not s.distanceScan or TimeSince(s.distanceScan)>=500) then\n        s.distanceScan=Now()\n        for _,tether in pairs(Argus.getTethersOnEnt(s.me) or {}) do\n            local id=tether.partnerid\n            if tether.type==222 and id and id>0 and id~=3758096384 and id~=s.me then\n                if s.observedMate and s.observedMate~=id then s.observedMate=false break end\n                s.observedMate=id\n            end\n        end\n    end\n    if mate==false or s.observedMate==false then return end\n    if mate and s.observedMate and mate~=s.observedMate then return end\n    mate=mate or s.observedMate\n    if mate then\n        if s.fullRoster and not s.rank[mate] then return end\n        if s.partners[mate]~=nil and s.partners[mate]~=s.me then return end\n        if s.marks[mate]~=nil and s.marks[mate]~=icon then return end\n        return mate\n    end\n    if not s.fullRoster or not rows[icon] then return end\n    for _,id in ipairs(s.ids) do\n        if id~=s.me then\n            local mark=s.marks[id]\n            if mark==nil then\n                local e=TensorCore.mGetEntity(id)\n                if e and rows[e.marker] then remember(id,e.marker) mark=e.marker end\n            end\n            if mark==icon then\n                if mate then return end\n                mate=id\n            end\n        end\n    end\n    if mate and (s.partners[mate]==nil or s.partners[mate]==s.me) then return mate end\nend\nlocal function spreadPoint(side,row,nx,nz)\n    local line=spreadRow(side,row)\n    -- Eye is north. Mid uses two straight files 23y apart. Remote follows the outer arc.\n    local outer=line==1 or line==4\n    local east=side*(s.far and not outer and 18 or 11.5)\n    local north=(line<=2 and 1 or -1)*(s.far and (outer and 15 or 5.5) or (outer and 13 or 4.5))\n    return 100+nx*north-nz*east,100+nz*north+nx*east\nend\nlocal shapeNames={\"X\",\"SQUARE\",\"CIRCLE\",\"TRIANGLE\"}\nlocal function slotLabel(side,row)\n    return (s.far and \"FAR\" or \"MID\")..\"  \"..shapeNames[row]..\"  \"..(side<0 and \"WEST \" or \"EAST \")..spreadRow(side,row)\nend\n-- Resolve the actual THMR side for DPS and healers before showing a preview.\nlocal function previewSlot()\n    if s.far==nil or (s.previewAt and TimeSince(s.previewAt)<450) then return end\n    local i=s.rank[s.me]\n    if not i then return end\n    local icon=s.personal or s.marks[s.me] or (s.partners[s.me] and s.marks[s.partners[s.me]])\n    local row=rows[icon]\n    local side\n    if i==1 or i==5 then\n        if not row then return end\n        side=i==1 and -1 or 1\n    else\n        if not s.fullRoster or collect() then endPreview(); return end\n        side,row=assignment(s.me)\n        if not side then endPreview(); return end\n        icon=s.icons[s.me]\n    end\n    local nx,nz=eye()\n    if not nx then return end\n    local x,z=spreadPoint(side,row,nx,nz)\n    local ms=math.floor((241.55-TensorReactions_CurrentTimer)*1000)\n    if ms<80 then return end\n    local drawer=TensorCore.getCachedDrawer(0xFF0000FF,0xFF0000FF,0xFF0000FF,0xFF00D5FF,2)\n    if not drawer then return end\n    local dx,dz=x-100,z-100\n    local r=math.sqrt(dx*dx+dz*dz)\n    -- Separate from the current white-outlined dodge. Short amber rim means NEXT.\n    local bx,bz=x-5.5*dx/r,z-5.5*dz/r\n    local h=TensorCore.getHeadingToTarget2(bx,0,bz,x,0,z)\n    local flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\n    if not s.preview or not drawer:updateTimedArrow(s.preview,ms,bx,0,bz,h,3,0.78,2.5,2.5,0,false,flags) then\n        endPreview()\n        s.preview=drawer:addTimedArrow(ms,bx,0,bz,h,3,0.78,2.5,2.5,0,false,flags)\n    end\n    if not s.preview then return end\n    s.previewAt=Now()\n    if s.announced~=icon or s.announcedSide~=side then\n        s.announced,s.announcedSide=icon,side\n        TensorCore.addAlertText(math.min(ms,3200),\"NEXT  \"..slotLabel(side,row),0.60,2,false)\n    end\nend\nlocal function refreshSpread(player)\n    if s.rangeSample and TimeSince(s.rangeSample)<150 then return end\n    s.rangeSample=Now()\n    local mate=distanceMate(s.icons[s.me])\n    local other=mate and TensorCore.mGetEntity(mate)\n    local a,b=player.pos,other and other.alive and other.pos\n    local mode=\"slot\"\n    if a and b then\n        local distance=math.sqrt((a.x-b.x)^2+(a.z-b.z)^2)\n        if distance<(s.far and 35 or 20) then mode=\"apart\"\n        elseif not s.far and distance>26 then mode=\"closer\"\n        else mode=\"ready\" end\n    end\n    if mate~=s.rangeMate or not s.rangeMode or mode==\"slot\" then\n        s.rangeMate,s.rangeMode,s.pendingMode=mate,mode,nil\n    elseif mode==s.rangeMode then\n        s.pendingMode=nil\n    elseif mode~=s.pendingMode then\n        s.pendingMode,s.pendingSince=mode,Now()\n    elseif TimeSince(s.pendingSince)>=150 then\n        s.rangeMode,s.pendingMode=mode,nil\n    end\n    -- Keep one short line independent of the stationary LJ arrow.\n    if s.lastCue and TimeSince(s.lastCue)<600 then return end\n    local ms=math.min(600,math.floor((248.35-TensorReactions_CurrentTimer)*1000))\n    if ms<100 then return end\n    mode=s.rangeMode\n    local label=slotLabel(s.drawSide,s.drawRow)\n    local color=2\n    if mode==\"apart\" then label=label..\"   MOVE APART\" color=3\n    elseif mode==\"closer\" then label=label..\"   MOVE CLOSER\" color=3\n    elseif mode==\"ready\" then label=label..\"   RANGE OK\" color=1 end\n    s.lastCue=Now()\n    TensorCore.addAlertText(ms,label,0.60,color,false)\nend\nlocal function spread(side,row,player)\n    if s.far==nil then return end\n    local nx,nz=eye()\n    if not nx then return end\n    local x,z=spreadPoint(side,row,nx,nz)\n    -- Pin the arrow to the eye-relative LPDU spot until the spread snapshots.\n    -- The tip stays on the LPDU slot even when the partner moves or vanishes.\n    show(\"spread\",x,z,248.35)\n    if s.stage==\"spread\" then refreshSpread(player) end\nend\nlocal function openerActor(cid,model,transform,normal,special)\n    local found\n    for _,e in pairs(TensorCore.entityList(\"contentid=\"..cid) or {}) do\n        if Argus.getEntityModel(e.id)==model and Argus.isEntityVisible(e.id) then\n            local pos=e.pos\n            if pos and pos.h then\n                local x,z=pos.x-100,pos.z-100\n                local r=math.sqrt(x*x+z*z)\n                if r>9.6 and r<10.4 then\n                    if found then return end\n                    local t,flags=Argus.getEntityTransforms(e.id)\n                    local cast=e.castinginfo and e.castinginfo.castingid\n                    local nx,nz=math.sin(pos.h),math.cos(pos.h)\n                    if t~=transform or x*nx+z*nz > -0.98*r then return end\n                    local alt\n                    if cast==normal then alt=false\n                    elseif cast==special then alt=true\n                    elseif flags==49 then alt=true\n                    elseif flags==16 then\n                        local anim=Argus.getEntityAnimation(e.id,1)\n                        if anim~=34 then return end\n                        alt=false\n                    else return end\n                    found={x=x,z=z,nx=nx,nz=nz,alt=alt}\n                end\n            end\n        end\n    end\n    return found\nend\nlocal function opener(side)\n    local m=openerActor(7633,15714,3772,31526,31525)\n    local f=openerActor(7634,15715,3773,31533,31530)\n    if not m or not f or (m.x+f.x)^2+(m.z+f.z)^2>0.25 or m.nx*f.nx+m.nz*f.nz > -0.99 then return end\n    -- Stay toward the resolved west/east lineup until both weapons finish.\n    local best,bx,bz\n    local function consider(x,z)\n        local fx,fz=x-f.x,z-f.z\n        local across=math.abs(fx*f.nz-fz*f.nx)\n        local along=math.abs(fx*f.nx+fz*f.nz)\n        local mr=math.sqrt((x-m.x)^2+(z-m.z)^2)\n        if x*x+z*z>19^2 then return end\n        if (m.alt and mr>8.6) or (not m.alt and mr<11.4) then return end\n        if f.alt and across>2.6 then return end\n        if not f.alt and (across<6.4 or along<6.4) then return end\n        local score=side*x\n        if not best or score>best then best,bx,bz=score,x,z end\n    end\n    for sign=-1,1,2 do\n        if f.alt then\n            local a=m.alt and m or f\n            consider(a.x+2*sign*f.nx,a.z+2*sign*f.nz)\n            consider(a.x+2*sign*f.nz,a.z-2*sign*f.nx)\n        else\n            local x,z,offset=0,0,9.5\n            if m.alt then x,z,offset=m.x,m.z,7.5 end\n            consider(x+sign*offset*f.nz,z-sign*offset*f.nx)\n        end\n    end\n    if bx then show(\"dodge\",100+bx,100+bz,242.6) end\nend\n-- Keep only a spread snapshot. Do not rank moving players on their way to mid.\nlocal function snapshot()\n    if s.kbSpreads or s.far==nil then return end\n    local nx,nz=eye()\n    if not nx then return end\n    roster()\n    s.kbSpreads={}\n    local function capture(id,required)\n        local e=TensorCore.mGetEntity(id)\n        local pos=e and e.alive and e.pos\n        if not pos then return end\n        local side=(pos.z-100)*nx-(pos.x-100)*nz<0 and -1 or 1\n        for icon,row in pairs(rows) do\n            if not required or icon==required then\n                local x,z=spreadPoint(side,row,nx,nz)\n                if (pos.x-x)^2+(pos.z-z)^2<3.5^2 then\n                    s.kbSpreads[id]={side=side,icon=icon}\n                    break\n                end\n            end\n        end\n    end\n    for _,id in pairs(s.ids) do capture(id) end\n    -- Missing roster IDs require both the real icon and a matching position at spread.\n    -- Never infer a slot from where someone runs after the two stacks appear.\n    if not s.fullRoster then\n        for id,icon in pairs(s.marks) do\n            if s.rank[id]==nil and rows[icon] then capture(id,icon) end\n        end\n    end\nend\nlocal function readStacks()\n    -- Marker events are primary. Recover a dropped callback from the same\n    -- overhead marker during the Spotlight window only.\n    local first=next(s.stacks)\n    if first and next(s.stacks,first) then return end\n    roster()\n    for _,id in pairs(s.ids) do\n        if not s.stacks[id] then\n            local e=TensorCore.mGetEntity(id)\n            if e and e.marker==100 then s.stacks[id]=true end\n        end\n    end\nend\nlocal function stackSpot(id)\n    local side,row=assignment(id)\n    local seen=s.kbSpreads and s.kbSpreads[id]\n    if not side and seen and (not s.icons[id] or s.icons[id]==seen.icon) then\n        side,row=seen.side,rows[seen.icon]\n    end\n    if side then return side,spreadRow(side,row) end\nend\nlocal function launchSide(side)\n    if s.far==nil then return end\n    local first,second\n    for id in pairs(s.stacks) do\n        if second or s.rank[id]==false then return end\n        if not s.rank[id] then\n            local seen=s.kbSpreads and s.kbSpreads[id]\n            if s.fullRoster or not seen or seen.icon~=s.marks[id] then return end\n        end\n        if not first then first=id else second=id end\n    end\n    if not second then return end\n    local a,ar=stackSpot(first)\n    local b,br=stackSpot(second)\n    if not a or not b then return end\n    local swap=false\n    if a==b then\n        if ar==br then return end\n        local south=ar>br and first or second\n        local icon=s.icons[south] or (s.kbSpreads and s.kbSpreads[south] and s.kbSpreads[south].icon)\n        local partner=s.partners[s.me] or s.observedMate\n        if south~=s.me and not icon and not partner then return end\n        swap=south==s.me or south==partner or (icon~=nil and icon==s.icons[s.me])\n    end\n    s.kbSwap=swap\n    return swap and -side or side\nend\n-- The middle clone is already on its final sector as 7635 before the stack\n-- markers. It only switches to 7633 ~1.4s later. Freeze the confirmed axis.\nlocal directions={\"N\",\"NE\",\"E\",\"SE\",\"S\",\"SW\",\"W\",\"NW\"}\nlocal function scanRing(occ,cid)\n    for _,e in pairs(TensorCore.entityList(\"contentid=\"..cid) or {}) do\n        local pos=e.pos\n        if pos and pos.h then\n            local x,z=pos.x-100,pos.z-100\n            local r=math.sqrt(x*x+z*z)\n            if r>12.5 and r<13.5 and Argus.isEntityVisible(e.id) then\n                local model=Argus.getEntityModel(e.id)\n                local middle=model==15713 and Argus.getEntityTransforms(e.id)==(cid==7635 and 2323 or 3772)\n                if middle or (cid==7633 and model==15714) then\n                    if x*math.sin(pos.h)+z*math.cos(pos.h)>-0.98*r then return false end\n                    local best,sector=-1,nil\n                    for i=0,7 do\n                        local angle=i*math.pi/4\n                        local dot=(x*math.sin(angle)-z*math.cos(angle))/r\n                        if dot>best then best,sector=dot,i end\n                    end\n                    if best<0.999 then return false end\n                    if occ[sector] and occ[sector].id~=e.id then return false end\n                    occ[sector]={id=e.id,x=x,z=z,middle=middle}\n                end\n            end\n        end\n    end\n    return true\nend\nlocal function readRing()\n    if s.kbNorth or (s.lastRing and TimeSince(s.lastRing)<130) then return end\n    s.lastRing=Now()\n    local occ={}\n    if not scanRing(occ,7633) or not scanRing(occ,7635) then return end\n    local count,middle=0,nil\n    for i,c in pairs(occ) do\n        count=count+1\n        if c.middle then\n            if middle then return end\n            middle=i\n        end\n    end\n    if count~=5 then return end\n    for i=0,7 do\n        if (not middle or middle==i) and occ[i] and occ[(i+7)%8] and occ[(i+1)%8]\n                and occ[(i+3)%8] and occ[(i+5)%8] then\n            s.kbNorth,s.kbRing=i,occ\n            return\n        end\n    end\nend\nlocal function launchPoint(x,z)\n    local ms=math.floor((254.9-TensorReactions_CurrentTimer)*1000)\n    if ms<=0 or not s.arrow or s.stage~=\"launch\" or x~=s.shownX or z~=s.shownZ then return end\n    local rim=TensorCore.getCachedDrawer(0x0CFFFFFF,0x0CFFFFFF,0x0CFFFFFF,0xFFFFFFFF,2.4)\n    if not rim then return end\n    local flag=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\n    if s.launchTip and not rim:updateTimedCircle(s.launchTip,ms,x,0,z,0.78,0,false,true,flag) then\n        Argus.deleteTimedShape(s.launchTip)\n        s.launchTip=nil\n    end\n    if not s.launchTip then s.launchTip=rim:addTimedCircle(ms,x,0,z,0.78,0,false,true,flag) end\nend\nlocal function launch(side)\n    if not s.kbNorth then return end\n    -- LPDU relative to the three-clone side. Switch the pair BEFORE\n    -- mapping right to south on Mid or east on Remote.\n    local turn=side==-1 and 6 or (s.far and 2 or 4)\n    local sector=(s.kbNorth+turn)%8\n    local a=sector*math.pi/4\n    local dx,dz=math.sin(a),-math.cos(a)\n    for _,clone in pairs(s.kbRing) do\n        if (18*dx-clone.x)^2+(18*dz-clone.z)^2<11^2 then return end\n    end\n    local x,z=100+5*dx,100+5*dz\n    show(\"launch\",x,z,255.9)\n    launchPoint(x,z)\n    local cue=(s.kbSwap and \"SWAP\" or \"STAY\")..\"   KB   TRUE \"..directions[sector+1]\n    if s.kbCue~=cue then\n        local ms=math.floor((254.9-TensorReactions_CurrentTimer)*1000)\n        if ms>100 then\n            s.kbCue=cue\n            TensorCore.addAlertText(ms,cue,0.54,s.kbSwap and 3 or 1,false)\n            d(string.format(\"[TOP PS] %s at %.3f, triple %s, tip %.2f / %.2f\",cue,TensorReactions_CurrentTimer,directions[s.kbNorth+1],100+5*dx,100+5*dz))\n        end\n    end\nend\nlocal function diagnose(stage,reason)\n    if s.warned==stage then return end\n    local t=TensorReactions_CurrentTimer\n    if (stage==\"dodge\" and t<239.5) or (stage==\"spread\" and t<245.5) or (stage==\"launch\" and t<252.5) then return end\n    s.warned=stage\n    d(string.format(\"[TOP PS] %s waiting at %.3f: %s (actor %s)\",stage,t,reason,tostring(s.me)))\nend\nfunction s.drive(changed)\n    local t=TensorReactions_CurrentTimer\n    local player=TensorCore.mGetPlayer()\n    if not player then return end\n    if player.id~=s.me or not player.alive or player.localmapid~=1122 or t<227 or t>=256 then\n        clear()\n        endPreview()\n        data.kptDrawPS=nil\n        return\n    end\n    if t>=247.4 and t<248.9 and (s.hits.fire or s.hits.laser) then snapshot() end\n    if t>=247.4 and t<255.9 then\n        readRing()\n        if t>=248.35 and t<254.9 then readStacks() end\n    end\n    local stage\n    if (s.hits.fire and s.hits.laser) or (t>=248.35 and next(s.stacks)) then\n        if t<255.9 then stage=\"launch\" end\n    elseif t<248.35 then\n        -- Both weapon mechanics are at 241.3. Queued casts can arrive together or be missed.\n        if (s.hits.m and s.hits.f) or t>=241.5 then s.spreadWindow=true end\n        stage=s.spreadWindow and \"spread\" or \"dodge\"\n    end\n    if stage~=\"dodge\" and s.preview then endPreview() end\n    if s.stage and s.stage~=stage then clear() end\n    if t<241.5 and not s.personal and s.marks[s.me]==nil and rows[player.marker] then remember(s.me,player.marker) end\n    if s.far==nil then\n        if TensorCore.hasBuff(player,3428) then s.far=true\n        elseif TensorCore.hasBuff(player,3427) then s.far=false end\n    end\n    if not stage then\n        if t>=249.1 and t<255.9 then diagnose(\"launch\",\"waiting for Spotlight markers\")\n        end\n        return\n    end\n    if stage==\"dodge\" then\n        if not s.fullRoster then roster() end\n        previewSlot()\n    end\n    -- Late observations can correct a non-tank flex.\n    if s.stage==stage and not changed then\n        if stage==\"spread\" then spread(s.drawSide,s.drawRow,player)\n        elseif stage==\"launch\" and (not s.checkedAt or TimeSince(s.checkedAt)>=420) then launch(s.drawSide) end\n        return\n    end\n    roster()\n    local i=s.rank[s.me]\n    local side,row,reason\n    -- A tank leads each THMR row and never flexes on the icon spread.\n    -- A direct personal marker beats a stale entity marker or a missing party partner.\n    if stage==\"spread\" and (i==1 or i==5) and rows[s.personal] then\n        side,row=i==1 and -1 or 1,rows[s.personal]\n        s.icons=s.icons or {}\n        s.icons[s.me]=s.personal\n    elseif stage==\"dodge\" and (i==1 or i==5) then\n        side=i==1 and -1 or 1\n    elseif not i or (i~=1 and i~=5 and not s.fullRoster) then\n        reason=\"personal THMR slot\"\n    else\n        local own=s.marks[s.me]\n        local mate=s.partners[s.me]\n        local paired=mate and s.rank[mate] and s.partners[mate]==s.me and s.marks[mate]\n        if stage==\"spread\" and (i==1 or i==5) and mate~=false and own~=false and paired~=false\n                and (not own or not paired or own==paired) and rows[own or paired] then\n            -- First priority in each light party keeps its side for every shape.\n            s.icons=s.icons or {}\n            s.icons[s.me]=own or paired\n            side,row=i==1 and -1 or 1,rows[own or paired]\n        else\n            reason=collect()\n        end\n        if not side and not reason then\n            side,row=assignment(s.me)\n            if not side then reason=\"personal shape or THMR priority\" end\n        end\n    end\n    if side and stage==\"launch\" then\n        if not s.fullRoster then side=nil; reason=\"incomplete roster\" end\n    end\n    if side and stage==\"launch\" then\n        side=launchSide(side)\n        if not side then reason=\"glitch or stack assignments\" end\n    end\n    if s.stage==stage then\n        if side and stage==\"spread\" then\n            s.drawSide,s.drawRow=side,row\n            spread(side,row,player)\n            return\n        end\n        if side and s.drawSide==side then\n            if stage==\"launch\" then launch(side) end\n            return\n        end\n        clear()\n    end\n    if not side then diagnose(stage,reason) return end\n    s.drawSide,s.drawRow=side,row\n    if stage==\"dodge\" then\n        opener(side)\n        reason=\"opening clone/weapon cues or draw handle\"\n    elseif stage==\"spread\" then\n        spread(side,row,player)\n        reason=\"eye/glitch cues or draw handle\"\n    else\n        launch(side)\n        reason=\"launch clone positions or draw handle\"\n    end\n    if not s.arrow then diagnose(stage,reason) end\nend\nfunction s.accept(kind,id,value,buffered)\n    if kind==\"mark\" then\n        if value==100 then\n            if s.stacks[id] then return end\n            s.stacks[id]=true\n        elseif id==s.me and rows[value] then\n            if s.personal==value then return end\n            s.personal=value\n            s.marks[id]=value\n        elseif not rows[value] or not remember(id,value) then return end\n    elseif kind==\"pair\" then\n        if id==value or id<=0 or value<=0 then return end\n        local sourceChanged=link(id,value)\n        local targetChanged=link(value,id)\n        if not sourceChanged and not targetChanged then return end\n    elseif kind==\"eye\" then s.eye=value\n    elseif kind==\"hit\" then s.hits[id]=value end\n    if not buffered then s.drive(true) end\nend\nlocal pending=data.kptDrawPending\ndata.kptDrawPending=nil\nif pending and TimeSince(pending.time)<4000 then\n    for _,v in ipairs(pending) do s.accept(v[1],v[2],v[3],true) end\nend\ns.drive()",
							conditions = 
							{
								
								{
									"f03dfa90-adb7-ed7d-a763-ae3951ceadc1",
									true,
								},
							},
							name = "Start three-stage floor arrow",
							uuid = "c4dbd527-7b5d-9063-abfd-1d9404e2ce08",
							version = 2.2,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgType = 2,
							eventSpellID = 31550,
							name = "Party Synergy",
							uuid = "f03dfa90-adb7-ed7d-a763-ae3951ceadc1",
							version = 5,
						},
					},
				},
				displayPath = "Kaptin TOP/P2",
				eventType = 2,
				mechanicTime = 230.9,
				name = "Party Synergy - Start three-stage floor arrow",
				timeRange = true,
				timelineIndex = 35,
				timerEndOffset = 2,
				timerStartOffset = -2,
				uuid = "c1cc6e8a-152a-0c4a-b8cf-67ce9e8004a9",
				version = 2.1,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "self.used=true\nlocal t=TensorReactions_CurrentTimer\nlocal me=TensorCore.mGetPlayer()\nlocal r=AnyoneCore and AnyoneCore.Roster\nif not Argus or not Argus2 or not me or not me.alive or not me.incombat or me.localmapid~=1122 then return end\nif not r or not r.isReady() or not r.current() then return end\nlocal ps=data.kptDrawPS\nif ps and (ps.arrow or ps.preview or ps.personal or next(ps.marks)) then\n    if data.kptPrePS then Argus.deleteTimedShape(data.kptPrePS); data.kptPrePS=nil end\n    return\nend\nlocal slot=r.mySlot()\nlocal row=({T1=1,H1=2,M1=3,R1=4,T2=1,H2=2,M2=3,R2=4})[slot]\nif not row or r.idOf(slot)~=me.id then return end\nlocal side=slot:sub(2)==\"1\" and -1 or 1\nlocal x,z=100+8*side,100+2.6*(row-2.5)\nlocal d=TensorCore.getCachedDrawer(0xFF0000FF,0xFF0000FF,0xFF0000FF,0xFFFFFFFF,2)\nif not d then return end\nlocal h=TensorCore.getHeadingToTarget2(x-7*side,0,z,x,0,z)\nlocal a=data.kptPrePS\nlocal flag=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif not a or not d:updateTimedArrow(a,340,x-7*side,0,z,h,4,1,3,3,0,false,flag) then\n    data.kptPrePS=d:addTimedArrow(340,x-7*side,0,z,h,4,1,3,3,0,false,flag)\nend",
							name = "Party Synergy - THMR prepositions",
							uuid = "6cce7fd4-fdfe-387d-8749-8012017d8860",
							version = 2.2,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "Kaptin TOP/P2",
				loop = true,
				mechanicTime = 230.9,
				name = "Party Synergy - THMR prepositions",
				throttleTime = 100,
				timeRange = true,
				timelineIndex = 35,
				timerEndOffset = 3,
				timerStartOffset = -5,
				uuid = "9d6c0d3d-45c9-0802-b8b5-fa9aa1ffbeb7",
				version = 2.1,
			},
		},
	},
	[36] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "Kaptin TOP",
				uuid = "69159bf6-72cf-bb39-b798-f32a08f5f76f",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "Kaptin TOP",
				name = "P2",
				uuid = "44f19d63-6720-cee3-ae85-98f76e2d8652",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "self.used = true\nlocal kind,id,value=\"mark\",eventArgs.entityID,eventArgs.markerID\nlocal s=data.kptDrawPS\nif s and s.accept then\n    s.accept(kind,id,value)\nelseif TensorReactions_CurrentTimer>=228 and TensorReactions_CurrentTimer<236 then\n    local pending=data.kptDrawPending\n    if not pending or TimeSince(pending.time)>4000 then\n        pending={time=Now()}\n        data.kptDrawPending=pending\n    end\n    if #pending<20 then pending[#pending+1]={kind,id,value} end\nend",
							conditions = 
							{
								
								{
									"52bd07cc-87d8-cacc-9720-a171637a68d2",
									true,
								},
							},
							name = "Record shape and stack markers",
							uuid = "beb9bd33-2539-78ed-bcb4-6951dcf1eb2d",
							version = 2.2,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local v=eventArgs.markerID\nreturn v==100 or (v>=416 and v<=419)",
							dequeueIfLuaFalse = true,
							name = "Shape or Spotlight",
							uuid = "52bd07cc-87d8-cacc-9720-a171637a68d2",
							version = 5,
						},
					},
				},
				displayPath = "Kaptin TOP/P2",
				eventType = 4,
				loop = true,
				mechanicTime = 233.9,
				name = "Party Synergy - Record shape and stack markers",
				timeRange = true,
				timelineIndex = 36,
				timerEndOffset = 21,
				timerStartOffset = -5,
				uuid = "3fe3e0a2-a703-c83d-9e54-3929633bee24",
				version = 2.1,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
				},
				conditions = 
				{
				},
				displayPath = "Kaptin TOP/P2",
				eventType = 15,
				execute = "self.used = true\nif eventArgs.newTetherID~=222 then return end\nlocal id,mate=eventArgs.sourceEntityID,eventArgs.newTargetID\nif id==mate or id<=0 or mate<=0 or id==3758096384 or mate==3758096384 then return end\nlocal s=data.kptDrawPS\nif s and s.accept then\n    s.accept(\"pair\",id,mate)\nelseif TensorReactions_CurrentTimer>=228 and TensorReactions_CurrentTimer<236 then\n    local pending=data.kptDrawPending\n    if not pending or TimeSince(pending.time)>4000 then\n        pending={time=Now()}\n        data.kptDrawPending=pending\n    end\n    for _,v in ipairs(pending) do\n        if v[1]==\"pair\" and ((v[2]==id and v[3]==mate) or (v[2]==mate and v[3]==id)) then return end\n    end\n    if #pending<20 then pending[#pending+1]={\"pair\",id,mate} end\nend",
				executeType = 2,
				loop = true,
				mechanicTime = 233.9,
				name = "Party Synergy - Record shape partners",
				timeRange = true,
				timelineIndex = 36,
				timerEndOffset = 10,
				timerStartOffset = -5,
				uuid = "152c8706-b0ed-82f9-8275-d50864b5ee1c",
				version = 2.1,
			},
		},
	},
	[38] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "Kaptin TOP",
				uuid = "91c3f51e-b073-3580-9870-4fe5ab6db7a0",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "Kaptin TOP",
				name = "P2",
				uuid = "008319f5-8456-d22b-8c77-b5599869712d",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "self.used = true\nlocal s=data.kptDrawPS\nif s and s.drive then s.drive() end",
							conditions = 
							{
								
								{
									"95180501-a8c8-f2c1-9f83-02ae69ae2cb4",
									true,
								},
							},
							name = "Confirm opening weapons",
							uuid = "98f8a983-1737-1bcc-b6a2-903b2e46e76e",
							version = 2.2,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local v=eventArgs.spellID\nreturn v==31525 or v==31526 or v==31530 or v==31533",
							dequeueIfLuaFalse = true,
							name = "Weapon channel",
							uuid = "95180501-a8c8-f2c1-9f83-02ae69ae2cb4",
							version = 5,
						},
					},
				},
				displayPath = "Kaptin TOP/P2",
				eventType = 3,
				loop = true,
				mechanicTime = 241.3,
				name = "Party Synergy - Confirm opening weapons",
				timeRange = true,
				timelineIndex = 38,
				timerEndOffset = 2,
				timerStartOffset = -8,
				uuid = "81137f87-8ef3-aba9-907e-6b3a48652af8",
				version = 2.1,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "self.used = true\nlocal s=data.kptDrawPS\nif s and s.drive then s.drive() end",
							conditions = 
							{
								
								{
									"12da70ba-c60d-d88c-821e-235449966eba",
									true,
								},
							},
							name = "Read visible clones",
							uuid = "9de757a6-3668-ff18-ae13-7a5ed031de56",
							version = 2.2,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "return eventArgs.isVisible and (eventArgs.entityContentID==7633 or eventArgs.entityContentID==7634)",
							dequeueIfLuaFalse = true,
							name = "Visible Omega-M/F",
							uuid = "12da70ba-c60d-d88c-821e-235449966eba",
							version = 5,
						},
					},
				},
				displayPath = "Kaptin TOP/P2",
				eventType = 22,
				loop = true,
				mechanicTime = 241.3,
				name = "Party Synergy - Read visible clones",
				timeRange = true,
				timelineIndex = 38,
				timerEndOffset = 14,
				timerStartOffset = -8,
				uuid = "44b6e5b8-0095-10d5-a0b8-e56208f3ede3",
				version = 2.1,
			},
		},
	},
	[39] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "Kaptin TOP",
				uuid = "b15c02c7-1274-9e4f-8d0e-d983ee75a401",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "Kaptin TOP",
				name = "P2",
				uuid = "205dbde5-620a-08bb-8eb1-513bc0b0d862",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "self.used = true\nlocal kind,id,value=\"eye\",0,eventArgs.a1\nif value<1 or value>8 then return end\nlocal s=data.kptDrawPS\nif s and s.accept then\n    s.accept(kind,id,value)\nelseif TensorReactions_CurrentTimer>=228 and TensorReactions_CurrentTimer<236 then\n    local pending=data.kptDrawPending\n    if not pending or TimeSince(pending.time)>4000 then\n        pending={time=Now()}\n        data.kptDrawPending=pending\n    end\n    if #pending<20 then pending[#pending+1]={kind,id,value} end\nend",
							conditions = 
							{
								
								{
									"9f776132-cd31-a9c8-91b7-8364ded90775",
									true,
								},
								
								{
									"bd3c75e5-dcf5-8c74-ae69-268a88ffe3dd",
									true,
								},
							},
							name = "Record eye direction",
							uuid = "a1459646-050c-f331-8127-bfaaa96a6f8a",
							version = 2.2,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							comparator = 3,
							dequeueIfLuaFalse = true,
							eventArgType = 2,
							eventIntValue = 1,
							name = "Eye activation",
							uuid = "9f776132-cd31-a9c8-91b7-8364ded90775",
							version = 5,
						},
					},
					
					{
						data = 
						{
							category = "Event",
							comparator = 3,
							dequeueIfLuaFalse = true,
							eventArgType = 3,
							eventIntValue = 2,
							name = "Eye appears",
							uuid = "bd3c75e5-dcf5-8c74-ae69-268a88ffe3dd",
							version = 5,
						},
					},
				},
				displayPath = "Kaptin TOP/P2",
				eventType = 14,
				loop = true,
				mechanicTime = 241.3,
				name = "Party Synergy - Record eye direction",
				timeRange = true,
				timelineIndex = 39,
				timerEndOffset = 12,
				timerStartOffset = -12.5,
				uuid = "50370c9b-659b-a68f-b457-5d754d817b79",
				version = 2.1,
			},
		},
	},
	[40] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "Kaptin TOP",
				uuid = "fb8611e4-bd72-2e64-bbe8-da4d73553fd5",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "Kaptin TOP",
				name = "P2",
				uuid = "1d5f920b-812c-48fd-88bf-084899e77483",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "self.used = true\nlocal s=data.kptDrawPS\nif not s or not s.accept then return end\nlocal spell=tonumber(eventArgs.spellID)\nif spell==31534 or spell==31536 then\n    if s.arrow then Argus.deleteTimedShape(s.arrow) end\n    if s.launchTip then Argus.deleteTimedShape(s.launchTip) end\n    if s.preview then Argus.deleteTimedShape(s.preview) end\n    data.kptDrawPS=nil\n    data.kptDrawPending=nil\n    return\nend\nlocal hits={[31525]=\"m\",[31526]=\"m\",[31530]=\"f\",[31533]=\"f\",[31535]=\"fire\",[31521]=\"laser\"}\nlocal hit=hits[spell]\nif hit and not s.hits[hit] then s.accept(\"hit\",hit,tostring(spell)..\"@\"..tostring(eventArgs.entityID)) end",
							conditions = 
							{
								
								{
									"c014b00f-7103-3991-84c0-eaa6b8bf4b67",
									true,
								},
							},
							name = "Advance at resolved attacks",
							uuid = "606f3f16-8875-7c32-9f53-0b924a732a00",
							version = 2.2,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "local v=eventArgs.spellID\nreturn v==31525 or v==31526 or v==31530 or v==31533 or v==31535 or v==31521 or v==31534 or v==31536",
							dequeueIfLuaFalse = true,
							name = "Party Synergy resolutions",
							uuid = "c014b00f-7103-3991-84c0-eaa6b8bf4b67",
							version = 5,
						},
					},
				},
				displayPath = "Kaptin TOP/P2",
				eventType = 2,
				loop = true,
				mechanicTime = 247.7,
				name = "Party Synergy - Advance at resolved attacks",
				timeRange = true,
				timelineIndex = 40,
				timerEndOffset = 13,
				timerStartOffset = -10,
				uuid = "60f604c4-6489-2ea8-882a-dfb66f2e7347",
				version = 2.1,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
				},
				conditions = 
				{
				},
				displayPath = "Kaptin TOP/P2",
				execute = "self.used = true\nlocal s=data.kptDrawPS\nif s and s.drive then s.drive() end",
				executeType = 2,
				loop = true,
				mechanicTime = 247.7,
				name = "Party Synergy - Retry personal floor arrow",
				throttleTime = 160,
				timeRange = true,
				timelineIndex = 40,
				timerEndOffset = 9,
				timerStartOffset = -17.5,
				uuid = "55bbda6e-5464-d184-9beb-b6f5a1d20170",
				version = 2.1,
			},
		},
	},
	[48] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "Kaptin TOP",
				uuid = "390d25ac-e26a-1765-9220-4c7e6903251e",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "Kaptin TOP",
				name = "P2",
				uuid = "3c3db7fd-ce25-1c38-bc7f-15560aec157f",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "self.used=true\nlocal s=data.kptDrawLimit\nif s then s.clear() end",
							name = "Clear on death",
							uuid = "0ead68af-dddc-63dc-af09-db4ecfa1d181",
							version = 2.2,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "Kaptin TOP/P2",
				eventType = 10,
				loop = true,
				mechanicTime = 282.4,
				name = "Limitless - Clear on death",
				timeRange = true,
				timelineIndex = 48,
				timerEndOffset = 28.6,
				timerStartOffset = -5.4,
				uuid = "4ec0134b-9f76-5bb3-89b1-9f5a99d84a0e",
				version = 2.1,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "self.used=true\nlocal s=eventArgs.oldData and eventArgs.oldData.kptDrawLimit\nif s then s.clear() end",
							name = "Clear on wipe",
							uuid = "8c82870a-0e07-a9a4-b224-822e03528a55",
							version = 2.2,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "Kaptin TOP/P2",
				eventType = 9,
				loop = true,
				mechanicTime = 282.4,
				name = "Limitless - Clear on wipe",
				timeRange = true,
				timelineIndex = 48,
				timerEndOffset = 29.6,
				timerStartOffset = -282.5,
				uuid = "55768c3f-4523-297f-9e18-056bdde40507",
				version = 2.1,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "self.used=true\nif data.kptDrawLimit then data.kptDrawLimit.tick(); return end\nif not Argus then return end\nlocal p=TensorCore.mGetPlayer()\nif not p or not p.alive or not p.incombat or p.localmapid~=1122 then return end\nlocal s={me=p.id,draw={},marks={},sources={},phase=1,blades={},count=0}\ndata.kptDrawLimit=s\nlocal sin,cos,pi,sqrt=math.sin,math.cos,math.pi,math.sqrt\nlocal flag=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nlocal red=TensorCore.getCachedDrawer(0xFF0000FF,0xFF0000FF,0xFF0000FF,0xFFFFFFFF,2)\nlocal danger=TensorCore.getCachedDrawer(0x220000FF,0x220000FF,0x220000FF,0xCC3030FF,2)\nlocal safe=TensorCore.getCachedDrawer(0x251FEA40,0x251FEA40,0x251FEA40,0xDF40FF40,2)\nlocal flare=TensorCore.getCachedDrawer(0x5010BBFF,0x5010BBFF,0x5010BBFF,0xFF20CAFF,2)\nlocal function ttl(t) return math.max(0,math.floor(1000*(t-TensorReactions_CurrentTimer))) end\nlocal function remove(k)\n    if s.draw[k] then Argus.deleteTimedShape(s.draw[k]); s.draw[k]=nil end\nend\nfunction s.clear()\n    for k in pairs(s.draw) do remove(k) end\n    s.phase=4\nend\nlocal function role()\n    local R=AnyoneCore and AnyoneCore.Roster\n    local slot=R and R.current() and R.mySlot()\n    if slot==\"T1\" then return -1 elseif slot==\"T2\" then return 1 end\n    if slot==\"H1\" or slot==\"H2\" or slot==\"M1\" or slot==\"M2\" or slot==\"R1\" or slot==\"R2\" then\n        return 0\n    end\nend\n-- Offsets from arena centre. Draw one world arrow, with its tip on the spot.\nlocal function aim(key,x,z,dx,dz,untilTime)\n    local ms=ttl(untilTime)\n    if ms<60 or not s.side or not red then remove(\"arrow\"); return end\n    local now=TensorReactions_CurrentTimer\n    if s.draw.arrow and s.key==key and (x-s.x)^2+(z-s.z)^2<0.25 and\n        (s.phase~=3 or now<s.refresh) then return end\n    local d=sqrt(dx*dx+dz*dz)\n    if d<0.01 then remove(\"arrow\"); return end\n    -- Extend the IN shaft past the pile so the red arrow remains visible.\n    local length=key==\"stack\" and 11 or 7\n    local bx,bz=100+x-length*dx/d,100+z-length*dz/d\n    local h=TensorCore.getHeadingToTarget2(bx,0,bz,100+x,0,100+z)\n    local id=s.draw.arrow\n    if not id or not red:updateTimedArrow(id,ms,bx,0,bz,h,length-3,1,3,3,0,false,flag) then\n        remove(\"arrow\")\n        s.draw.arrow=red:addTimedArrow(ms,bx,0,bz,h,length-3,1,3,3,0,false,flag)\n    end\n    s.key,s.x,s.z,s.refresh=key,x,z,now+0.48\nend\nlocal function offset(id)\n    local a=TensorCore.mGetEntity(id)\n    local pos=a and a.pos\n    if pos then return pos.x-100,pos.z-100,pos.h end\nend\n-- One green trace marks the chosen live tether. The red pointer starts\n-- under the player and switches from pickup to the CW bait after capture.\nlocal green=TensorCore.getCachedDrawer(0xFF40FF40,0xFF40FF40,0xFF40FF40,0xFF40FF40,1)\nlocal target=TensorCore.getCachedDrawer(0xDE0000FF,0xDE0000FF,0xDE0000FF,0xFFFFFFFF,3)\nlocal held=TensorCore.getCachedDrawer(0xEF40FF40,0xEF40FF40,0xEF40FF40,0xFFFFFFFF,3)\nlocal function noGoal()\n    remove(\"arrow\"); remove(\"tip\")\n    s.key=nil\nend\nlocal function noTether()\n    noGoal()\n    remove(\"tether\")\nend\nlocal function guide(key,x,z)\n    local ms=ttl(295.85)\n    local px,pz=offset(s.me)\n    if not px or ms<60 or not red then noGoal(); return end\n    local d=sqrt((px-x)^2+(pz-z)^2)\n    local close=d<=(s.arrived and s.key==key and 0.75 or 0.55)\n    local rim=close and held or target\n    if close~=s.arrived then remove(\"tip\"); s.arrived=close end\n    if rim then\n        local tip=s.draw.tip\n        if not tip or not rim:updateTimedCircle(tip,ms,100+x,0,100+z,0.78,0,false,true,flag) then\n            remove(\"tip\")\n            s.draw.tip=rim:addTimedCircle(ms,100+x,0,100+z,0.78,0,false,true,flag)\n        end\n    end\n    s.key,s.x,s.z=key,x,z\n    if close then remove(\"arrow\"); return end\n    local h=TensorCore.getHeadingToTarget2(100+px,0,100+pz,100+x,0,100+z)\n    local head=math.min(2.6,d*0.49)\n    local width=math.min(0.94,head*0.52)\n    local a=s.draw.arrow\n    if not a or not red:updateTimedArrow(a,ms,100+px,0,100+pz,h,d-head,width,head,head*1.12,0,false,flag) then\n        remove(\"arrow\")\n        s.draw.arrow=red:addTimedArrow(ms,100+px,0,100+pz,h,d-head,width,head,head*1.12,0,false,flag)\n    end\nend\nlocal function trace(x,z)\n    local ms=ttl(295.85)\n    if not green or ms<60 then remove(\"tether\"); return end\n    local id=s.draw.tether\n    if not id or not green:updateTimedLine(id,ms,100+s.sx,1.4,100+s.sz,100+x,1.15,100+z,6,6,0) then\n        remove(\"tether\")\n        s.draw.tether=green:addTimedLine(ms,100+s.sx,1.4,100+s.sz,100+x,1.15,100+z,6,6,0)\n    end\nend\nlocal function announce(msg)\n    local t=TensorReactions_CurrentTimer\n    if msg==s.lastCall and t<s.repeatAt then return end\n    local ms=math.min(550,ttl(295.85))\n    if ms>70 then\n        TensorCore.addAlertText(ms,msg,0.54,2,false)\n        s.lastCall,s.repeatAt=msg,t+0.55\n    end\nend\nlocal function valid(id)\n    return type(id)==\"number\" and id>0 and id~=3758096384\nend\n-- Remember both casts, even if the second tank's roster entry loads late.\nfunction s.source(id,holder)\n    if s.phase~=1 or not valid(id) then return end\n    local x,z=offset(id)\n    if not x or math.abs(z)<8 or x*x+z*z<18^2 or x*x+z*z>26^2 then return end\n    local side=z<0 and -1 or 1\n    local a=s.sources[side]\n    if not a or a.id~=id then\n        a={id=id,x=x,z=z,side=side}\n        s.sources[side]=a\n    end\n    if valid(holder) then\n        a.owner,a.at=holder,Now()\n        a.changed=a.at\n    end\nend\nlocal function owner(a)\n    if not a then return end\n    -- A pickup callback can precede the tether table by one frame.\n    if a.changed and TimeSince(a.changed)<80 then return a.owner end\n    for _,v in pairs(Argus.getTethersOnEnt(a.id) or {}) do\n        if v.type==84 and (not v.sourceid or v.sourceid==a.id) and valid(v.partnerid) then\n            a.owner,a.at=v.partnerid,Now()\n            return a.owner\n        end\n    end\n    if a.at and TimeSince(a.at)<740 then return a.owner end\nend\nlocal function cotank(id)\n    if not valid(id) or id==s.me then return false end\n    local r=AnyoneCore and AnyoneCore.Roster\n    local other=r and r.idOf and r.idOf(s.side==-1 and \"T2\" or \"T1\")\n    if valid(other) then return id==other end\n    local e=TensorCore.mGetEntity(id)\n    return e and e.alive and e.job and TensorCore.getJobGroup(e.job)==\"tanks\"\nend\nfunction s.line(x,z,h,actual)\n    if s.phase~=1 or s.fired or not x or not h or ttl(295.85)<60 then return end\n    if s.lx and (not actual or s.locked) then return end\n    s.lx,s.lz,s.fx,s.fz,s.locked=x,z,sin(h),cos(h),actual\n    local ms=ttl(295.85)\n    if s.draw.beam and danger:updateTimedRect(s.draw.beam,ms,100+x,0,100+z,100,10,h,0,false,true) then return end\n    remove(\"beam\")\n    s.draw.beam=danger:addTimedRect(ms,100+x,0,100+z,100,10,h,0,false,true)\nend\nlocal cw={25,30,20,35,15,40,45,50,55}\nlocal function edge()\n    local r=sqrt(s.sx^2+s.sz^2)\n    local nx,nz=s.sx/r,s.sz/r\n    -- LPDU five ticks clockwise. Avoid the locked 10y line if it crosses this point.\n    for i=1,#cw do\n        local a=cw[i]*pi/180\n        local x,z=19.25*(nx*cos(a)-nz*sin(a)),19.25*(nz*cos(a)+nx*sin(a))\n        local clear=not s.lx or math.abs((x-s.lx)*s.fz-(z-s.lz)*s.fx)>5.6\n        local dx,dz=x-s.sx,z-s.sz\n        local away=-(dx*nx+dz*nz)\n        if clear and away<0.65*sqrt(dx*dx+dz*dz) then\n            return guide(\"clockwise\",x,z)\n        end\n    end\n    noGoal()\nend\nlocal function take()\n    if not s.side then noTether(); return end\n    local primary,other=s.sources[s.side],s.sources[-s.side]\n    local first,second=owner(primary),owner(other)\n    local a,holder=primary,first\n    -- T1 takes north and T2 south. Initial holders are random in the\n    -- south stack. Touching the opposite tether there is not a swap.\n    if first==s.me and second~=s.me then\n        s.swapped,s.claimSince=nil,nil\n    elseif not s.swapped and first~=second and cotank(first) then\n        local now=TensorReactions_CurrentTimer\n        s.claimSince=s.claimSince or now\n        local _,z=offset(first)\n        -- Only flex for a sustained pickup heading out of the stack.\n        -- Hold that choice through further passes until we take our own.\n        if z and now-s.claimSince>=0.40 and\n           ((s.side==-1 and z<=-1) or (s.side==1 and z>=10)) then\n            s.swapped=true\n        end\n    else\n        s.claimSince=nil\n    end\n    if s.swapped then a,holder=other,second end\n    if not a or not holder then\n        s.src=nil\n        noTether()\n        return\n    end\n    s.src,s.sx,s.sz=a.id,a.x,a.z\n    local x,z=offset(holder)\n    if not x then noTether(); return end\n    trace(x,z)\n    local label=(a.side==-1 and \"N\" or \"S\")..(a.x>3 and \"E\" or a.x< -3 and \"W\" or \"\")\n    if holder==s.me then\n        a.wasMine=true\n        if first==second then\n            announce(\"BOTH TETHERS\")\n            noGoal()\n            return\n        end\n        edge()\n        if s.key==\"clockwise\" then announce((s.swapped and \"SWAP   \" or \"\")..label..\" HELD   CW\") end\n        return\n    end\n    local dx,dz=s.sx-x,s.sz-z\n    local d=sqrt(dx*dx+dz*dz)\n    if d<1 then noGoal(); return end\n    local u=math.min(0.5,4/d)\n    local tx,tz=x+u*dx,z+u*dz\n    -- Keep the intercept on the actual finite segment and inside the arena.\n    if tx*tx+tz*tz>19.3^2 then\n        u=math.max(0,math.min(u,-(x*dx+z*dz)/(d*d)))\n        tx,tz=x+u*dx,z+u*dz\n        if tx*tx+tz*tz>19.3^2 then noGoal();return end\n    end\n    guide(\"take\",tx,tz)\n    if a==primary and second==s.me then\n        announce((s.side==-1 and \"PASS S   TAKE \" or \"PASS N   TAKE \")..label)\n    else\n        announce((a.wasMine and \"RETAKE \" or a==other and \"SWAP   TAKE \" or \"TAKE \")..label)\n    end\nend\nlocal function shield(id)\n    local x,z=offset(id)\n    if not x then return end\n    local r=sqrt(x*x+z*z)\n    if r<12 or r>30 then return end\n    s.mx,s.mz,s.nx,s.nz=x,z,x/r,z/r\nend\nlocal function middle(key,untilTime)\n    local x,z=offset(s.me)\n    if not x or x*x+z*z<0.25 then x,z=0,1 end\n    if s.phase~=3 and s.key==key and s.draw.arrow then return end\n    aim(key,0,0,-x,-z,untilTime)\nend\nlocal function candidates()\n    local d1,d2,id1,id2=math.huge,math.huge\n    for _,e in pairs(TensorCore.getEntityGroupList(\"Party\") or {}) do\n        if e.alive and e.pos then\n            local d=(e.pos.x-100-s.mx)^2+(e.pos.z-100-s.mz)^2\n            if d<d1 then d2,id2,d1,id1=d1,id1,d,e.id\n            elseif d<d2 then d2,id2=d,e.id end\n        end\n    end\n    if id1 and id2 and id1==s.two and id2==s.one then return end\n    local ms=ttl(306.95)\n    if ms<50 then return end\n    for i=1,2 do\n        local k=i==1 and \"one\" or \"two\"\n        local id=id1\n        if i==2 then id=id2 end\n        if id~=s[k] then\n            remove(k); s[k]=id\n            if id then s.draw[k]=danger:addTimedCircleOnEnt(ms,id,5,0,false,true) end\n        end\n    end\nend\nfunction s.mark(id)\n    if s.phase>=4 or s.meteorDone or s.marks[id] or ttl(309.85)<60 then return end\n    s.marks[id]=true\n    -- Proximity damage has no hard safe edge. Mark the players, not a fictional radius.\n    s.draw[id]=flare:addTimedCircleOnEnt(ttl(309.85),id,0.95,0,false,true)\nend\n-- Flares can land on either tank. Beyond Defense alone decides who stays out.\nlocal stop=310.55\nlocal function choose(out)\n    if s.phase>=4 or (s.phase==3 and (not out or s.out)) then return end\n    s.phase,s.out,s.round=3,out,0\n    s.ax,s.az,s.call=nil,nil,nil\n    remove(\"arrow\");remove(\"one\");remove(\"two\");remove(\"stack\")\n    local ms=ttl(stop)\n    if ms>60 then\n        s.draw.stack=(out and danger or safe):addTimedCircle(ms,100,0,100,6,0,false,true)\n    end\nend\nlocal function struck()\n    return s.shieldID and TensorCore.hasBuff(s.me,2534,s.shieldID)\nend\nlocal function follow(me)\n    if not s.side then return end\n    if s.side==0 then\n        if not s.out then\n            middle(\"stack\",stop)\n        elseif not s.call and ttl(stop)>60 then\n            TensorCore.addAlertText(ttl(stop),\"HIT - STAY OUT\",0.60,3,false)\n            s.call=true\n        end\n        return\n    end\n    if not s.ax then\n        local pos=me.pos\n        local x,z\n        if pos then x,z=pos.x-100,pos.z-100 end\n        if not x or x*x+z*z<1 then\n            if not s.nx then return end\n            x,z=s.nx-s.side*s.nz,s.nz+s.side*s.nx\n        end\n        local r=sqrt(x*x+z*z)\n        s.ax,s.az=x/r,z/r\n        s.dx,s.dz=-s.side*s.az,s.side*s.ax\n    end\n    if not s.call then\n        local msg=s.out and \"OUT   GO AROUND\" or \"IN   STACK MID\"\n        if s.marks[s.me] then msg=\"METEOR   \"..msg end\n        local ms=math.min(2400,ttl(stop))\n        if ms>70 then TensorCore.addAlertText(ms,msg,0.58,s.out and 3 or 1,false);s.call=true end\n    end\n    local ax,az,dx,dz=s.ax,s.az,s.dx,s.dz\n    if not s.out then\n        aim(\"stack\",0,0,-ax,-az,stop)\n        return\n    end\n    -- Fixed ground waypoints follow an arc. Cut neither through the pile\n    -- nor back across it when the player rounds the far side.\n    local pos=me.pos\n    if not pos then return end\n    local x,z=pos.x-100,pos.z-100\n    local across,along=x*dx+z*dz,x*ax+z*az\n    -- If already rounding the other way, never send the player through mid.\n    if s.round==0 and across < -3 and along>-3.1 then\n        dx,dz,across=-dx,-dz,-across\n        s.dx,s.dz=dx,dz\n    end\n    if along<=-3.1 then s.round=2\n    elseif s.round==0 and across>=6.5 and along<=5.4 then s.round=1 end\n    if s.round==2 then\n        aim(\"around\",-8.5*ax,-8.5*az,-7.8*dx-4.6*ax,-7.8*dz-4.6*az,stop)\n    elseif s.round==1 then\n        aim(\"past\",7.8*dx-3.9*ax,7.8*dz-3.9*az,0.2*dx-8.25*ax,0.2*dz-8.25*az,stop)\n    elseif x*x+z*z<6.75^2 then\n        local r=sqrt(x*x+z*z)\n        if r>1 then ax,az=x/r,z/r end\n        aim(\"out\",8.6*ax,8.6*az,ax,az,stop)\n    else\n        aim(\"outside\",7.6*dx+4.35*ax,7.6*dz+4.35*az,7.6*dx-3.35*ax,7.6*dz-3.35*az,stop)\n    end\nend\nfunction s.tick()\n    local t=TensorReactions_CurrentTimer\n    if s.phase==4 then return end\n    local me=TensorCore.mGetPlayer()\n    if not me or me.id~=s.me or not me.alive or not me.incombat or me.localmapid~=1122 or t>=stop then\n        s.clear(); return\n    end\n    s.side=s.side or role()\n    if s.phase==1 then\n        if s.side~=0 and s.count>=2 and not s.fired and t<296.1 and not s.jump then\n            noTether()\n            return\n        end\n        if (s.fired and s.count>=2) or t>=296.1 or s.jump then\n            noTether();remove(\"beam\");s.phase=2\n        elseif t<295.85 then\n            if s.side==0 and s.lx then\n                -- Do not send the party into a locked Sagittarius line crossing center.\n                if s.locked and math.abs(s.lx*s.fz-s.lz*s.fx)>5.6 then\n                    middle(\"in\",295.85)\n                else remove(\"arrow\") end\n            elseif s.side and s.side~=0 and (s.sources[-1] or s.sources[1]) then take()\n            elseif t<288 and not s.lx then aim(\"south\",0,7.8,0,1,288)\n            else remove(\"arrow\") end\n            return\n        else noTether();return end\n    end\n    -- A shield can absorb all damage. Twice-come Ruin still identifies the hit.\n    -- Stop checking before Pile Pitch applies the identical status to the stack.\n    if s.jump and s.shieldID and not s.out and t>=306.35 and t<309.55 then\n        if struck() then\n            choose(true)\n        elseif s.phase==2 and t>=307.35 then\n            -- Missing cast list: wait for confirmed Ruin from this same shield.\n            for _,e in pairs(TensorCore.getEntityGroupList(\"Party\") or {}) do\n                if e.id~=s.me and TensorCore.hasBuff(e.id,2534,s.shieldID) then\n                    choose(false)\n                    break\n                end\n            end\n        end\n    end\n    if s.phase==2 then\n        if s.shieldID and not s.nx then shield(s.shieldID) end\n        if s.side==0 then\n            middle(\"party\",306.82)\n            if s.jump and s.nx then candidates() end\n            return\n        end\n        if not s.nx or not s.side or t>=306.82 then return end\n        -- MT on the left looking out at the shield, OT on the right.\n        local x,z=5.45*(s.nx-s.side*s.nz),5.45*(s.nz+s.side*s.nx)\n        aim(\"bait\",x,z,x,z,306.82)\n        if s.jump then candidates() end\n    elseif s.phase==3 then\n        follow(me)\n    end\nend\nfunction s.channel(e)\n    local id,k=e.entityID,e.spellID\n    if s.phase>2 then return end\n    if k==31540 or k==31541 then s.source(id)\n    elseif k==31539 then\n        local x,z,h=offset(id)\n        s.line(x,z,h,false)\n    elseif k==32369 or k==31527 then\n        if k==31527 then s.jump=true;s.nx=nil end\n        s.shieldID=id\n        shield(id)\n    end\n    s.tick()\nend\nfunction s.resolve(e)\n    local k=e.spellID\n    if s.phase==4 then return end\n    if k==31529 then s.clear();return end\n    if k==31538 then\n        s.meteorDone=true\n        for id in pairs(s.marks) do remove(id) end\n        return\n    end\n    if k==31539 then s.fired=true;remove(\"beam\")\n    elseif k==31540 or k==31541 or k==32629 then\n        if not s.blades[e.entityID] then s.blades[e.entityID]=true;s.count=s.count+1 end\n    elseif k==31528 then\n        s.jump,s.shieldID=true,e.entityID\n        local hit=e.targetID==s.me\n        local known=hit\n        for _,id in ipairs(e.hitTargets or {}) do\n            if id==s.me then hit=true end\n            if id>0 and id~=3758096384 then known=true end\n        end\n        if hit or (TensorReactions_CurrentTimer<309.55 and struck()) then choose(true)\n        elseif known then choose(false) end\n    end\n    s.tick()\nend\ns.tick()",
							name = "LPDU party and tank routes",
							uuid = "e4e7c517-7a81-58b4-ab46-1dc93839cc98",
							version = 2.2,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "Kaptin TOP/P2",
				loop = true,
				mechanicTime = 282.4,
				name = "Limitless - LPDU party and tank routes",
				throttleTime = 130,
				timeRange = true,
				timelineIndex = 48,
				timerEndOffset = 28.2,
				timerStartOffset = -5.1,
				uuid = "c0341854-4f1f-81a2-aef4-340ef332b86f",
				version = 2.1,
			},
		},
	},
	[52] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "Kaptin TOP",
				uuid = "e0b5195c-f5ab-1ea0-9a99-551ff58d2a2a",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "Kaptin TOP",
				name = "P2",
				uuid = "f066d448-7718-b87e-889a-fcd53c9c1388",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "self.used=true\nlocal s=data.kptDrawLimit\nif not s or s.phase==4 then return end\ns.channel(eventArgs)",
							conditions = 
							{
								
								{
									"e11cb28c-f2b9-756b-8701-e9f38e255c7c",
									true,
								},
							},
							name = "Read tethers, line and shield",
							uuid = "ad590c6c-e6d3-8eb3-b62d-2ee78711b9a6",
							version = 2.2,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							name = "Blades, Sagittarius, shield, jump",
							spellIDList = 
							{
								31540,
								31541,
								31539,
								32369,
								31527,
							},
							uuid = "e11cb28c-f2b9-756b-8701-e9f38e255c7c",
							version = 5,
						},
					},
				},
				displayPath = "Kaptin TOP/P2",
				eventType = 3,
				loop = true,
				mechanicTime = 295.6,
				name = "Limitless - Read tethers, line and shield",
				timeRange = true,
				timelineIndex = 52,
				timerEndOffset = 9.4,
				timerStartOffset = -10.6,
				uuid = "3ba55b91-72cc-c9c6-acf4-04c3e3f602f9",
				version = 2.1,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "self.used=true\nlocal s=data.kptDrawLimit\nif not s or s.phase==4 then return end\ns.source(eventArgs.sourceEntityID,eventArgs.newTargetID)\ns.tick()",
							conditions = 
							{
								
								{
									"ef17bcf1-309d-df70-963f-9cdfec2bb2cf",
									true,
								},
							},
							name = "Track tether pickup",
							uuid = "ae973be4-1f1a-c200-a0c9-9ee80e2f3411",
							version = 2.2,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							comparator = 3,
							dequeueIfLuaFalse = true,
							eventArgType = 5,
							eventIntValue = 84,
							name = "Bladedance tether",
							uuid = "ef17bcf1-309d-df70-963f-9cdfec2bb2cf",
							version = 5,
						},
					},
				},
				displayPath = "Kaptin TOP/P2",
				eventType = 15,
				loop = true,
				mechanicTime = 295.6,
				name = "Limitless - Track tether pickup",
				timeRange = true,
				timelineIndex = 52,
				timerEndOffset = 0.4,
				timerStartOffset = -10.6,
				uuid = "2c488d33-cfb7-c4bd-b0d8-877882d2ab50",
				version = 2.1,
			},
		},
	},
	[53] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "Kaptin TOP",
				uuid = "ab880460-d424-d6cd-a613-f967c9d1102f",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "Kaptin TOP",
				name = "P2",
				uuid = "5c721052-a0b2-9f04-8234-37990f22c15f",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "self.used=true\nlocal s=data.kptDrawLimit\nif not s or s.phase==4 then return end\nlocal e=eventArgs\ns.line(e.x-100,e.z-100,e.heading,true)\ns.tick()",
							conditions = 
							{
								
								{
									"7ba72c95-e35c-c32c-a139-3b0fd1695483",
									true,
								},
							},
							name = "Lock Sagittarius lane",
							uuid = "49f872a0-cfb1-d892-84cd-c8e6f4b8760c",
							version = 2.2,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "return eventArgs.aoeID==31539",
							dequeueIfLuaFalse = true,
							name = "Sagittarius",
							uuid = "7ba72c95-e35c-c32c-a139-3b0fd1695483",
							version = 5,
						},
					},
				},
				displayPath = "Kaptin TOP/P2",
				eventType = 18,
				loop = true,
				mechanicTime = 295.7,
				name = "Limitless - Lock Sagittarius lane",
				timeRange = true,
				timelineIndex = 53,
				timerEndOffset = 0.3,
				timerStartOffset = -10.7,
				uuid = "58124e4b-bbee-336c-b86e-8cfc71bd9475",
				version = 2.1,
			},
		},
	},
	[54] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "Kaptin TOP",
				uuid = "454f2d61-f8fb-8a89-aef7-9ff89bfda7db",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "Kaptin TOP",
				name = "P2",
				uuid = "bf1dee1a-46fa-d59a-860e-1196d5668165",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "self.used=true\nlocal s=data.kptDrawLimit\nif not s or s.phase==4 then return end\ns.resolve(eventArgs)",
							conditions = 
							{
								
								{
									"54b6d29c-b312-aebe-ae70-93d93b9b2c10",
									true,
								},
							},
							name = "Resolve baits and Pile Pitch",
							uuid = "c6ca30ad-a937-932e-b031-457089dedec0",
							version = 2.2,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							name = "Blades, line, jump, Meteor, stack",
							spellIDList = 
							{
								31539,
								31540,
								31541,
								32629,
								31528,
								31538,
								31529,
							},
							uuid = "54b6d29c-b312-aebe-ae70-93d93b9b2c10",
							version = 5,
						},
					},
				},
				displayPath = "Kaptin TOP/P2",
				eventType = 2,
				loop = true,
				mechanicTime = 306.7,
				name = "Limitless - Resolve baits and Pile Pitch",
				timeRange = true,
				timelineIndex = 54,
				timerEndOffset = 4.3,
				timerStartOffset = -13.7,
				uuid = "a17c681e-5790-1ba3-bf89-12aa66e6fb73",
				version = 2.1,
			},
		},
	},
	[55] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "Kaptin TOP",
				uuid = "5fc1b332-4603-abbe-bfc3-e2448594f896",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "Kaptin TOP",
				name = "P2",
				uuid = "348efe0e-709a-6600-9ec0-bfc9302ef574",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "self.used=true\nlocal s=data.kptDrawLimit\nif not s or s.phase==4 then return end\ns.mark(eventArgs.entityID)",
							conditions = 
							{
								
								{
									"b78187c8-c477-ed5d-9801-c1e40b1538ef",
									true,
								},
							},
							name = "Mark Meteor players",
							uuid = "171fda94-8826-d1f7-a7e8-f3e875b120c6",
							version = 2.2,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgType = 2,
							eventMarkerID = 346,
							name = "Meteor flare",
							uuid = "b78187c8-c477-ed5d-9801-c1e40b1538ef",
							version = 5,
						},
					},
				},
				displayPath = "Kaptin TOP/P2",
				eventType = 4,
				loop = true,
				mechanicTime = 309.7,
				name = "Limitless - Mark Meteor players",
				timeRange = true,
				timelineIndex = 55,
				timerStartOffset = -12.7,
				uuid = "ae87fa33-4eaa-14dd-9cab-0d647c0ac5cc",
				version = 2.1,
			},
		},
	},
	[62] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "Kaptin TOP",
				uuid = "5b52e61b-0aba-d6a7-990a-5e03ade69f55",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "Kaptin TOP",
				name = "P3",
				uuid = "bc272867-2525-8bbf-b21c-24b54049d4c5",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "self.used=true\nif data.kptTrans then data.kptTrans.tick(); return end\nif not Argus or not Argus2 then return end\nlocal p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=1122 then return end\nlocal s={me=p.id,draw={}}\ndata.kptTrans=s\nlocal slots={\"R1\",\"M1\",\"T1\",\"H1\",\"H2\",\"T2\",\"M2\",\"R2\"}\nlocal flag=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nlocal red=TensorCore.getCachedDrawer(0xFF0000FF,0xFF0000FF,0xFF0000FF,0xFFFFFFFF,2)\nlocal danger=TensorCore.getCachedDrawer(0x050000FF,0x050000FF,0x050000FF,0x7F2020FF,1)\nlocal function erase(k)\n    if s.draw[k] then Argus.deleteTimedShape(s.draw[k]); s.draw[k]=nil end\nend\nfunction s.clear()\n    for k in pairs(s.draw) do erase(k) end\n    s.done=true\nend\n-- A single missing player read must not permanently stop the mechanic.\nlocal function active()\n    local me=TensorCore.mGetPlayer()\n    if not me then return end\n    if me.id~=s.me or not me.alive or me.localmapid~=1122 then s.clear(); return end\n    return me\nend\n-- First show the lineup. Re-read all slots when the debuffs arrive, then lock.\nlocal function roster(t)\n    local r=AnyoneCore and AnyoneCore.Roster\n    if not r or not r.idOf then return end\n    local slot=r.mySlot and r.mySlot()\n    if slot then\n        for i,name in ipairs(slots) do if name==slot then s.line=i; break end end\n    end\n    if t<408 and s.line then return end\n    local ids,seen={},{}\n    for i,name in ipairs(slots) do\n        local id=r.idOf(name)\n        if type(id)~=\"number\" or id<=0 or id==3758096384 or seen[id] then return end\n        ids[i],seen[id]=id,i\n    end\n    if not seen[s.me] or (s.line and seen[s.me]~=s.line) then return end\n    s.ids,s.line,s.observedLine=ids,seen[s.me],nil\n    return true\nend\nlocal xLine={-9,-6.5,-4,-1.5,1.5,4,6.5,9}\n-- Recover the observed west-to-east lineup only at the debuff snapshot.\n-- Require eight distinct living players, the LPDU role pattern and agreement\n-- with every available roster slot. Never use party order or head markers.\nlocal types={\"ranged\",\"meleeDPS\",\"tanks\",\"healers\",\"healers\",\"tanks\",\"meleeDPS\",\"ranged\"}\n-- The duty recorder can return only self for Party in TOP. Require a full\n-- eight-player arena before supplementing it with other player entities.\nlocal function team(me)\n    local party=TensorCore.getEntityGroupList(\"Party\") or {}\n    local list,n={},0\n    local function add(e)\n        if e and e.id and e.id>0 and e.id~=3758096384 and not list[e.id] then\n            list[e.id]=e\n            n=n+1\n        end\n    end\n    for _,e in pairs(party) do add(e) end\n    add(me)\n    if n==8 then return list end\n    if n>8 or not me or me.localmapid~=1122 or not TensorCore.entityList then return party end\n    for _,e in pairs(TensorCore.entityList(\"type=1\") or {}) do\n        if e.type==1 and e.job and e.job>0 then add(e) end\n    end\n    return n==8 and list or party\nend\nlocal function lineup(t)\n    if t<408.4 or t>411.1 or not s.line then return end\n    -- The roster, the line and the six status callbacks can settle on different frames.\n    local r=AnyoneCore and AnyoneCore.Roster\n    if not r or not r.idOf then return end\n    if s.observedLine and t-s.observedLine<=1 then\n        local agrees=true\n        for i,k in ipairs(slots) do\n            local known=r.idOf(k)\n            if known and known~=s.ids[i] then agrees=false; break end\n        end\n        if agrees then return true end\n    end\n    local line,seen={},{}\n    for _,e in pairs(team(TensorCore.mGetPlayer())) do\n        local pos=e.alive and e.pos\n        if not pos or not e.id or e.id<=0 or seen[e.id] or not e.job or\n            not pos.x or not pos.z or pos.z<109 or pos.z>118 then return end\n        seen[e.id]=true\n        line[#line+1]={id=e.id,x=pos.x-100,job=e.job}\n    end\n    if #line~=8 then return end\n    table.sort(line,function(a,b) return a.x<b.x end)\n    if line[s.line].id~=s.me then return end\n    local ids={}\n    for i,e in ipairs(line) do\n        if math.abs(e.x-xLine[i])>2.6 or (i>1 and e.x-line[i-1].x<0.7) then return end\n        local id=r.idOf(slots[i])\n        if id and id~=e.id then return end\n        local role=TensorCore.getJobGroup(e.job)\n        if role==\"physicalRangedDPS\" or role==\"magicalRangedDPS\" then role=\"ranged\" end\n        if role~=types[i] then return end\n        ids[i]=e.id\n    end\n    s.ids,s.observedLine=ids,t\n    return true\nend\nlocal spread={-90,-150,150,90}\nlocal names={[-90]=\"W\",[-150]=\"SW\",[150]=\"SE\",[90]=\"E\",[-30]=\"NW\",[30]=\"NE\"}\n-- The white outline stays on the LPDU spot even when the player is on it.\nlocal outline=TensorCore.getCachedDrawer(0x0CFFFFFF,0x0CFFFFFF,0x0CFFFFFF,0xFFFFFFFF,2.4)\nlocal arrived=TensorCore.getCachedDrawer(0x9940FF40,0x9940FF40,0x9940FF40,0xFFFFFFFF,3.2)\nlocal function hide()\n    erase(\"arrow\")\n    erase(\"tip\")\n    s.key,s.held=nil,nil\nend\nlocal function aim(k,x,z,untilT,dx,dz,label)\n    local t=TensorReactions_CurrentTimer\n    local ms=math.floor((untilT-t)*1000)\n    if ms<40 or not red then hide(); return end\n    -- Follow each timeline tick. Skip duplicate hand callbacks, never a new cue.\n    local same=s.key==k and s.x==x and s.z==z and s.label==label\n    if same and (s.held or s.draw.arrow) and s.draw.tip and t<s.refresh then return end\n    -- Span the whole move from the player's feet. Fall back to the original\n    -- short pointer only if this tick has no usable position.\n    local live=s.px and s.pz and s.px*s.px+s.pz*s.pz<=20.3^2\n    if live then dx,dz=x-s.px,z-s.pz else dx,dz=dx or x,dz or z end\n    local d=math.sqrt(dx*dx+dz*dz)\n    -- Do not spin a tiny arrow under a stationary player. Resume once they\n    -- leave the ring. A new spot always takes effect immediately.\n    local held=live and d<=(s.held and s.x==x and s.z==z and 0.62 or 0.48) or false\n    if held~=s.held then erase(\"tip\"); s.held=held end\n    if held then\n        erase(\"arrow\")\n    else\n        if d<0.01 then hide(); return end\n        dx,dz=dx/d,dz/d\n        local dot=x*dx+z*dz\n        local length=math.min(live and d or 7,dot+math.sqrt(math.max(0,dot*dot+19.6^2-x*x-z*z)))\n        local head=math.min(3,length*0.49)\n        local shaftWidth,headWidth=1,3\n        if k==\"inner1\" then shaftWidth,headWidth=1.30,3.60 end\n        shaftWidth,headWidth=math.min(shaftWidth,length*0.34),math.min(headWidth,length*0.92)\n        local bx,bz=100+x-length*dx,100+z-length*dz\n        local h=TensorCore.getHeadingToTarget2(bx,0,bz,100+x,0,100+z)\n        if s.draw.arrow and not red:updateTimedArrow(s.draw.arrow,ms,bx,0,bz,h,length-head,shaftWidth,head,headWidth,0,false,flag) then erase(\"arrow\") end\n        if not s.draw.arrow then s.draw.arrow=red:addTimedArrow(ms,bx,0,bz,h,length-head,shaftWidth,head,headWidth,0,false,flag) end\n    end\n    local ring=held and arrived or outline\n    if ring then\n        if s.draw.tip and not ring:updateTimedCircle(s.draw.tip,ms,100+x,0,100+z,0.62,0,false,true,flag) then erase(\"tip\") end\n        if not s.draw.tip then s.draw.tip=ring:addTimedCircle(ms,100+x,0,100+z,0.62,0,false,true,flag) end\n    end\n    s.key,s.x,s.z,s.refresh=k,x,z,t+0.15\n    if label and label~=s.label then\n        s.label=label\n        local hold=k==\"step\" and 950 or k==\"inner1\" and 1840 or 1380\n        -- Expire the text ahead of the next pulse. Only an observed hit moves the arrow.\n        if k==\"edge1\" then\n            hold=math.min(hold,math.floor(((s.wave==2 and 418.10 or 416.10)-t)*1000))\n        elseif k==\"hand1\" then\n            hold=math.min(hold,math.floor(((s.wave>=6 and 426.26 or 424.16)-t)*1000))\n        elseif k==\"inner1\" then\n            hold=math.min(hold,math.floor((420.20-t)*1000))\n        end\n        if hold>=100 then TensorCore.addAlertText(math.min(ms,hold),s.slot..\"  \"..names[s.deg]..\"  \"..label,0.54,2,false) end\n    end\nend\nlocal green=TensorCore.getCachedDrawer(0x1840FF40,0x1840FF40,0x1840FF40,0xBD40FF40,1)\n-- LPDU west-to-east. Count each status independently, never use signs.\nlocal function setSlot(kind,rank)\n    s.kind,s.rank=kind,rank\n    s.deg=kind==1 and spread[rank] or (rank==1 and -30 or 30)\n    s.slot=(kind==1 and \"SPREAD \" or kind==2 and \"STACK \" or \"JOIN \")..rank\n    local a=s.deg*math.pi/180\n    s.nx,s.nz=math.sin(a),-math.cos(a)\nend\nlocal function readSnipers()\n    local spreads,stacks,empty=0,0,0\n    local kind,rank\n    local blasts={}\n    for i=1,8 do\n        local id=s.ids[i]\n        if id~=s.me and not TensorCore.mGetEntity(id) then return end\n        local a,b=TensorCore.hasBuff(id,3425),TensorCore.hasBuff(id,3426)\n        if a and b then return end\n        if a then\n            spreads=spreads+1\n            blasts[id]=0\n            if id==s.me then kind,rank=1,spreads end\n        elseif b then\n            stacks=stacks+1\n            blasts[id]=stacks\n            if id==s.me then kind,rank=2,stacks end\n        else\n            empty=empty+1\n            if id==s.me then kind,rank=3,empty end\n        end\n    end\n    if spreads==4 and stacks==2 and empty==2 and rank then\n        s.blasts=blasts\n        setSlot(kind,rank)\n    end\nend\n-- Each set occupies alternating spokes of the six-arm pattern. Validate\n-- positions before recovering a missed third channel from two distinct arms.\ns.hands={{},{}}\ns.seen={0,0}\ns.wave=0\nlocal cos,sin,pi=math.cos,math.sin,math.pi\nlocal function rememberHand(n,id)\n    if s.done or not id then return end\n    local e=TensorCore.mGetEntity(id)\n    local p=e and e.pos\n    if not p then return end\n    local x,z=p.x-100,p.z-100\n    for j=0,5 do\n        local a=j*pi/3\n        if (x-14*sin(a))^2+(z+14*cos(a))^2<0.7^2 then\n            local parity=(j+n-1)%2\n            if s.hands[n][j] or (s.layout and s.layout~=parity) then return end\n            s.hands[n][j]=parity\n            local count=0\n            for _,k in pairs(s.hands[n]) do if k==parity then count=count+1 end end\n            if count>=2 then s.layout=parity; s.seen[n]=count end\n            return\n        end\n    end\nend\nfunction s.hand(id,spawn,duration)\n    if s.done then return end\n    local t=TensorReactions_CurrentTimer\n    -- Visible waves arrive at 412.3 and 415.3. Cast channels are a late backup.\n    local n=spawn and (t<414 and 1 or 2) or (t<425.9 and 1 or 2)\n    rememberHand(n,id)\n    if not spawn and id and duration and duration>0 and not s.draw[id] and danger then\n        local e=TensorCore.mGetEntity(id)\n        local pos=e and e.pos\n        if pos and pos.x and pos.z then\n            local d=(pos.x-100)^2+(pos.z-100)^2\n            if d>=9^2 and d<=24^2 then\n                s.draw[id]=danger:addTimedCircle(math.max(1,math.floor(duration*1000)),pos.x,0,pos.z,11,0,false,true)\n            end\n        end\n    end\n    if s.seen[n]>=2 then s.tick() end\nend\nlocal function goal(radius,n)\n    if not s.layout then return end\n    -- Move away from the adjacent attacking arm, inside this slot's sector.\n    local a=s.deg*pi/180\n    local parity=(s.layout+n-1)%2\n    local nearest,dist\n    for j=parity,5,2 do\n        local b=j*pi/3\n        local x,z=14*sin(b),-14*cos(b)\n        local d=(radius*s.nx-x)^2+(radius*s.nz-z)^2\n        if not dist or d<dist then nearest,dist={x,z},d end\n    end\n    local sign=(s.nx*nearest[2]-s.nz*nearest[1])>0 and -1 or 1\n    for i=0,20 do\n        local b=a+sign*i*pi/180\n        local x,z=radius*sin(b),-radius*cos(b)\n        if (x-nearest[1])^2+(z-nearest[2])^2>=11.95^2 then return x,z end\n    end\nend\n-- Spell identifies the ring. The clock distinguishes repeats and expires\n-- old cues only. A timer alone must never send the player into the next hit.\nlocal expected={414.3,416.4,418.4,420.4,422.4,424.5,426.6,428.7}\nfunction s.hit(spell,id)\n    spell=tonumber(spell)\n    if s.done or not spell then return end\n    local t=TensorReactions_CurrentTimer\n    if spell==31566 then\n        if t>=427.8 and t<430.2 then s.clear(); return end\n        if t<425.4 or t>=427.8 then return end\n        -- All three arms hit together. Also recover positions if a channel was missed.\n        rememberHand(1,id)\n        s.blow=true\n    else\n        local n=spell-31566\n        if n<1 or n>4 then return end\n        if t>=421.4 then n=n+4 end\n        if n<=s.wave or math.abs(t-expected[n])>1.3 then return end\n        s.wave=n\n    end\n    s.tick()\nend\n-- Keep only the next expanding hit visible.\nlocal wave={{409.3,414.3,0},{414.3,416.4,6},{416.4,418.4,12},{418.4,420.4,18},\n            {420.4,422.4,0},{422.4,424.5,6},{424.5,426.6,12},{426.6,428.7,18}}\nlocal function drawWaves(t)\n    if not danger or t<409.3 or t>=428.7 then return end\n    if not s.draw.pool then s.draw.pool=danger:addTimedCircle(math.max(1,math.floor(1000*(428.7-t))),100,0,100,6,0,false,true) end\n    for i=1,8 do\n        local w=wave[i]\n        if t>=w[1] and t<w[2] then\n            if i~=s.ringIndex then\n                erase(\"ring\")\n                s.ringIndex=i\n                if w[3]>0 then s.draw.ring=danger:addTimedDonut(math.max(1,math.floor(1000*(w[2]-t))),100,0,100,w[3],w[3]+6,0,false,true) end\n            end\n            return\n        end\n    end\nend\nfunction s.tick()\n    if s.done then return end\n    local t=TensorReactions_CurrentTimer\n    if t>=429.3 then s.clear(); return end\n    local me=active()\n    if not me then return end\n    drawWaves(t)\n    local pos=me.pos\n    s.px,s.pz=pos and pos.x and pos.x-100,pos and pos.z and pos.z-100\n    if not s.kind then\n        local ready=roster(t) or lineup(t)\n        if ready and t>=408 and t<419 then readSnipers() end\n        if not s.kind then\n            if s.line and t<411 then aim(\"line\",xLine[s.line],12,411.25)\n            else hide() end\n            return\n        end\n    end\n    if t<410.45 then\n        local z=s.kind==1 and 14 or (s.kind==2 and 10 or 12)\n        local step=s.kind==1 and \"BACK\" or (s.kind==2 and \"FORWARD\" or \"STAY + JUMP\")\n        aim(\"step\",xLine[s.line],z,411.25,0,s.kind==2 and -1 or 1,step)\n        return\n    end\n    if s.wave>=5 and not s.circles then\n        s.circles=true\n        for id,rank in pairs(s.blasts) do\n            local mine=s.kind~=1 and rank==s.rank\n            local ms=math.floor(1000*(428.45-t))\n            local drawer=mine and green or danger\n            local e=TensorCore.mGetEntity(id)\n            if id~=s.me and ms>0 and drawer and e and e.alive then\n                s.draw[\"hit\"..id]=drawer:addTimedCircleOnEnt(ms,id,6,0,false,true)\n            end\n        end\n    end\n    local nx,nz=s.nx,s.nz\n    -- Keep both edge holds on the same side of the first arm. For the\n    -- fourth wave step into the third ring without crossing its centreline.\n    if s.layout and not s.firstX then\n        s.firstX,s.firstZ=goal(19,1)\n        s.inX,s.inZ=goal(16.8,1)\n        s.lastX,s.lastZ=goal(16.8,2)\n    end\n    if s.wave<3 then\n        -- First set: stay beyond the third ring until its hit. A direct\n        -- diagonal from the south lineup to a northern pair cuts the puddle.\n        if s.kind~=1 and not s.rounded then\n            local sign=nx<0 and -1 or 1\n            if pos and pos.x and pos.z then\n                local x,z=sign*(pos.x-100),pos.z-100\n                if (x>=13.9 and z<=4) or z<=0 or s.wave>=2 then\n                    s.rounded=true\n                else\n                    aim(\"round\",sign*14.5,2.4,418.95,sign*14.5-xLine[s.line],-9.6,\"GO AROUND\")\n                    return\n                end\n            end\n        end\n        aim(\"edge1\",s.firstX or 19*nx,s.firstZ or 19*nz,419.2,nx,nz,s.wave==2 and \"HOLD EDGE\" or \"EDGE\")\n    elseif s.wave==3 then\n        aim(\"inner1\",s.inX or 15*nx,s.inZ or 15*nz,421.2,-nx,-nz,\"STEP IN\")\n    elseif s.wave<7 or not s.blow then\n        if t>=427.25 then hide(); return end\n        if not s.firstX then\n            -- Missing arm data: no guessed position when the fists are armed.\n            if t<423.8 then aim(\"rim\",19*nx,19*nz,423.85,nx,nz,\"BACK OUT\")\n            else hide() end\n            return\n        end\n        aim(\"hand1\",s.firstX,s.firstZ,427.25,nx,nz,s.wave>=6 and \"HOLD FOR HIT\" or \"OUT + HOLD\")\n    else\n        -- Cross into the just-exploded side only after both snapshots.\n        if not s.lastX then hide(); return end\n        local dx,dz=s.lastX-s.firstX,s.lastZ-s.firstZ\n        aim(\"hand2\",s.lastX,s.lastZ,429.3,dx,dz,s.kind==1 and \"IN + SPREAD\" or \"IN + STACK\")\n    end\nend\n\ns.tick()",
							name = "Transition - LPDU lineup, sniper and dodges",
							uuid = "698c2a21-5bae-6589-a81f-a1dde075143a",
							version = 2.2,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "Kaptin TOP/P3",
				loop = true,
				mechanicTime = 414.3,
				name = "Transition - LPDU lineup, sniper and dodges",
				throttleTime = 100,
				timeRange = true,
				timelineIndex = 62,
				timerEndOffset = 15.2,
				timerStartOffset = -11,
				uuid = "436b9cdf-80a0-0874-afa2-fa64fa7d7bbf",
				version = 2.1,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "self.used=true\nlocal old=eventArgs.oldData\nif old and old.kptTrans then old.kptTrans.clear() end\nif old and old.kptMon then old.kptMon.clear() end",
							name = "Transition and monitors - Clear on wipe",
							uuid = "e65629bf-177d-0cd8-92ce-a185c0027d07",
							version = 2.2,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "Kaptin TOP/P3",
				eventType = 9,
				loop = true,
				mechanicTime = 414.3,
				name = "Transition and monitors - Clear on wipe",
				timeRange = true,
				timelineIndex = 62,
				timerEndOffset = 158.5,
				timerStartOffset = -414.3,
				uuid = "ae55a103-4933-4b87-82c8-2d0ec6b4cd8d",
				version = 2.1,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "self.used=true\nlocal s=data.kptTrans\nif s and s.hit then s.hit(eventArgs.spellID,eventArgs.entityID) end",
							conditions = 
							{
								
								{
									"e8fb6f8d-66f3-3731-a121-9315bfff3cbb",
									true,
								},
							},
							name = "Advance transition",
							uuid = "fb34af66-cbd8-2ef4-8fd3-bea676b1b520",
							version = 2.2,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							name = "Wave or arm hit",
							spellIDList = 
							{
								31567,
								31568,
								31569,
								31570,
								31566,
							},
							uuid = "e8fb6f8d-66f3-3731-a121-9315bfff3cbb",
							version = 5,
						},
					},
				},
				displayPath = "Kaptin TOP/P3",
				eventType = 2,
				loop = true,
				mechanicTime = 414.3,
				name = "Transition - Wave and arm hits",
				timeRange = true,
				timelineIndex = 62,
				timerEndOffset = 15.9,
				timerStartOffset = -2.3,
				uuid = "29e242b5-e323-5d84-a07f-f0534b4fcda8",
				version = 2.1,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "self.used=true\nlocal c=eventArgs.entityContentID\nif c~=7637 and c~=7638 then return end\nlocal s=data.kptTrans\nif s and s.hand then s.hand(eventArgs.entityID,true) end",
							conditions = 
							{
								
								{
									"9c2750f9-193d-9317-8e47-29f7a71342b9",
									true,
								},
							},
							name = "Read arm spawn order",
							uuid = "c3820f3e-62a2-74bd-9e8f-f912bb13a5ad",
							version = 2.2,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgType = 3,
							name = "Became visible",
							uuid = "9c2750f9-193d-9317-8e47-29f7a71342b9",
							version = 5,
						},
					},
				},
				displayPath = "Kaptin TOP/P3",
				eventType = 22,
				loop = true,
				mechanicTime = 414.3,
				name = "Transition - Read first and second fists",
				timeRange = true,
				timelineIndex = 62,
				timerEndOffset = 2.9,
				timerStartOffset = -3.3,
				uuid = "10a3f3d9-8f6f-4e76-9d68-0da937bf30ba",
				version = 2.1,
			},
		},
	},
	[68] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "Kaptin TOP",
				uuid = "6d0327b8-436e-91d1-9a24-a3e63128aebd",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "Kaptin TOP",
				name = "P3",
				uuid = "669eec6b-6142-4486-b761-827620ca972a",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "self.used=true\nlocal s=data.kptTrans\nif s and s.hand then s.hand(eventArgs.entityID,false,eventArgs.channelTimeMax or 2) end",
							conditions = 
							{
								
								{
									"137b435d-7cc4-030e-862d-66966c5f87ba",
									true,
								},
							},
							name = "Transition - Colossal Blow",
							uuid = "7ae682ae-9edb-1c68-b50f-7c04be5aa6dc",
							version = 2.2,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							name = "Transition - Colossal Blow",
							spellIDList = 
							{
								31566,
							},
							uuid = "137b435d-7cc4-030e-862d-66966c5f87ba",
							version = 5,
						},
					},
				},
				displayPath = "Kaptin TOP/P3",
				eventType = 3,
				loop = true,
				mechanicTime = 426.4,
				name = "Transition - Colossal Blow",
				timeRange = true,
				timelineIndex = 68,
				timerEndOffset = 2.4,
				timerStartOffset = -4.5,
				uuid = "c7689bb8-259d-c6f6-89e0-f6c1e875cd5e",
				version = 2.1,
			},
		},
	},
	[76] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "Kaptin TOP",
				uuid = "61114021-4473-311e-b1f1-d43086f0fd2f",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "Kaptin TOP",
				name = "P3",
				uuid = "79766747-da5c-f0a7-9245-5da14193e524",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "self.used=true\nlocal player=TensorCore.mGetPlayer()\nif not player or not player.alive or player.localmapid~=1122 then return end\nlocal s={me=player.id, red=31583, blue=31584, windows={464.4,485.4,506.5,527.8},\n    arrow={},tip={},ring={},untilCue=0}\nif data.kptHW then data.kptHW.clear() end\ndata.kptHW=s\nlocal get=TensorCore.mGetEntity\nlocal has=TensorCore.hasBuff\nlocal sqrt,abs=math.sqrt,math.abs\nlocal function erase(a)\n    if a.uuid then Argus.deleteTimedShape(a.uuid) end\n    a.uuid=nil\nend\nfunction s.clear()\n    erase(s.arrow)\n    erase(s.tip)\n    erase(s.ring)\n    s.want=nil\n    s.cue,s.message,s.untilCue=nil,nil,0\nend\n-- Overwrite the last instruction instead of layering timed callouts.\nlocal function cue(q,message,t,priority)\n    if message==s.cue and t<s.untilCue then return end\n    s.cue,s.untilCue=message,t+1.07\n    s.message=\"HW \"..q.n..\"/4    |    \"..message\nend\n-- One personal destination. Keep the shaft visible even when the goal is off camera.\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nlocal redArrow=TensorCore.getCachedDrawer(0xFF0000FF,0xFF0000FF,0xFF0000FF,0xFFFFFFFF,2)\nlocal targetDot=TensorCore.getCachedDrawer(0xDA0000FF,0xDA0000FF,0xDA0000FF,0xFFFFFFFF,3)\nlocal waitingDot=TensorCore.getCachedDrawer(0xDDFFD842,0xDDFFD842,0xDDFFD842,0xFFFFFFFF,2.6)\nlocal warningDot=TensorCore.getCachedDrawer(0xFF00B8FF,0xFF00B8FF,0xFF00B8FF,0xFFFFFFFF,3)\nlocal arrived=TensorCore.getCachedDrawer(0xEF40FF40,0xEF40FF40,0xEF40FF40,0xFFFFFFFF,3.2)\nlocal function hideGoal()\n    erase(s.arrow)\n    erase(s.tip)\nend\nlocal function single(x,z,t,status)\n    local p=s.pos\n    if not p then return end\n    local a,b=s.arrow,s.tip\n    local changed=not b.x or (b.x-x)^2+(b.z-z)^2>0.0144\n    local len=sqrt((x-p.x)^2+(z-p.z)^2)\n    local held=len<=((b.held and b.uuid and not changed) and 0.76 or 0.58)\n    if held~=b.held or status~=b.status then\n        erase(b)\n        b.held,b.status=held,status\n        if s.wave and s.wave.label and (s.cue==s.wave.label or s.cue==\"HOLD   \"..s.wave.label) then s.cue=nil end\n    end\n    local rim=status==\"check\" and warningDot or status==\"wait\" and waitingDot or held and arrived or targetDot\n    if rim and (changed or not b.uuid or t>=b.refresh) then\n        if b.uuid and not rim:updateTimedCircle(b.uuid,1100,x,0,z,0.78,0,false,true,flags) then erase(b) end\n        if not b.uuid then b.uuid=rim:addTimedCircle(1100,x,0,z,0.78,0,false,true,flags) end\n        b.x,b.z,b.refresh=x,z,t+0.55\n    end\n    if held or not redArrow then erase(a) return end\n    if a.uuid and not changed and t<a.refresh and (p.x-a.x)^2+(p.z-a.z)^2<0.09 then return end\n    local h=TensorCore.getHeadingToTarget2(p.x,0,p.z,x,0,z)\n    local head=math.min(2.4,len*0.49)\n    local width=math.min(0.82,head*0.55)\n    local shaft=len-head\n    if a.uuid and not redArrow:updateTimedArrow(a.uuid,950,p.x,0,p.z,h,shaft,width,head,head*1.14,0,false,flags) then erase(a) end\n    if not a.uuid then a.uuid=redArrow:addTimedArrow(950,p.x,0,p.z,h,shaft,width,head,head*1.14,0,false,flags) end\n    a.x,a.z,a.refresh=p.x,p.z,t+0.44\nend\nlocal function pos(id)\n    local p=id and get(id)\n    if p and p.alive then return p.pos end\nend\n-- Green = stack, pass or join. Cyan = the tether mate to move away from.\nlocal function mark(q,id,tether)\n    if not id or id==s.me or not pos(id) then return \"\" end\n    s.want,s.tether=id,tether\n    return q.slot[id] and \"   \"..q.slot[id] or \"\"\nend\nlocal function ring(t)\n    local a,id=s.ring,s.want\n    if not id then erase(a) return end\n    if a.id~=id or a.tether~=s.tether then erase(a) end\n    if a.uuid and t<a.refresh then return end\n    local fill=s.tether and 0x24FFDF20 or 0x2440FF40\n    local edge=s.tether and 0xFFFFDF20 or 0xFF40FF40\n    local d=TensorCore.getCachedDrawer(fill,fill,fill,edge,2)\n    if not d then return end\n    if a.uuid and not d:updateTimedCircleOnEnt(a.uuid,1050,id,1.15,0,false,true,flags) then erase(a) end\n    if not a.uuid then a.uuid=d:addTimedCircleOnEnt(1050,id,1.15,0,false,true,flags) end\n    a.id,a.tether,a.refresh=id,s.tether,t+0.65\nend\n-- Same priority as our THMR lineup, G1 then G2. No marker or AM lookup.\nlocal slots={\"T1\",\"H1\",\"M1\",\"R1\",\"T2\",\"H2\",\"M2\",\"R2\"}\n-- A validated transition lineup can supply missing slots for this pull only.\nlocal last=data.kptTrans\nlocal map={3,4,2,1,6,5,7,8}\nlocal previous=last and last.me==s.me and last.kind and last.ids\nlocal function ranks(q,t)\n    if q.full or (q.check and t<q.check) then return end\n    q.check=t+0.5\n    local r=AnyoneCore and AnyoneCore.Roster\n    if not r or not r.idOf then return end\n    local rank,slot={},{}\n    local selfSlot=r.mySlot and r.mySlot()\n    local n=0\n    for i,name in ipairs(slots) do\n        local id=r.idOf(name)\n        if type(id)~=\"number\" or id<=0 or id==3758096384 then id=nil end\n        if name==selfSlot then\n            if id and id~=s.me then return end\n            id=s.me\n        end\n        if id then\n            if rank[id] then return end\n            rank[id],slot[id]=i,name==\"T1\" and \"MT\" or name==\"T2\" and \"OT\" or name\n            n=n+1\n        end\n    end\n    if n<8 and previous and selfSlot and rank[s.me] then\n        local valid=true\n        for i=1,8 do\n            local id=previous[map[i]]\n            if not id or not get(id) or (rank[id] and rank[id]~=i) then valid=false break end\n        end\n        if valid then\n            local seen={}\n            for i,name in ipairs(slots) do\n                local id=previous[map[i]]\n                if seen[id] or (r.idOf(name) and r.idOf(name)~=id) then valid=false break end\n                seen[id]=true\n            end\n        end\n        if valid then\n            for i,name in ipairs(slots) do\n                local id=previous[map[i]]\n                rank[id],slot[id]=i,name==\"T1\" and \"MT\" or name==\"T2\" and \"OT\" or name\n            end\n            -- Inferred slots are provisional. Retry until all eight live slots arrive.\n        end\n    end\n    q.rank,q.slot,q.full=rank,slot,n==8\nend\n-- The first markers precede the towers. Take a loose clock and keep clear of rot.\nlocal clocks={{0,-8.6},{-8.6,0},{-6.08,-6.08},{-6.08,6.08},{0,8.6},{8.6,0},{6.08,-6.08},{6.08,6.08}}\nlocal function newSet(n,finish)\n    return {n=n,roles={},group={def={},stack={},[\"local\"]={},remote={}},\n        count=0,towers={},rank={},slot={},retry=0,finish=finish}\nend\ns.wave=newSet(1,465.5)\nlocal function open(q,t)\n    ranks(q,t)\n    local slot=q.rank[s.me]\n    if not slot then\n        local r=AnyoneCore and AnyoneCore.Roster\n        local name=r and r.mySlot and r.mySlot()\n        if name then for i,v in ipairs(slots) do if name==v then slot=i break end end end\n    end\n    local spot=clocks[slot]\n    if spot then single(100+spot[1],100+spot[2],t) end\n    cue(q,\"SPREAD   KEEP APART\",t)\nend\n-- Prefer active statuses every set. The two short Code Smells are the\n-- imminent tethers. Longer smells belong to future sets.\nlocal function identify(e,q)\n    local d,b=has(e,3525),has(e,3524)\n    local red,blue=has(e,3526),has(e,3429)\n    if d~=b and red~=blue then\n        local color=red and s.red or s.blue\n        return d and \"def\" or \"stack\",d and color or (red and s.blue or s.red)\n    end\n    -- From set two onward the first set already identified the tower colours.\n    -- A missed transfer must not hide an otherwise explicit tower assignment.\n    if q.n>1 and s.def and d~=b and not red and not blue then\n        return d and \"def\" or \"stack\"\n    end\n    -- Catching rot early does not turn a short-smell runner into a tower holder.\n    if d or b then return end\n    local soon=q.n==1 and math.max(15,q.finish-TensorReactions_CurrentTimer+1) or 15\n    local l=TensorCore.getBuff(e,3503)\n    local r=TensorCore.getBuff(e,3441)\n    local near=l and l.duration and l.duration<soon or false\n    local far=r and r.duration and r.duration<soon or false\n    if near~=far then return near and \"local\" or \"remote\" end\nend\nlocal function readRole(q,actor)\n    if not actor or q.bad then return end\n    local id=actor.id\n    if id and actor.alive and not q.roles[id] then\n        local role,color=identify(actor,q)\n        if color then\n            if s.def and s.def~=color then q.bad=true return end\n            s.def=color\n        end\n        if role then\n            q.roles[id]=role\n            local pair=q.group[role]\n            pair[#pair+1]=id\n            if #pair>2 then q.bad=true return end\n            q.count=q.count+1\n        end\n    end\nend\n-- The duty recorder can return only self for Party in TOP. Require a full\n-- eight-player arena before supplementing it with other player entities.\nlocal function team(me)\n    local party=TensorCore.getEntityGroupList(\"Party\") or {}\n    local list,n={},0\n    local function add(e)\n        if e and e.id and e.id>0 and e.id~=3758096384 and not list[e.id] then\n            list[e.id]=e\n            n=n+1\n        end\n    end\n    for _,e in pairs(party) do add(e) end\n    add(me)\n    if n==8 then return list end\n    if n>8 or not me or me.localmapid~=1122 or not TensorCore.entityList then return party end\n    for _,e in pairs(TensorCore.entityList(\"type=1\") or {}) do\n        if e.type==1 and e.job and e.job>0 then add(e) end\n    end\n    return n==8 and list or party\nend\nlocal function roster(q,t)\n    if t<q.retry then return end\n    q.retry=t+0.5\n    local me=TensorCore.mGetPlayer()\n    readRole(q,me)\n    for _,actor in pairs(team(me)) do readRole(q,actor) end\nend\n-- Use the axis through the two stack towers as forward. LPDU positions\n-- are identical for either colour and all eight arena orientations.\nlocal function point(q,along,across)\n    return 100+q.fx*along-q.fz*across,100+q.fz*along+q.fx*across\nend\nlocal function at(q,role,side)\n    if role==\"def\" then return point(q,-10.90,side*10.90) end\n    if role==\"stack\" then return point(q,11.33,side*5.28) end\n    if role==\"local\" and q.n<4 then return point(q,-4.01,side*14.97) end\n    return point(q,12.23,side*2.50)\nend\nlocal function dist(x,z,a,b)\n    return (x-a)^2+(z-b)^2\nend\nlocal function geometry(q)\n    if not s.def or #q.towers~=4 then return end\n    local x,z,n=0,0,0\n    for _,a in ipairs(q.towers) do\n        if a.color~=s.def then x,z,n=x+a.x-100,z+a.z-100,n+1 end\n    end\n    local r=sqrt(x*x+z*z)\n    if n~=2 or r<1 then q.bad=true return end\n    q.fx,q.fz=x/r,z/r\n    local sides=0\n    q.centers={def={},stack={}}\n    for _,a in ipairs(q.towers) do\n        local dx,dz=a.x-100,a.z-100\n        local along,cross=dx*q.fx+dz*q.fz,dz*q.fx-dx*q.fz\n        local def=a.color==s.def\n        if (along<0)~=def or abs(abs(along)-abs(cross))>0.6 then q.bad=true return end\n        local side=cross<0 and -1 or 1\n        a.side=side\n        q.centers[def and \"def\" or \"stack\"][side]=a\n        local tx,tz=at(q,def and \"def\" or \"stack\",side)\n        local rx,rz=at(q,def and \"local\" or \"remote\",side)\n        if dist(tx,tz,a.x,a.z)>5.85^2 or dist(rx,rz,a.x,a.z)<6.15^2 then q.bad=true return end\n        sides=sides+(def and 1 or 3)*side\n    end\n    if sides~=0 then q.bad=true return end\n    q.valid=true\nend\n-- Observe where the other pair actually settles before the tower snapshot.\nlocal function commit(q,role,p)\n    if not p then return end\n    local x1,z1=at(q,role,-1)\n    local x2,z2=at(q,role,1)\n    local a,b=dist(p.x,p.z,x1,z1),dist(p.x,p.z,x2,z2)\n    local close=(role==\"remote\" or (role==\"local\" and q.n==4)) and 2.85 or 6.5\n    if math.min(a,b)<close^2 and abs(sqrt(a)-sqrt(b))>1.3 then return a<b and -1 or 1 end\nend\nlocal function ordered(q,role)\n    local pair=q.group[role]\n    local a,b=pair[1],pair[2]\n    local ra,rb=q.rank[a],q.rank[b]\n    if not ra or not rb or ra==rb then return end\n    if ra<rb then return a,b end\n    return b,a\nend\n-- Snapshot the two matching carriers when the first tower appears in each set.\n-- Use the actual 6y tower circles for ownership, not the offset LJ stack goals.\nlocal function rememberStart(q)\n    q.start={}\n    local function remember(e)\n        if not e or not e.id or not e.alive then return end\n        local p=e.pos\n        if p and p.x and p.z then q.start[e.id]={x=p.x,z=p.z} end\n    end\n    for _,e in pairs(TensorCore.getEntityGroupList(\"Party\") or {}) do remember(e) end\n    remember(TensorCore.mGetPlayer())\nend\n-- Tethers use the two outside dots for their role, never the circles inside.\n-- The blue dots are only 5y apart. Final local tethers use those dots too.\nlocal function narrow(q,role)\n    return role==\"remote\" or (role==\"local\" and q.n==4)\nend\nlocal function distances(q,role,p)\n    if not p or not p.x or not p.z then return end\n    local pair=q.centers[role]\n    local lx,lz,rx,rz,radius\n    if pair then\n        lx,lz,rx,rz=pair[-1].x,pair[-1].z,pair[1].x,pair[1].z\n        radius=6\n    else\n        lx,lz=at(q,role,-1)\n        rx,rz=at(q,role,1)\n        radius=narrow(q,role) and 2.2 or 4.0\n    end\n    local l=sqrt(dist(p.x,p.z,lx,lz))\n    local r=sqrt(dist(p.x,p.z,rx,rz))\n    local inside\n    if l<radius then inside=-1 elseif r<radius then inside=1 end\n    return inside,l,r\nend\nlocal function choose(q,me,mate,base)\n    local a,al,ar=distances(q,q.role,me)\n    local b,bl,br=distances(q,q.role,mate)\n    if a or b then\n        if a~=b then return a or -b,true end\n        -- Both at one spot. The closer player keeps it unless it's a near tie.\n        local margin=a==-1 and (bl-al) or (br-ar)\n        if abs(margin)<0.75 then return base,base~=nil end\n        return margin>0 and a or -a,true\n    end\n    if not al or not bl then return base,false end\n    -- Compare the two complete routes. Never independently choose nearest.\n    local gain=(ar+bl)-(al+br)\n    if abs(gain)<(narrow(q,q.role) and 0.75 or 1.25) then return base,false end\n    return gain>0 and -1 or 1,false,abs(gain)\nend\nlocal function assign(q)\n    local left,right=ordered(q,q.role)\n    local base=s.me==left and -1 or s.me==right and 1 or nil\n    local pair=q.group[q.role]\n    if #pair~=2 then return end\n    local mate=pair[1]==s.me and pair[2] or pair[1]\n    -- MT is first even if the second player's slot hasn't loaded yet.\n    if not base and q.rank[s.me]==1 then base=-1 end\n    local mine,theirs=pos(s.me),pos(mate)\n    if q.start and q.start[s.me] and q.start[mate] and not q.retrySide then\n        mine,theirs=q.start[s.me],q.start[mate]\n    end\n    -- Never keep retrying an empty or tied snapshot after the pair has split.\n    q.retrySide=true\n    if not base and not q.centers[q.role] then\n        local slot=q.slot[s.me]\n        if not slot then return end\n        local a,b=distances(q,q.role,mine),distances(q,q.role,theirs)\n        if not a or b~=-a then q.claim=nil; return end\n        -- With only our own DPS/healer slot, wait for both opposite dots to settle.\n        if slot~=\"MT\" and slot~=\"OT\" then\n            local now=TensorReactions_CurrentTimer\n            if q.claim~=a or now<q.claimSince then q.claim,q.claimSince=a,now; return end\n            if now-q.claimSince<0.30 then return end\n        end\n    end\n    q.side,q.locked=choose(q,mine,theirs,base)\n    q.base=base\n    if q.side then q.mate=mate end\nend\n-- Allow one early correction. Reserve 4.25s to cross, or 2.5s between close dots.\nlocal function adjust(q,t,p)\n    if q.locked then return end\n    local close=narrow(q,q.role)\n    if t>=q.finish-(close and 2.5 or 4.25) then q.locked=true return end\n    local side,claimed,gain=choose(q,p,pos(q.mate),q.base)\n    if not side then return end\n    if side==q.side then\n        q.consider=nil\n        if claimed then q.locked=true end\n        return\n    end\n    if not claimed then\n        if not gain or gain<(close and 1.6 or 3) then q.consider=nil return end\n        if not q.consider then q.consider=t return end\n        if t-q.consider<0.30 then return end\n    end\n    q.side,q.locked=side,true\n    q.partner,q.conflict=nil,nil\n    s.cue=nil\nend\nlocal function partner(q)\n    local role=q.otherRole\n    local left,right=ordered(q,role)\n    local ranked=left~=nil\n    if not ranked then\n        local pair=q.group[role]\n        left,right=pair[1],pair[2]\n        if not left or not right then return end\n    end\n    local pl,pr=pos(left),pos(right)\n    local a=distances(q,role,pl) or commit(q,role,pl)\n    local b=distances(q,role,pr) or commit(q,role,pr)\n    -- If both took one spot, don't recommend either for a transfer.\n    if a and a==b then return end\n    if a==q.side then return left end\n    if b==q.side then return right end\n    if not ranked then return end\n    if a then return right end\n    if b then return left end\n    return q.side==-1 and left or right\nend\n-- Check at the normal cue cadence, once per warning per set. A warning\n-- cannot select a side, change an assignment or release the tower hold.\nlocal function warnRot(q,t,p)\n    if q.n==4 or q.earlyRot or t>=q.finish-0.45 then return end\n    if q.role~=\"local\" and q.role~=\"remote\" then return end\n    if has(s.me,q.rot) then\n        q.earlyRot=true\n        cue(q,\"EARLY ROT   KEEP SLOT\",t,3)\n        return true\n    end\n    -- The blue tether deliberately stands near the stack carriers.\n    -- 3.5y is an approach warning for RG, not a transfer radius.\n    if q.role~=\"local\" or q.warnedNear or not q.side or not p then return end\n    for _,id in ipairs(q.group.def) do\n        local other=pos(id)\n        if other and dist(p.x,p.z,other.x,other.z)<3.5^2 and has(id,q.rot) then\n            q.warnedNear=true\n            cue(q,\"RG   AVOID ROT\",t,3)\n            return true\n        end\n    end\nend\nlocal function begin(q,t,p)\n    ranks(q,t)\n    if not q.side then assign(q) end\n    if not q.side then\n        hideGoal()\n        cue(q,q.label..(q.group[q.role][2] and \"   CHECK SIDE\" or \"   WAIT\"),t)\n        return\n    end\n    if s.cue and not q.started then s.cue=nil end\n    q.started=true\n    if not q.poll or t>=q.poll then\n        if q.poll then adjust(q,t,p) end\n        q.poll=t+0.18\n        q.partner=partner(q)\n        local m=pos(q.mate)\n        local theirs=distances(q,q.role,m) or commit(q,q.role,m)\n        local mine=distances(q,q.role,p) or commit(q,q.role,p)\n        q.conflict=theirs==q.side and mine==q.side\n    end\n    local x,z=at(q,q.role,q.side)\n    single(x,z,t)\n    if (q.role==\"def\" or q.role==\"stack\") and has(s.me,q.rot) then q.hadRot=true end\n    if q.conflict then cue(q,\"SAME SIDE   CHECK PARTNER\",t,3) return end\n    if s.cue==\"SAME SIDE   CHECK PARTNER\" then s.cue=nil end\n    local stack=q.role==\"stack\" or q.role==\"remote\" or (q.role==\"local\" and q.n==4)\n    if stack then mark(q,q.partner) end\n    if t>=s.untilCue or not s.cue then\n        if warnRot(q,t,p) then return end\n        if (q.role==\"stack\" or q.role==\"def\") and not q.hadRot then\n            cue(q,\"NO ROT   \"..q.label,t,3)\n        else\n            cue(q,s.tip.held and \"HOLD   \"..q.label or q.label,t)\n        end\n    end\nend\nfunction s.tower(color,x,z,duration)\n    local t=TensorReactions_CurrentTimer\n    if not x or not z then return end\n    local r2=(x-100)^2+(z-100)^2\n    if r2<8^2 or r2>19^2 then return end\n    local n\n    for i,when in ipairs(s.windows) do\n        if abs(t-(when-9))<3 then n=i break end\n    end\n    if not n then return end\n    local q=s.wave\n    if q and q.n>n then return end\n    if not q or q.n~=n then\n        s.clear()\n        q=newSet(n,s.windows[n])\n        s.wave=q\n    end\n    if #q.towers==0 then\n        rememberStart(q)\n        q.finish=t+((duration and duration>8 and duration<11) and duration or 10)\n        s.clear()\n    end\n    for _,a in ipairs(q.towers) do\n        if dist(a.x,a.z,x,z)<1 then\n            if a.color~=color then q.bad=true end\n            return\n        end\n    end\n    q.towers[#q.towers+1]={color=color,x=x,z=z}\n    if #q.towers>4 then q.bad=true end\nend\nfunction s.hit(id)\n    local q=s.wave\n    local t=TensorReactions_CurrentTimer\n    if not q or t<q.finish-3 or t>q.finish+11 then return end\n    if id==31587 then\n        q.first=q.first or t\n    elseif not q.resolved then\n        q.resolved=t\n        if q.side then\n            -- If the runners actually swapped after lock, honor a confirmed split\n            -- for this pass only. Do not send either runner across after the hit.\n            if q.role==\"local\" or q.role==\"remote\" then\n                local mine=distances(q,q.role,pos(s.me))\n                local theirs=distances(q,q.role,pos(q.mate))\n                if mine and theirs==-mine then q.side=mine end\n            end\n            q.partner=partner(q)\n        end\n        s.clear()\n    end\nend\n-- Freeze the handoff at the snapshot. Never chase a carrier across the arena.\nlocal function handoff(q)\n    local other=pos(q.partner)\n    if not other then return end\n    local x,z=at(q,q.otherRole,q.side)\n    local a,b=at(q,q.role,q.side)\n    local cross=(other.z-100)*q.fx-(other.x-100)*q.fz\n    if cross*q.side>0 and math.min(dist(x,z,other.x,other.z),dist(a,b,other.x,other.z))<6.5^2 then return other end\nend\n-- A neutral dot follows the player only when no move is required. An amber\n-- dot signals an unconfirmed handoff. Neither can leave a stale movement arrow.\nlocal function statusDot(q,t,message,check)\n    if s.pos then single(s.pos.x,s.pos.z,t,check and \"check\" or \"wait\") end\n    cue(q,message,t,check and 3 or 1)\nend\nlocal function finish(q,t,problem)\n    q.rest=problem or (q.n==4 and \"CLEAR   LAST SET\" or \"CLEAR   WAIT FOR TOWERS\")\n    q.problem=problem~=nil\n    statusDot(q,t,q.rest,q.problem)\nend\nlocal function holdSlot(q,t,label)\n    local x,z=at(q,q.role,q.side)\n    single(x,z,t)\n    cue(q,label,t)\nend\nlocal function spread(q,t,missed)\n    if not missed and not has(s.me,q.rot) then finish(q,t) return end\n    local x,z=point(q,q.role==\"def\" and -12.40 or 12.40,q.side*12.40)\n    single(x,z,t)\n    cue(q,missed and \"NO ROT   SPREAD\" or \"SPREAD OUT   KEEP CLEAR\",t,3)\nend\nlocal function after(q,t,p)\n    if q.rest then statusDot(q,t,q.rest,q.problem) return end\n    local role=q.role\n    local tower=role==\"stack\" or role==\"def\"\n    local rg=role==\"local\"\n    local elapsed=t-q.resolved\n    if not q.side then statusDot(q,t,\"CHECK PARTNER\",true) return end\n    if not q.partner and q.n<4 and elapsed<1.6 then\n        -- A late update may confirm an actor already here, never a distant one.\n        local candidate=partner(q)\n        if candidate then\n            q.partner=candidate\n            if not handoff(q) then q.partner=nil end\n        end\n    end\n    local received=has(p,q.rot)\n    if tower then\n        if received then q.hadRot=true end\n        if not received and not q.hadRot and not q.passed then\n            -- Missing the last pickup still leaves an assigned tower. Never\n            -- mark a receiver as though we have a rot to give them.\n            spread(q,t,true)\n            return\n        end\n        if q.n==4 then spread(q,t) return end\n        if pos(q.partner) and has(q.partner,q.rot) then q.passed=true end\n        if q.passed then spread(q,t) return end\n        if not received then finish(q,t,\"CHECK ROT PASS\") return end\n        local other=handoff(q)\n        if other then\n            holdSlot(q,t,\"HOLD   PASS ROT\"..mark(q,q.partner))\n        else\n            holdSlot(q,t,\"HOLD   CHECK PARTNER\")\n        end\n        return\n    end\n    local active=has(p,rg and 3529 or 3530)\n    if active then q.tether=true end\n    local vuln=has(p,3516)\n    if vuln and not q.first then q.first=t end\n    local blocked=vuln or has(p,2941)\n    local canBreak=q.first and t-q.first>=1.6 and not blocked\n    local released=not active and (q.tether or elapsed>1.1)\n    if released and (q.n==4 or received) then finish(q,t) return end\n    if rg and q.n==4 then\n        holdSlot(q,t,\"STACK TO BREAK\"..(active and mark(q,q.mate) or \"\"))\n        return\n    end\n    -- Wait outside the stack tower until the hit/vulnerability clears.\n    if not rg and (elapsed<1.1 or blocked or (q.n==4 and not canBreak)) then\n        holdSlot(q,t,q.n==4 and \"WAIT FOR HEALS\" or \"WAIT FOR VULN\")\n        return\n    end\n    if rg and received and (not active or not canBreak) then\n        -- Step off the expiring carrier, leaving the two RG sides separated.\n        local x,z=point(q,-6.50,q.side*7.80)\n        single(x,z,t)\n        cue(q,s.tip.held and \"HOLD FOR PATCH\" or \"STEP OFF\",t)\n        return\n    end\n    if not received and q.n<4 then\n        local other=handoff(q)\n        if other and has(q.partner,q.rot) then\n            q.seenCarrier=true\n            single(other.x,other.z,t)\n            local colour=q.rot==3429 and \"BLUE\" or \"RED\"\n            cue(q,\"TAKE \"..colour..\" ROT\"..mark(q,q.partner),t,3)\n            return\n        end\n        -- Once the observed source has expired there is no pickup to chase.\n        -- Do not let a missed pickup suppress an active tether instruction.\n        if not q.seenCarrier or not pos(q.partner) or has(q.partner,q.rot) then\n            statusDot(q,t,\"CHECK ROT PARTNER\",true)\n            return\n        end\n        if released then finish(q,t,\"ROT MISSED\") return end\n        if not active or (rg and not canBreak) then\n            statusDot(q,t,\"ROT MISSED   WAIT\",true)\n            return\n        end\n    end\n    local x,z\n    if rg then x,z=point(q,-7.0,q.side*0.45)\n    else x,z=point(q,1.0,q.side*14.5) end\n    single(x,z,t)\n    cue(q,(rg and \"COME TOGETHER\" or \"MOVE APART\")..mark(q,q.mate,not rg),t,2)\nend\nlocal function update(t,p)\n    local q=s.wave\n    if not q or q.done then return end\n    if q.bad or t>q.finish+11.75 then s.clear() q.done=true return end\n    if q.resolved then\n        if q.valid and q.role then after(q,t,p) end\n        return\n    end\n    -- Allow for the queued tower event. Only s.hit may advance the route.\n    if t>q.finish+0.65 then s.clear() return end\n    if q.count<8 and t<q.finish-0.8 then roster(q,t) end\n    if #q.towers<4 then\n        if q.n==1 and #q.towers==0 and t<457.5 then open(q,t)\n        elseif t>=457.5 or #q.towers>0 then\n            hideGoal()\n            if t>q.finish-8.5 then cue(q,\"CHECK TOWERS\",t,3) end\n        end\n        return\n    end\n    if not q.valid then geometry(q) end\n    if q.bad or not s.def then\n        hideGoal()\n        cue(q,\"CHECK TOWER COLORS\",t,3)\n        return\n    end\n    if not q.role then\n        local role=q.roles[s.me]\n        if not role then cue(q,\"CHECK DEBUFF\",t,3) return end\n        q.role=role\n        local def=role==\"def\" or (role==\"local\" and q.n<4)\n        local red=def==(s.def==s.red)\n        q.rot=red and 3526 or 3429\n        local text=role==\"def\" and \"SOLO IN \" or role==\"stack\" and \"STACK IN \" or\n            role==\"local\" and q.n<4 and \"OUTSIDE \" or \"STACK OUTSIDE \"\n        q.label=text..(red and \"RED\" or \"BLUE\")\n        q.otherRole=role==\"def\" and \"local\" or role==\"stack\" and \"remote\" or (role==\"local\" and q.n<4) and \"def\" or \"stack\"\n    end\n    if not q.valid then cue(q,\"CHECK TOWERS\",t,3) return end\n    begin(q,t,p.pos)\nend\nfunction s.tick(t,p)\n    s.lastTick=t\n    s.pos=p.pos\n    s.want=nil\n    update(t,p)\n    ring(t)\nend",
							name = "Prepare four sets",
							uuid = "08b1faba-47c9-2d52-b081-648c903b7f23",
							version = 2.2,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "Kaptin TOP/P3",
				mechanicTime = 441.3,
				name = "Hello World - Prepare four sets",
				timeRange = true,
				timelineIndex = 76,
				timerEndOffset = 10,
				timerStartOffset = -0.6,
				uuid = "a787b7b1-21bc-6b72-bc4a-426a6a18dc2f",
				version = 2.1,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "self.used=true\nlocal s=data.kptHW\nif not s then return end\nlocal e=TensorCore.mGetEntity(eventArgs.entityID)\nlocal p=e and e.pos\nif p then s.tower(eventArgs.spellID,p.x,p.z,eventArgs.channelTimeMax) end",
							conditions = 
							{
								
								{
									"fb48088d-a12c-bf28-81e4-4b0408f1f59b",
									true,
								},
							},
							name = "Read tower colors",
							uuid = "a1793fcb-73af-6bd4-9856-9f510df09aee",
							version = 2.2,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							name = "Red or blue tower",
							spellIDList = 
							{
								31583,
								31584,
							},
							uuid = "fb48088d-a12c-bf28-81e4-4b0408f1f59b",
							version = 5,
						},
					},
				},
				displayPath = "Kaptin TOP/P3",
				eventType = 3,
				loop = true,
				mechanicTime = 441.3,
				name = "Hello World - Read tower colors",
				timeRange = true,
				timelineIndex = 76,
				timerEndOffset = 82,
				timerStartOffset = 10,
				uuid = "e690b82c-1208-c98f-9d36-9b3a45a8e66d",
				version = 2.1,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "self.used=true\nlocal s=data.kptHW\nif s then s.tower(eventArgs.aoeID,eventArgs.x,eventArgs.z,eventArgs.duration) end",
							conditions = 
							{
								
								{
									"84b36cae-8e97-7034-94a5-53bb256cc56d",
									true,
								},
							},
							name = "Read tower omens",
							uuid = "9fe2532a-216b-9a84-b34c-4e33705537be",
							version = 2.2,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Lua",
							conditionLua = "return eventArgs.aoeID==31583 or eventArgs.aoeID==31584",
							dequeueIfLuaFalse = true,
							name = "Red or blue tower",
							uuid = "84b36cae-8e97-7034-94a5-53bb256cc56d",
							version = 5,
						},
					},
				},
				displayPath = "Kaptin TOP/P3",
				eventType = 18,
				loop = true,
				mechanicTime = 441.3,
				name = "Hello World - Read tower omens",
				timeRange = true,
				timelineIndex = 76,
				timerEndOffset = 82,
				timerStartOffset = 10,
				uuid = "a57e0270-8fa5-4880-b483-353f7d760e1f",
				version = 2.1,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "self.used=true\nlocal s=data.kptHW\nif s then s.hit(eventArgs.spellID) end",
							conditions = 
							{
								
								{
									"56c0cf86-e07c-75f5-ad9b-f6c403c9b403",
									true,
								},
							},
							name = "Resolve towers and Patch",
							uuid = "897dc7a8-4f6c-2d18-aa60-c33fc31378a1",
							version = 2.2,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							name = "Tower and Patch hits",
							spellIDList = 
							{
								31583,
								31584,
								31587,
							},
							uuid = "56c0cf86-e07c-75f5-ad9b-f6c403c9b403",
							version = 5,
						},
					},
				},
				displayPath = "Kaptin TOP/P3",
				eventType = 2,
				loop = true,
				mechanicTime = 441.3,
				name = "Hello World - Resolve towers and Patch",
				timeRange = true,
				timelineIndex = 76,
				timerEndOffset = 99,
				timerStartOffset = 19,
				uuid = "dc654ca2-4a79-7f96-8ae2-77493d160345",
				version = 2.1,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "self.used=true\nlocal s=data.kptHW\nif not s or not s.wave or s.wave.done then return end\nlocal p=TensorCore.mGetPlayer()\nif not p then return end\nif not p.alive or p.id~=s.me or p.localmapid~=1122 then\n    s.clear()\n    data.kptHW=nil\n    return\nend\ns.tick(TensorReactions_CurrentTimer,p)",
							name = "Show personal position",
							uuid = "093c6eff-91e9-ee4f-8d62-6a6c762a128b",
							version = 2.2,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "Kaptin TOP/P3",
				loop = true,
				mechanicTime = 441.3,
				name = "Hello World - Show personal position",
				throttleTime = 75,
				timeRange = true,
				timelineIndex = 76,
				timerEndOffset = 99,
				uuid = "18a06cc0-ca60-632b-abe1-5f337c5285ba",
				version = 2.1,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "self.used=true\nlocal s=data.kptHW\nif s then s.clear() end\ndata.kptHW=nil",
							name = "Clear on death",
							uuid = "b52432d5-6482-5f1e-8920-f174107bb158",
							version = 2.2,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "Kaptin TOP/P3",
				eventType = 10,
				loop = true,
				mechanicTime = 441.3,
				name = "Hello World - Clear on death",
				timeRange = true,
				timelineIndex = 76,
				timerEndOffset = 103,
				timerStartOffset = -1,
				uuid = "e5c410c1-b731-14b5-9bc9-e13bce50fea6",
				version = 2.1,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "self.used=true\nlocal s=eventArgs.oldData and eventArgs.oldData.kptHW\nif s then s.clear() end\ndata.kptHW=nil",
							name = "Clear on wipe",
							uuid = "62a66af3-6679-4aea-a7a3-32f7a3868fe1",
							version = 2.2,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "Kaptin TOP/P3",
				eventType = 9,
				loop = true,
				mechanicTime = 441.3,
				name = "Hello World - Clear on wipe",
				timeRange = true,
				timelineIndex = 76,
				timerEndOffset = 105,
				timerStartOffset = -442,
				uuid = "3d266acc-ab3a-cf74-8b47-625945175b86",
				version = 2.1,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
				},
				conditions = 
				{
				},
				displayPath = "Kaptin TOP/P3",
				eventType = 13,
				execute = "self.used=true\nlocal s=data.kptHW\nif not s or not s.message or not s.wave or s.wave.done then return end\nlocal t=TensorReactions_CurrentTimer\nif not s.lastTick or t<s.lastTick or t-s.lastTick>0.6 then return end\nlocal w,h=GUI:GetScreenSize()\ns.flags=s.flags or (GUI.WindowFlags_NoTitleBar + GUI.WindowFlags_AlwaysAutoResize +\n    GUI.WindowFlags_NoMove + GUI.WindowFlags_NoInputs + GUI.WindowFlags_NoSavedSettings +\n    GUI.WindowFlags_NoFocusOnAppearing + GUI.WindowFlags_NoBringToFrontOnFocus)\nGUI:SetNextWindowPos(w*0.5,h*0.677,GUI.SetCond_Always,0.5,0.5)\nlocal visible=GUI:Begin(\"##KaptinTOPDrawsHelloWorldMove\",true,s.flags)\nif visible then\n    GUI:SetWindowFontScale(1.52)\n    GUI:Text(s.message)\nend\nGUI:End()",
				executeType = 2,
				loop = true,
				mechanicTime = 441.3,
				name = "Hello World - Current instruction",
				timeRange = true,
				timelineIndex = 76,
				timerEndOffset = 99,
				uuid = "29ac2703-10ac-8974-b727-90e8d9bea48b",
				version = 2.1,
			},
		},
	},
	[93] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "Kaptin TOP",
				uuid = "3f538df4-e694-0125-ae7c-bd37d01623c1",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "Kaptin TOP",
				name = "P3",
				uuid = "2a651b46-ad46-d658-8dd2-24cdde3fa93e",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "self.used=true\nif data.kptMon then data.kptMon.tick(); return end\nif not Argus or not Argus2 then return end\nlocal p=TensorCore.mGetPlayer()\nif not p or not p.alive or p.localmapid~=1122 then return end\nlocal s={me=p.id,draw={}}\ndata.kptMon=s\nlocal slots={\"H1\",\"H2\",\"T1\",\"T2\",\"M1\",\"M2\",\"R1\",\"R2\"}\nlocal flag=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nlocal red=TensorCore.getCachedDrawer(0xFF0000FF,0xFF0000FF,0xFF0000FF,0xFFFFFFFF,2)\nlocal function erase(k)\n    if s.draw[k] then Argus.deleteTimedShape(s.draw[k]); s.draw[k]=nil end\nend\nfunction s.clear()\n    for k in pairs(s.draw) do erase(k) end\n    s.done=true\nend\nlocal function alive()\n    local me=TensorCore.mGetPlayer()\n    if me and me.id==s.me and me.alive and me.localmapid==1122 then return true end\n    s.clear()\nend\nlocal function roster()\n    if s.ids then return true end\n    local r=AnyoneCore and AnyoneCore.Roster\n    if not r or not r.idOf then return end\n    local ids,seen={},{}\n    local slot=r.mySlot and r.mySlot()\n    for i=1,8 do\n        local id=r.idOf(slots[i])\n        if slot==slots[i] then s.line=i end\n        if type(id)~=\"number\" or id<=0 or id==3758096384 or seen[id] then return end\n        ids[i],seen[id]=id,i\n    end\n    if not seen[s.me] or (s.line and seen[s.me]~=s.line) then return end\n    s.ids,s.line=ids,seen[s.me]\n    return true\nend\nlocal gold=TensorCore.getCachedDrawer(0xFF35D4FF,0xFF35D4FF,0xFF35D4FF,0xFF343131,1.5)\nlocal function point(k,drawer,ms,x,z,dx,dz,shaft,width,head)\n    if ms<70 or not drawer then erase(k); return end\n    local h=TensorCore.getHeadingToTarget2(x,0,z,x+dx,0,z+dz)\n    if not s.draw[k] or not drawer:updateTimedArrow(s.draw[k],ms,x,0,z,h,shaft,width,head,head,0,false,flag) then\n        erase(k)\n        s.draw[k]=drawer:addTimedArrow(ms,x,0,z,h,shaft,width,head,head,0,false,flag)\n    end\nend\nlocal white=TensorCore.getCachedDrawer(0x24FFFFFF,0x24FFFFFF,0x24FFFFFF,0xFFFFFFFF,2.6)\nlocal arrived=TensorCore.getCachedDrawer(0x9940FF40,0x9940FF40,0x9940FF40,0xFFFFFFFF,3.2)\nlocal function aim(k,x,z,ms,t)\n    if ms<70 then erase(\"arrow\") erase(\"tip\") return end\n    local same=s.key==k and s.goalX==x and s.goalZ==z\n    if same and (s.held or s.draw.arrow) and s.draw.tip and t<s.refresh then return end\n    local me=TensorCore.mGetPlayer()\n    local p=me and me.pos\n    if not p then return end\n    local bx,bz=p.x-100,p.z-100\n    local dx,dz=x-bx,z-bz\n    local len=math.sqrt(dx*dx+dz*dz)\n    local held=len<=((same and s.held) and 0.76 or 0.58)\n    if held~=s.held then erase(\"tip\") s.held=held end\n    if held then erase(\"arrow\") else\n        local head=math.min(2.6,len*0.49)\n        point(\"arrow\",red,ms,p.x,p.z,dx,dz,len-head,math.min(0.9,head*0.5),head)\n    end\n    local rim=held and arrived or white\n    if rim then\n        if s.draw.tip and not rim:updateTimedCircle(s.draw.tip,ms,100+x,0,100+z,0.78,0,false,true,flag) then erase(\"tip\") end\n        if not s.draw.tip then s.draw.tip=rim:addTimedCircle(ms,100+x,0,100+z,0.78,0,false,true,flag) end\n    end\n    s.key,s.goalX,s.goalZ,s.refresh=k,x,z,t+0.15\nend\nlocal zLine={-8.5,-6,-3.5,-1.1,1.1,3.5,6,8.5}\nlocal safeX={1.6,12.25,12.25,6,1.6}\nlocal safeZ={-16,-4,4,10.5,17}\nlocal dir={\"N\",\"E\",\"S\",\"W\"}\nlocal vx,vz={0,1,0,-1},{-1,0,1,0}\nlocal function assign()\n    local num,plain,rank,side=0,0\n    for i=1,8 do\n        local id=s.ids[i]\n        if not TensorCore.mGetEntity(id) then return end\n        local right,left=TensorCore.hasBuff(id,3452),TensorCore.hasBuff(id,3453)\n        if right and left then return end\n        local v=right and 1 or (left and -1 or 0)\n        if v~=0 then num=num+1 else plain=plain+1 end\n        if id==s.me then side,rank=v,v~=0 and num or plain end\n    end\n    if num~=3 or plain~=5 or not rank then return end\n    s.rank,s.side=rank,side\nend\nlocal function spot()\n    local r,b=s.rank,s.boss\n    if s.side==0 then\n        -- Two players above/below the safe cardinal. The last two go south.\n        s.x,s.z=-b*safeX[r],safeZ[r]\n        local edge=b==1 and \"W\" or \"E\"\n        local place\n        if r==1 then place=\"NORTH  \"..edge..\" SIDE\"\n        elseif r<=3 then place=(b==1 and \"D\" or \"B\")..(r==2 and \"  ABOVE\" or \"  BELOW\")\n        else place=\"S\"..edge..(r==4 and \"  NEAR BOSS\" or \"  WALL\") end\n        s.label=\"NO MON \"..r..\"   \"..place\n    else\n        -- M1 aims away from the boss beam. M2 north, M3 south.\n        s.x=r==1 and -10*b or 10*b\n        s.z=r==1 and -11.7 or (r==2 and -8.4 or 8.4)\n        local beam=r==1 and (b==1 and 3 or 1) or (r==2 and 0 or 2)\n        s.face=(beam-s.side)%4+1\n        local way=r==1 and (b==1 and 4 or 1) or (r==2 and (b==1 and 1 or 4) or (b==1 and 2 or 3))\n        s.label=\"MON \"..r..\"   \"..way..(r==2 and \" S\" or \" N\")..\" EDGE   FACE \"..dir[s.face]\n    end\nend\nfunction s.tick()\n    if s.done or not alive() then return end\n    local t=TensorReactions_CurrentTimer\n    if t>=571.4 then s.clear(); return end\n    local ready=roster()\n    if not s.line then return end\n    if ready and t>=558 and not s.rank then assign() end\n    if not s.boss or not s.rank then\n        if t<561.4 then aim(\"line\",-9.9,zLine[s.line],math.floor((561.4-t)*1000),t)\n        else erase(\"arrow\") erase(\"tip\") end\n        return\n    end\n    if not s.label then spot() end\n    local ms=math.floor((571.4-t)*1000)\n    aim(\"spot\",s.x,s.z,ms,t)\n    s.sayAt=s.sayAt or t+0.35\n    if ms>=70 and t>=s.sayAt then\n        if t>=568 and not s.reminded then\n            s.said,s.reminded=true,true\n            TensorCore.addAlertText(ms,s.label,0.54,2,false)\n        elseif not s.said then\n            s.said=true\n            TensorCore.addAlertText(math.min(2450,math.max(100,ms-3450)),s.label,0.54,2,false)\n        end\n    end\n    -- Only show the short facing cue on approach. Its base is fixed to the\n    -- destination, with a small gap so the two arrowheads cannot be confused.\n    if s.face then\n        local p=TensorCore.mGetPlayer().pos\n        local dist=p and (p.x-100-s.x)^2+(p.z-100-s.z)^2\n        if not dist or dist>3.5^2 then erase(\"face\")\n        elseif dist<=2.5^2 or s.draw.face then\n            if s.draw.face and t<s.refreshFace then return end\n            local dx,dz=vx[s.face],vz[s.face]\n            point(\"face\",gold,ms,100+s.x+dx*0.85,100+s.z+dz*0.85,dx,dz,1.8,0.45,1.15)\n            s.refreshFace=t+0.55\n        end\n    end\nend\n\ns.tick()",
							name = "Monitors - LPDU lineup, position and facing",
							uuid = "0a952d60-4938-70fe-8f76-bdfce00e3180",
							version = 2.2,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "Kaptin TOP/P3",
				loop = true,
				mechanicTime = 571.4,
				name = "Monitors - LPDU lineup, position and facing",
				throttleTime = 100,
				timeRange = true,
				timelineIndex = 93,
				timerEndOffset = 0.5,
				timerStartOffset = -20.9,
				uuid = "4338912c-478d-4533-9b6d-c27ffdc6a72c",
				version = 2.1,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "self.used=true\nlocal s=data.kptMon\nif not s or s.done or s.boss then return end\ns.boss=eventArgs.spellID==31595 and 1 or -1\nlocal ms=math.floor((eventArgs.channelTimeMax or 10)*1000)\nlocal d=TensorCore.getCachedDrawer(0x140000FF,0x140000FF,0x140000FF,0x992020FF,1)\nlocal h=TensorCore.getHeadingToTarget2(100,0,100,100+s.boss,0,100)\ns.draw.boss=d:addTimedRect(ms,100,0,100,20,40,h,0,false,true)\ns.tick()",
							conditions = 
							{
								
								{
									"b180ce3b-d34c-2561-9784-a1e7a9f7280c",
									true,
								},
							},
							name = "Monitors - Boss beam side",
							uuid = "016d7a4c-c3b7-71c7-8ea3-166c03432040",
							version = 2.2,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							name = "Monitors - Boss beam side",
							spellIDList = 
							{
								31595,
								31596,
							},
							uuid = "b180ce3b-d34c-2561-9784-a1e7a9f7280c",
							version = 5,
						},
					},
				},
				displayPath = "Kaptin TOP/P3",
				eventType = 3,
				loop = true,
				mechanicTime = 571.4,
				name = "Monitors - Boss beam side",
				timeRange = true,
				timelineIndex = 93,
				timerEndOffset = -0.5,
				timerStartOffset = -13.5,
				uuid = "0159afdd-49fb-4a28-8c08-62712c741cfa",
				version = 2.1,
			},
		},
	},
	[102] = 
	{
		
		{
			data = 
			{
				displayPath = "",
				name = "Kaptin TOP",
				uuid = "1c3da7c5-1a73-62a2-bdfc-a05d2b4162e4",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				displayPath = "Kaptin TOP",
				name = "P4",
				uuid = "2846f699-2df6-7d4e-9600-6218f4dc81ea",
			},
			objectType = "folder",
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "self.used=true\nlocal known=data.kptDrawP4\nif known then known.tick(); return end\nlocal me=TensorCore.mGetPlayer()\nif not me or me.localmapid~=1122 or not me.alive or not me.incombat or not Argus then return end\nlocal red=TensorCore.getCachedDrawer(0xFF0000FF,0xFF0000FF,0xFF0000FF,0xFFFFFFFF,2)\nlocal danger=TensorCore.getCachedDrawer(0x180000FF,0x180000FF,0x180000FF,0x903535FF,1)\nlocal green=TensorCore.getCachedDrawer(0x402AEA47,0x402AEA47,0x402AEA47,0xFF40FF40,2)\nif not red or not danger or not green then return end\nlocal flag=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nlocal s={me=me.id,slots={\"T1\",\"R1\",\"H1\",\"M1\",\"T2\",\"R2\",\"H2\",\"M2\"},\n    rank={},ids={},wave=1,draw={},ends={627,636.8,646.9},\n    beams={621.4,631.5,641.6},ring=0,rails={}}\ndata.kptDrawP4=s\nlocal function remove(key)\n    if s.draw[key] then Argus.deleteTimedShape(s.draw[key]); s.draw[key]=nil end\nend\nlocal function drop()\n    remove(\"arrow\"); remove(\"first\"); remove(\"second\")\n    s.key=nil\nend\nfunction s.clear()\n    for key in pairs(s.draw) do remove(key) end\n    s.closed=true\nend\nlocal function bind()\n    local R=AnyoneCore and AnyoneCore.Roster\n    if not R or not R.isReady() or not R.current() then return end\n    for id in pairs(s.rank) do s.rank[id]=nil end\n    for i,slot in ipairs(s.slots) do\n        local id=R.idOf(slot)\n        if type(id)~=\"number\" or id<=0 or s.rank[id] or R.slotOf(id)~=slot then return end\n        s.ids[i],s.rank[id]=id,i\n    end\n    s.i=s.rank[s.me]\n    if not s.i then return end\n    s.side=s.i<=4 and -1 or 1\n    s.row=(s.i-1)%4+1\n    s.bound=true\nend\nlocal function ms(endTime)\n    return math.floor(1000*(endTime-TensorReactions_CurrentTimer))\nend\nlocal function show(key,side,degrees,r,expiry,caption)\n    if s.key==key and s.draw.arrow then return end\n    local remaining=ms(expiry)\n    if remaining<70 then return end\n    local theta=degrees*math.pi/180\n    local dx,dz=side*math.sin(theta),math.cos(theta)\n    local bx,bz=100+(r-7)*dx,100+(r-7)*dz\n    local h=TensorCore.getHeadingToTarget2(bx,0,bz,100+r*dx,0,100+r*dz)\n    local old=s.draw.arrow\n    if not old or not red:updateTimedArrow(old,remaining,bx,0,bz,h,4,1,3,3,0,false,flag) then\n        remove(\"arrow\")\n        s.draw.arrow=red:addTimedArrow(remaining,bx,0,bz,h,4,1,3,3,0,false,flag)\n    end\n    if s.draw.arrow then\n        s.key=key\n        TensorCore.addAlertText(math.min(remaining,1800),caption,0.60,2,false)\n    end\nend\nlocal function stack()\n    local a,b=s.rank[s.first],s.rank[s.second]\n    if not a or not b or a==b or s.invalid then return end\n    local west=a<=4\n    local side=s.side\n    local southern,otherMelee\n    if west==(b<=4) then\n        southern=math.max(a,b)\n        otherMelee=west and 8 or 4\n        if s.i==southern or s.i==otherMelee then side=-side end\n    end\n    local firstWest=west\n    if a==southern then firstWest=not firstWest end\n    return side,(side==-1)==firstWest\nend\nlocal function advance()\n    drop()\n    for id in pairs(s.rails) do remove(id); s.rails[id]=nil end\n    s.wave=s.wave+1\n    s.first,s.second,s.invalid,s.locked,s.inside=nil,nil,nil,nil,nil\nend\nfunction s.tick()\n    if s.closed then return end\n    local p=TensorCore.mGetPlayer()\n    local t=TensorReactions_CurrentTimer\n    if not p or not p.alive or p.id~=s.me or p.localmapid~=1122 or not p.incombat or t>=653.2 then\n        s.clear(); return\n    end\n    if not s.bound then bind() end\n    if not s.bound then return end\n    while s.wave<3 and t>s.ends[s.wave]+0.55 do advance() end\n    local n=s.wave\n    -- After stack 3 hold the outer radius until the second annulus resolves.\n    if n==3 and s.ring>=6 then\n        if t<651.2 and s.finalSide then show(\"finish\",s.finalSide,22.5,10.4,651.2,\"IN\") end\n        return\n    end\n    if s.done then return end\n    if t>s.ends[n]+0.55 and n==3 and not s.finalSide then drop();return end\n    if not s.locked then\n        if t>s.beams[n]+1.4 then\n            if s.key then drop() end\n            return\n        end\n        local inward=n==2 and s.ring>=2\n        show(inward and \"dodge\" or n,s.side,135-22.5*s.row,inward and 10.4 or 14,\n            s.beams[n]+1.4,inward and \"IN - HOLD SPREAD\" or (\"SPREAD \"..n))\n        return\n    end\n    if n==2 and s.ring<2 then\n        -- No confirmed inner lane. The outer spot expires before ring three.\n        if t>s.beams[n]+1.3 then drop() end\n        return\n    end\n    local side,mine=stack()\n    if not side then\n        if s.key then drop() end\n        if not s.warned or s.warned~=n then\n            s.warned=n\n            TensorCore.addAlertText(1300,\"CHECK STACK MARKS\",0.60,2,false)\n        end\n        return\n    end\n    if n==3 then s.finalSide=side end\n    local ttl=ms(s.ends[n]+0.15)\n    if ttl>70 and not s.draw.first then\n        s.draw.first=(mine and green or danger):addTimedCircleOnEnt(ttl,s.first,1.1,0,false,true)\n        s.draw.second=(mine and danger or green):addTimedCircleOnEnt(ttl,s.second,1.1,0,false,true)\n    end\n    if s.key~=\"stack\" then\n        show(\"stack\",side,22.5,n==2 and 10.4 or 14,n==3 and 649.1 or s.ends[n]+0.4,\n             (side==s.side and \"STAY\" or \"SWAP\")..(side<0 and \" - SW\" or \" - SE\"))\n    end\nend\nfunction s.hit(e)\n    if s.closed then return end\n    local id,t=e.spellID,TensorReactions_CurrentTimer\n    while s.wave<3 and t>s.ends[s.wave]+0.55 do advance() end\n    if id==22393 then\n        if math.abs(t-(s.beams[s.wave]-2.5))>1.85 then return end\n        local target=e.targetID\n        if not target or target<=0 or target==3758096384 or target==s.first or target==s.second then return end\n        if not s.first then s.first=target\n        elseif not s.second then s.second=target\n        else s.invalid=true; s.finalSide=nil; drop() end\n    elseif id==31614 then\n        if math.abs(t-s.beams[s.wave])>1.35 or s.locked then return end\n        s.locked=true\n    elseif id==31615 then\n        if math.abs(t-s.ends[s.wave])>1.35 then return end\n        if s.wave<3 then advance() else s.done=true; remove(\"first\"); remove(\"second\") end\n    elseif id>=31567 and id<=31570 then\n        local i=(t>640 and 4 or 0)+id-31566\n        if i<=s.ring then return end\n        s.ring=i\n        remove(\"ring\")\n        if id<31570 then\n            local inner=(id-31566)*6\n            s.draw.ring=danger:addTimedDonut(2010,100,0,100,inner,inner+6,0,false,true)\n        end\n    end\n    s.tick()\nend\nfunction s.cast(e)\n    if s.closed then return end\n    local ttl=math.floor(e.channelTimeMax*1000)\n    if ttl<=0 or ttl>6100 then return end\n    if e.spellID==31567 then\n        remove(\"ring\")\n        s.draw.ring=danger:addTimedCircle(ttl,100,0,100,6,0,false,true)\n    elseif e.spellID==31616 then\n        local id=e.entityID\n        if s.rails[id] then return end\n        local ent=TensorCore.mGetEntity(id)\n        local pos=ent and ent.pos\n        if pos and pos.h and (pos.x-100)^2+(pos.z-100)^2<4 then\n            s.rails[id]=true\n            s.draw[id]=danger:addTimedRect(ttl,pos.x,0,pos.z,100,6,pos.h,0,false,true)\n        end\n    end\nend\ns.tick()\n",
							name = "Personal spreads and stacks",
							uuid = "613a4649-3992-886e-a31d-9ade2cd0c8a2",
							version = 2.2,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "Kaptin TOP/P4",
				loop = true,
				mechanicTime = 621.4,
				name = "Blue Screen - Personal spreads and stacks",
				throttleTime = 200,
				timeRange = true,
				timelineIndex = 102,
				timerEndOffset = 32.3,
				timerStartOffset = -11.4,
				uuid = "a56f554c-052b-48cd-bc1c-41d22c2710f5",
				version = 2.1,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "self.used=true\nlocal s=data.kptDrawP4\nif s then s.hit(eventArgs) end",
							conditions = 
							{
								
								{
									"c9655df8-0606-dbee-98d5-d6c7c68e0ef2",
									true,
								},
							},
							name = "Read hits and stack targets",
							uuid = "7bee06b2-0ec8-9429-ac0f-260b3cb7dc14",
							version = 2.2,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							name = "Cannon and Repeater",
							spellIDList = 
							{
								22393,
								31614,
								31615,
								31567,
								31568,
								31569,
								31570,
							},
							uuid = "c9655df8-0606-dbee-98d5-d6c7c68e0ef2",
							version = 5,
						},
					},
				},
				displayPath = "Kaptin TOP/P4",
				eventType = 2,
				loop = true,
				mechanicTime = 621.4,
				name = "Blue Screen - Read hits and stack targets",
				timeRange = true,
				timelineIndex = 102,
				timerEndOffset = 32.1,
				timerStartOffset = -6.4,
				uuid = "c6ae7981-6bcd-0147-8224-eae22920296e",
				version = 2.1,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "self.used=true\nlocal s=data.kptDrawP4\nif s then s.cast(eventArgs) end",
							conditions = 
							{
								
								{
									"a82d70b4-3ee8-4cd9-892e-d98373a42230",
									true,
								},
							},
							name = "Repeat lines and rings",
							uuid = "bf7acc12-2ea1-c191-b912-a5e3c957e375",
							version = 2.2,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							category = "Event",
							dequeueIfLuaFalse = true,
							eventArgOptionType = 3,
							eventArgType = 2,
							name = "Cannon and Repeater",
							spellIDList = 
							{
								31567,
								31616,
							},
							uuid = "a82d70b4-3ee8-4cd9-892e-d98373a42230",
							version = 5,
						},
					},
				},
				displayPath = "Kaptin TOP/P4",
				eventType = 3,
				loop = true,
				mechanicTime = 621.4,
				name = "Blue Screen - Repeat lines and rings",
				timeRange = true,
				timelineIndex = 102,
				timerEndOffset = 26.6,
				timerStartOffset = -6.4,
				uuid = "af99d112-8a90-1bdb-a3d6-21b4d624e9ce",
				version = 2.1,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "self.used=true\nlocal previous=eventArgs.oldData\nlocal s=previous and previous.kptDrawP4\nif s then s.clear() end",
							name = "Clear on wipe",
							uuid = "7d7aeff5-2294-0060-9607-8820bb796d3e",
							version = 2.2,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "Kaptin TOP/P4",
				eventType = 9,
				loop = true,
				mechanicTime = 621.4,
				name = "Blue Screen - Clear on wipe",
				timeRange = true,
				timelineIndex = 102,
				timerEndOffset = 32.6,
				timerStartOffset = -621.4,
				uuid = "3351cae7-7f27-9105-bbe5-467df955a7fa",
				version = 2.1,
			},
		},
		
		{
			data = 
			{
				actions = 
				{
					
					{
						data = 
						{
							aType = "Lua",
							actionLua = "self.used=true\nlocal previous=data\nlocal s=previous and previous.kptDrawP4\nif s then s.clear() end",
							name = "Clear on death",
							uuid = "9f3c04fd-1f5e-633b-b443-b4091e1e38fa",
							version = 2.2,
						},
					},
				},
				conditions = 
				{
				},
				displayPath = "Kaptin TOP/P4",
				eventType = 10,
				loop = true,
				mechanicTime = 621.4,
				name = "Blue Screen - Clear on death",
				timeRange = true,
				timelineIndex = 102,
				timerEndOffset = 32.6,
				timerStartOffset = -11.4,
				uuid = "b7178047-ebd9-e3c1-b524-564ec50c0a88",
				version = 2.1,
			},
		},
	},
	inheritedProfiles = 
	{
	},
	timelineName = "top",
	version = "1.0.3",
}



return tbl