local tbl = 
{
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local now=Now()\nlocal at=tonumber(eventArgs.startTime) or now\nif at<=0 or math.abs(now-at)>20000 then at=now end\nlocal duration=tonumber(eventArgs.duration) or 6.2\nlocal finish=at+duration*1000\nlocal life=math.max(250,math.floor(finish-now+250))\nlocal x=tonumber(eventArgs.x)\nlocal y=tonumber(eventArgs.y)\nlocal z=tonumber(eventArgs.z)\nif not x or not y or not z then self.used=true return end\nlocal radius=tonumber(eventArgs.aoeLength) or 36\nlocal heading=TensorCore.convertHeading(tonumber(eventArgs.heading) or 0)\nlocal drawer=TensorCore.getStaticFlatDrawer(GUI:ColorConvertFloat4ToU32(1.00,0.05,0.05,0.42))\ndrawer.colorOutline=GUI:ColorConvertFloat4ToU32(1.00,0.18,0.18,0.95)\ndrawer:addTimedCone(life,x,y+0.03,z,radius,math.rad(50),heading,0,false,true)\ndrawer.colorOutline=nil\nself.used=true",
						conditions = 
						{
							
							{
								"dac8eed5-ccf7-9990-946c-2fda53aa83bb",
								true,
							},
						},
						name = "Draw Argus unsafe cones in red",
						uuid = "c8b6fe92-bdbb-63d3-b92b-2ebdf9303c5a",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.aoeID == 37386",
						dequeueIfLuaFalse = true,
						name = "Heavyweight Needles cones (37386)",
						uuid = "dac8eed5-ccf7-9990-946c-2fda53aa83bb",
						version = 3,
					},
				},
			},
			eventType = 18,
			name = "[Tender Valley] Heavyweight Needles Unsafe Cones",
			timeout = 10,
			uuid = "6c945190-67b8-6392-a2dc-43143cee4629",
			version = 2,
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
						actionLua = "local now = Now()\nlocal at = tonumber(eventArgs.startTime) or now\nlocal durationMs = (tonumber(eventArgs.duration) or 7) * 1000\nlocal remainingMs = math.max(100, math.floor(at + durationMs - now))\nlocal safeHeading = TensorCore.convertHeading(eventArgs.heading + math.pi)\nlocal origin = { x = eventArgs.x, y = eventArgs.y + 0.03, z = eventArgs.z }\nlocal drawer = TensorCore.getStaticFlatDrawer(\n    GUI:ColorConvertFloat4ToU32(0.10, 1.00, 0.25, 0.80)\n)\n\ndrawer:addTimedCone(\n    remainingMs,\n    origin.x,\n    origin.y,\n    origin.z,\n    20,\n    math.rad(26),\n    safeHeading,\n    0,\n    false,\n    true\n)\n\nlocal labelPos = TensorCore.getPosInDirection(origin, safeHeading, 10)\nlabelPos.y = labelPos.y + 1.5\nAnyoneCore.addTimedWorldText(\n    remainingMs,\n    \"SAFE\",\n    labelPos,\n    GUI:ColorConvertFloat4ToU32(0.15, 1.00, 0.30, 1.0),\n    true,\n    1.6\n)\n\nself.used = true",
						conditions = 
						{
							
							{
								"b332b018-64c1-3e9b-b428-d98f40076dc2",
								true,
							},
						},
						name = "Draw narrow safe side",
						uuid = "ec30e0e3-fcc3-48d5-a778-e2c92b6163ac",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.aoeID == 39154 or eventArgs.aoeID == 39155",
						dequeueIfLuaFalse = true,
						name = "Prickly Left or Right",
						uuid = "b332b018-64c1-3e9b-b428-d98f40076dc2",
						version = 3,
					},
				},
			},
			eventType = 18,
			name = "[Tender Valley] Prickly Safe Side",
			timeout = 8,
			uuid = "e90d1dd3-5379-fa74-bf7c-697518afc310",
			version = 2,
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
						actionLua = "local state=data.tenderValleyBarrelBreaker\nif not state then state={}; data.tenderValleyBarrelBreaker=state end\nstate.small=state.small or {}\nstate.large=state.large or {}\nstate.armedSmall=state.armedSmall or {}\nstate.armedLarge=state.armedLarge or {}\nstate.drawUUIDs=state.drawUUIDs or {}\nlocal function deleteDraws()\n for _,u in ipairs(state.drawUUIDs or {}) do if u then Argus.deleteTimedShape(u) end end\n state.drawUUIDs={}\n if state.arrow then Argus.deleteTimedShape(state.arrow); state.arrow=nil end\n if state.walkArrow then Argus.deleteTimedShape(state.walkArrow); state.walkArrow=nil end\n state.arrowColorKey=nil\n state.lastArrowUpdate=nil\nend\nlocal function reset()\n deleteDraws()\n state.small={}\n state.large={}\n state.source=nil\n state.guides=nil\n state.expiresAt=nil\n state.arrowExpiresAt=nil\n state.drawnFor=nil\nend\nlocal id=tonumber(eventArgs.aoeID)\nlocal now=Now()\nif state.lastSeenAt and now-state.lastSeenAt>9000 then reset() end\nstate.lastSeenAt=now\nlocal at=tonumber(eventArgs.startTime) or now\nif at<=0 or math.abs(now-at)>20000 then at=now end\nlocal duration=tonumber(eventArgs.duration) or (id==37390 and 6 or 5)\nlocal finish=at+duration*1000\nlocal ex=tonumber(eventArgs.x)\nlocal ey=tonumber(eventArgs.y)\nlocal ez=tonumber(eventArgs.z)\nif not ex or not ey or not ez then self.used=true return end\nif id==37390 then\n local earlySmall={}\n local earlyLarge={}\n if state.armedAt and now-state.armedAt<=8000 and #state.armedSmall>=2 and #state.armedLarge>=6 then\n  for _,p in ipairs(state.armedSmall) do earlySmall[#earlySmall+1]={id=p.id,x=p.x,y=p.y,z=p.z,radius=p.radius} end\n  for _,p in ipairs(state.armedLarge) do earlyLarge[#earlyLarge+1]={id=p.id,x=p.x,y=p.y,z=p.z,radius=p.radius} end\n end\n reset()\n state.small=earlySmall\n state.large=earlyLarge\n state.lastSeenAt=now\n state.source={x=ex,y=ey+0.03,z=ez,at=at,endAt=finish}\n state.arrowExpiresAt=finish+350\nelse\n if not state.source or now>(state.source.endAt or 0)+1500 then\n  reset()\n  state.lastSeenAt=now\n  self.used=true\n  return\n end\n local list=id==37388 and state.small or state.large\n local found=false\n for _,p in ipairs(list) do\n  local dx=p.x-ex\n  local dz=p.z-ez\n  if dx*dx+dz*dz<0.25 then\n   p.endAt=math.max(p.endAt or finish,finish)\n   p.radius=tonumber(eventArgs.aoeLength) or p.radius\n   found=true\n   break\n  end\n end\n if not found then list[#list+1]={x=ex,y=ey+0.03,z=ez,radius=tonumber(eventArgs.aoeLength) or (id==37388 and 6 or 11),endAt=finish} end\nend\nif not state.source or #state.small<2 or #state.large<6 or state.drawnFor==state.source.at then self.used=true return end\nlocal resolve=state.source.endAt or now+5000\nfor _,p in ipairs(state.small) do resolve=math.max(resolve,p.endAt or resolve) end\nfor _,p in ipairs(state.large) do resolve=math.max(resolve,p.endAt or resolve) end\nstate.expiresAt=resolve+650\ndeleteDraws()\nlocal hazards={}\nfor _,p in ipairs(state.small) do hazards[#hazards+1]=p end\nfor _,p in ipairs(state.large) do hazards[#hazards+1]=p end\nlocal candidates={}\nlocal half=20.0\nlocal landingRadius=22.0\nfor deg=0,358,2 do\n local a=math.rad(deg)\n local ux=math.sin(a)\n local uz=-math.cos(a)\n local x=state.source.x+ux*landingRadius\n local z=state.source.z+uz*landingRadius\n local clearance=math.min(half-math.abs(x-state.source.x),half-math.abs(z-state.source.z))\n for _,h in ipairs(hazards) do\n  local hx=x-h.x\n  local hz=z-h.z\n  clearance=math.min(clearance,math.sqrt(hx*hx+hz*hz)-h.radius)\n end\n local nearSmall=false\n for _,s in ipairs(state.small) do\n  local sx=x-s.x\n  local sz=z-s.z\n  if sx*sx+sz*sz<=144 then nearSmall=true break end\n end\n if nearSmall then candidates[#candidates+1]={x=x,y=state.source.y,z=z,ux=ux,uz=uz,clearance=clearance} end\nend\ntable.sort(candidates,function(a,b) return a.clearance>b.clearance end)\nlocal guides={}\nfor _,c in ipairs(candidates) do\n if c.clearance>0.65 then\n  local separated=true\n  for _,g in ipairs(guides) do if c.ux*g.safe.ux+c.uz*g.safe.uz>0 then separated=false break end end\n  if separated then\n   guides[#guides+1]={safe=c,pre={x=state.source.x+c.ux*2.0,y=state.source.y,z=state.source.z+c.uz*2.0},clearance=c.clearance}\n   if #guides>=2 then break end\n  end\n end\nend\nstate.guides=guides\nstate.drawnFor=state.source.at\nif #guides==0 then self.used=true return end\nlocal life=math.max(500,math.floor(state.expiresAt-now))\nlocal safeDrawer=TensorCore.getStaticFlatDrawer(GUI:ColorConvertFloat4ToU32(0.10,1.00,0.18,0.90))\nlocal preDrawer=TensorCore.getStaticFlatDrawer(GUI:ColorConvertFloat4ToU32(0.30,1.00,0.55,0.94))\nfor _,g in ipairs(guides) do\n local u=safeDrawer:addTimedCircle(life,g.safe.x,g.safe.y,g.safe.z,1.8,0,false,true)\n if u then state.drawUUIDs[#state.drawUUIDs+1]=u end\n local p=preDrawer:addTimedCircle(life,g.pre.x,g.pre.y,g.pre.z,1.0,0,false,true)\n if p then state.drawUUIDs[#state.drawUUIDs+1]=p end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"0f92d8d8-0f6c-7c3b-815f-be94f53cd665",
								true,
							},
						},
						name = "Build early 20y KB safe spots",
						uuid = "60ff6afe-65f3-107d-b146-5a590d2e8fc0",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.aoeID == 37388 or eventArgs.aoeID == 37389 or eventArgs.aoeID == 37390",
						dequeueIfLuaFalse = true,
						name = "Barrel or cactus tell",
						uuid = "0f92d8d8-0f6c-7c3b-815f-be94f53cd665",
						version = 3,
					},
				},
			},
			eventType = 18,
			name = "[Tender Valley] Barrel Breaker KB Safe + Player Arrow",
			timeout = 10,
			uuid = "27ecbd79-ddbf-6a87-a234-27a306fcb773",
			version = 2,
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
						actionLua = "local state=data.tenderValleyLabyrinth or {}\ndata.tenderValleyLabyrinth=state\nlocal function clearDraws()\n for _,u in ipairs(state.drawUUIDs or {}) do if u then Argus.deleteTimedShape(u) end end\n for _,u in ipairs(state.textUUIDs or {}) do if u then AnyoneCore.removeTimedWorldText(u) end end\n state.drawUUIDs={}\n state.textUUIDs={}\nend\nlocal a1=tonumber(eventArgs.a1) or 0\nlocal a2=tonumber(eventArgs.a2) or 0\nlocal a3=tonumber(eventArgs.a3) or 0\nif state.solved and a1==2 and a2==4 and a3==4 then\n clearDraws()\n state.armedUntil=nil\n state.solved=false\n state.patternKey=nil\n self.used=true\n return\nend\nlocal key=a3*65536+a2\nlocal patterns={\n [16777344]={entry={x=6,z=2},goal={x=-10,z=-10}},\n [67109376]={entry={x=2,z=-6},goal={x=10,z=10}},\n [268437504]={entry={x=-2,z=6},goal={x=10,z=-10}},\n [131073]={entry={x=-6,z=-2},goal={x=-10,z=10}},\n}\nlocal pattern=patterns[key]\nif not pattern then self.used=true return end\nclearDraws()\nlocal center=state.center or {x=-130,y=-170,z=-554}\nlocal y=(center.y or -170)+0.03\nlocal entryPos={x=center.x+pattern.entry.x,y=y,z=center.z+pattern.entry.z}\nlocal goalPos={x=center.x+pattern.goal.x,y=y,z=center.z+pattern.goal.z}\nlocal life=15500\nlocal entryColor=GUI:ColorConvertFloat4ToU32(0.10,1.00,0.25,0.88)\nlocal goalColor=GUI:ColorConvertFloat4ToU32(0.10,0.82,1.00,0.88)\nlocal entry=TensorCore.getStaticFlatDrawer(entryColor)\nlocal goal=TensorCore.getStaticFlatDrawer(goalColor)\nlocal u=entry:addTimedCenteredRect(life,entryPos.x,y,entryPos.z,4,4,0,0,false,true)\nif u then state.drawUUIDs[#state.drawUUIDs+1]=u end\nu=goal:addTimedCenteredRect(life,goalPos.x,y,goalPos.z,4,4,0,0,false,true)\nif u then state.drawUUIDs[#state.drawUUIDs+1]=u end\nlocal heading=TensorCore.getHeadingToTarget(center,entryPos)\nu=entry:addTimedArrow(life,center.x,y,center.z,heading,4.5,0.55,1.5,1.35,0,false)\nif u then state.drawUUIDs[#state.drawUUIDs+1]=u end\nu=AnyoneCore.addTimedWorldText(life,\"START\",entryPos,entryColor,true,1.6)\nif u then state.textUUIDs[#state.textUUIDs+1]=u end\nu=AnyoneCore.addTimedWorldText(life,\"O SAFE\",goalPos,goalColor,true,1.6)\nif u then state.textUUIDs[#state.textUUIDs+1]=u end\nstate.solved=true\nstate.patternKey=key\nself.used=true",
						conditions = 
						{
							
							{
								"77b92825-bd38-bc10-b5ec-7b18125ad29a",
								true,
							},
						},
						name = "Draw Labyrinth start and O cubes",
						uuid = "7339e681-22a2-f53a-9f28-718534551910",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local state=data.tenderValleyLabyrinth\nif not state or type(state.armedUntil)~=\"number\" or Now()>state.armedUntil then return false end\nlocal a1=tonumber(eventArgs.a1) or 0\nlocal a2=tonumber(eventArgs.a2) or 0\nlocal a3=tonumber(eventArgs.a3) or 0\nif state.solved then\n return a1==2 and a2==4 and a3==4\nend\nif a1~=1 then return false end\nlocal key=a3*65536+a2\nreturn key==16777344 or key==67109376 or key==268437504 or key==131073",
						dequeueIfLuaFalse = true,
						name = "Packed Labyrinth pattern or cleanup while armed",
						uuid = "77b92825-bd38-bc10-b5ec-7b18125ad29a",
						version = 3,
					},
				},
			},
			eventType = 14,
			name = "[Tender Valley] Greatest Labyrinth Safe Cubes",
			timeout = 18,
			uuid = "d66b87c0-286e-67b3-8200-704fd6472b1a",
			version = 2,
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
						actionLua = "local player=TensorCore.mGetPlayer()\nif not player or not player.pos then self.used=true return end\nlocal state=data.pilgrim99 or {} data.pilgrim99=state\nfor _,uuid in ipairs(state.drainDraws or {}) do if uuid then Argus.deleteTimedShape(uuid) end end\nstate.drainDraws={}\nlocal id=eventArgs.spellID\nlocal light=id==44088 or id==44089\nlocal first=id==44088 or id==44091\nlocal points\nlocal call\nif light then\n points={{x=-604.414,z=-287.327},{x=-587.827,z=-309.586},{x=-581.436,z=-292.284},{x=-596.630,z=-303.435},{x=-610.436,z=-303.370}}\n call=first and \"Light first, then dark\" or \"Switch to Light\"\nelse\n points={{x=-612.173,z=-290.414},{x=-595.586,z=-312.673},{x=-618.564,z=-307.716},{x=-589.564,z=-296.630},{x=-603.370,z=-296.564}}\n call=first and \"Dark first, then light\" or \"Switch to Dark\"\nend\nlocal best,bestD\nfor _,p in ipairs(points) do local dx=p.x-player.pos.x local dz=p.z-player.pos.z local d=dx*dx+dz*dz if not bestD or d<bestD then bestD=d best=p end end\nlocal lifetime=math.max(1500,math.floor(((tonumber(eventArgs.channelTimeMax) or (first and 7 or 12))+0.5)*1000))\nlocal green=GUI:ColorConvertFloat4ToU32(0.10,1.0,0.20,0.90)\nlocal drawer=TensorCore.getStaticFlatDrawer(green)\nlocal dot=drawer:addTimedCircle(lifetime,best.x,player.pos.y+0.03,best.z,1.4,0,false,true)\nif dot then table.insert(state.drainDraws,dot) end\nlocal distance=math.sqrt(bestD)\nif distance>2.5 then local heading=TensorCore.getHeadingToTarget(player.pos,{x=best.x,y=player.pos.y,z=best.z}) local arrow=drawer:addTimedArrow(lifetime,player.pos.x,player.pos.y+0.03,player.pos.z,heading,math.max(1,distance-2.5),0.38,2.5,1.1,0,false) if arrow then table.insert(state.drainDraws,arrow) end end\nTensorCore.addAlertText(3500,call,1.4,2,true,90)\nstate.drainWant=light and 4560 or 4559\nself.used=true",
						conditions = 
						{
							
							{
								"b2e8316c-84a9-0c12-bd9a-76ebb8854be7",
								true,
							},
							
							{
								"61b10af3-2f87-179d-a183-d9f080f345ce",
								true,
							},
						},
						name = "Call and mark required vengeance color",
						uuid = "239c1997-be23-3828-bb20-c3c3e6c9f27b",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1290,
							1333,
						},
						name = "Pilgrim 99 / Final Verse",
						uuid = "b2e8316c-84a9-0c12-bd9a-76ebb8854be7",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "Drain Aether sequence",
						spellIDList = 
						{
							44088,
							44089,
							44091,
							44093,
						},
						uuid = "61b10af3-2f87-179d-a183-d9f080f345ce",
						version = 3,
					},
				},
			},
			eventType = 3,
			name = "[Pilgrim 99] Drain Aether Color Guidance",
			uuid = "a449fd02-6725-1eef-8ea6-223e3725afd8",
			version = 2,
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
						actionLua = "local id=eventArgs.spellID\nlocal player=TensorCore.mGetPlayer()\nlocal bait=id==44061 or id==44068\nlocal call=bait and \"Keep moving, bait puddles\" or \"Stop moving\"\nTensorCore.addAlertText(3800,call,1.45,bait and 2 or 3,true,95)\nif bait and player then local state=data.pilgrim99 or {} data.pilgrim99=state if state.baitDraw then Argus.deleteTimedShape(state.baitDraw) end local lifetime=math.max(1000,math.floor(((tonumber(eventArgs.channelTimeMax) or 6)+0.3)*1000)) state.baitDraw=TensorCore.getMoogleDrawer():addTimedCircleOnEnt(lifetime,player.id,6,0,false,true) end\nself.used=true",
						conditions = 
						{
							
							{
								"0c107925-ebc3-5d7f-8126-a93fd0821887",
								true,
							},
							
							{
								"d1a82154-f9d4-4d32-a6db-261937a3737e",
								true,
							},
						},
						name = "Call movement rule",
						uuid = "d4868234-708e-039a-88dd-727dd6d5b25d",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1290,
							1333,
						},
						name = "Pilgrim 99 / Final Verse",
						uuid = "0c107925-ebc3-5d7f-8126-a93fd0821887",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "Ball of Fire or Chains",
						spellIDList = 
						{
							44061,
							44068,
							44063,
							44069,
						},
						uuid = "d1a82154-f9d4-4d32-a6db-261937a3737e",
						version = 3,
					},
				},
			},
			eventType = 3,
			name = "[Pilgrim 99] Puddle Bait / Stand Still TTS",
			uuid = "6d0f09f7-770b-294a-93dd-22ebeeb48f9d",
			version = 2,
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
						actionLua = "local player=TensorCore.mGetPlayer()\nif not player or not player.pos then self.used=true return end\nlocal state=data.pilgrim99 or {} data.pilgrim99=state\nlocal now=Now()\nlocal bounds=state.bounds\nif not bounds or type(bounds.startedAt)~=\"number\" or now-bounds.startedAt>25000 or #(bounds.casts or {})>=12 then\n if bounds then for _,uuid in ipairs(bounds.draws or {}) do if uuid then Argus.deleteTimedShape(uuid) end end end\n bounds={casts={},draws={},startedAt=now,keys={}}\n state.bounds=bounds\nend\nbounds.casts=bounds.casts or {}\nbounds.draws=bounds.draws or {}\nbounds.keys=bounds.keys or {}\nlocal startAt=tonumber(eventArgs.startTime) or now\nif startAt<=0 or math.abs(now-startAt)>20000 then startAt=now end\nlocal activation=startAt+((tonumber(eventArgs.duration) or 3)*1000)\nlocal x=tonumber(eventArgs.x) or 0\nlocal z=tonumber(eventArgs.z) or 0\nlocal key=math.floor(x*100+0.5)..\":\"..math.floor(z*100+0.5)..\":\"..math.floor(activation/10)\nif not bounds.keys[key] then\n bounds.keys[key]=true\n table.insert(bounds.casts,{x=x,y=tonumber(eventArgs.y) or player.pos.y,z=z,activation=activation})\nend\nif #bounds.casts>=12 then\n table.sort(bounds.casts,function(a,b) return a.activation<b.activation end)\n local a=bounds.casts[#bounds.casts-1]\n local b=bounds.casts[#bounds.casts]\n local ax=a.x+600 local az=a.z+300 local ad=math.sqrt(ax*ax+az*az)\n local bx=b.x+600 local bz=b.z+300 local bd=math.sqrt(bx*bx+bz*bz)\n if ad>0.1 and bd>0.1 then\n  local dx=ax/ad+bx/bd\n  local dz=az/ad+bz/bd\n  local d=math.sqrt(dx*dx+dz*dz)\n  if d<=0.1 then dx=bx/bd dz=bz/bd d=1 end\n  local target={x=-600+dx/d*11,y=b.y,z=-300+dz/d*11}\n  for _,uuid in ipairs(bounds.draws) do if uuid then Argus.deleteTimedShape(uuid) end end\n  bounds.draws={}\n  local lifetime=math.max(1200,math.floor(math.max(a.activation,b.activation)+3000-now))\n  local green=GUI:ColorConvertFloat4ToU32(0.10,1.0,0.20,0.90)\n  local drawer=TensorCore.getStaticFlatDrawer(green)\n  local dot=drawer:addTimedCircle(lifetime,target.x,target.y+0.03,target.z,1.35,0,false,true)\n  if dot then table.insert(bounds.draws,dot) end\n  local dist=TensorCore.getDistance2d(player.pos,target)\n  if dist and dist>2.5 then\n   local h=TensorCore.getHeadingToTarget(player.pos,target)\n   local arrow=drawer:addTimedArrow(lifetime,player.pos.x,player.pos.y+0.03,player.pos.z,h,math.max(1,dist-2.5),0.38,2.5,1.1,0,false)\n   if arrow then table.insert(bounds.draws,arrow) end\n  end\n  if not bounds.called then TensorCore.addAlertText(2600,\"Exit between final blasts\",1.25,1,true,90) bounds.called=true end\n end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"ebeb98c0-3c23-86af-bc04-04318cf682a8",
								true,
							},
							
							{
								"c8ab34fb-522a-2bc1-a527-43cfeb95628b",
								true,
							},
						},
						name = "Mark gap between final Bounds blasts",
						uuid = "b67e9529-2d9a-0f31-bb35-e9de58f9060e",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1290,
							1333,
						},
						name = "Pilgrim 99 / Final Verse",
						uuid = "ebeb98c0-3c23-86af-bc04-04318cf682a8",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.aoeID == 44083",
						dequeueIfLuaFalse = true,
						name = "Bounds rotating circle",
						uuid = "c8ab34fb-522a-2bc1-a527-43cfeb95628b",
						version = 3,
					},
				},
			},
			eventType = 18,
			name = "[Pilgrim 99] Bounds of Sin Exit Spot",
			uuid = "896ecf4e-9dda-dae7-9005-9f2057a9f888",
			version = 2,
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
						actionLua = "local state=data.pilgrim99 or {} data.pilgrim99=state state.spinelashTarget=eventArgs.entityID state.spinelashAt=Now() self.used=true",
						conditions = 
						{
							
							{
								"e33a3390-fd5d-a7cc-91c6-e5679d3d81cf",
								true,
							},
							
							{
								"cca07f26-88e0-4617-9b5e-bf45fa7b856a",
								true,
							},
						},
						name = "Store Spinelash marked player",
						uuid = "505edd5f-27f2-ca11-90f3-a0d87bf9f0eb",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1290,
							1333,
						},
						name = "Pilgrim 99 / Final Verse",
						uuid = "e33a3390-fd5d-a7cc-91c6-e5679d3d81cf",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.markerID == 234",
						dequeueIfLuaFalse = true,
						name = "Spinelash target icon",
						uuid = "cca07f26-88e0-4617-9b5e-bf45fa7b856a",
						version = 3,
					},
				},
			},
			eventType = 4,
			name = "[Pilgrim 99] Spinelash Marker Capture",
			uuid = "e13bed3c-692a-2356-ae23-3820939d09ee",
			version = 2,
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
						actionLua = "local state=data.pilgrim99\nlocal boss=TensorCore.mGetEntity(eventArgs.entityID)\nlocal target=state and TensorCore.mGetEntity(state.spinelashTarget)\nif not state or not boss or not boss.pos or not target or not target.pos then self.used=true return end\nfor _,uuid in ipairs(state.spinelashDraws or {}) do if uuid then Argus.deleteTimedShape(uuid) end end state.spinelashDraws={}\nlocal lifetime=math.max(1000,math.floor(((tonumber(eventArgs.channelTimeMax) or 2)+2.2)*1000))\nlocal h=TensorCore.getHeadingToTarget(boss.pos,target.pos)\nlocal danger=TensorCore.getMoogleDrawer()\nlocal rect=danger:addTimedRect(lifetime,boss.pos.x,boss.pos.y,boss.pos.z,60,4,h,0,false,true)\nif rect then table.insert(state.spinelashDraws,rect) end\nlocal player=TensorCore.mGetPlayer()\nif player and player.id==target.id then\n local laneX=math.abs(player.pos.x+593)<=math.abs(player.pos.x+607) and -593 or -607\n local laneZ=math.max(-313.5,math.min(-286.5,player.pos.z))\n local green=GUI:ColorConvertFloat4ToU32(0.10,1.0,0.20,0.92) local safe=TensorCore.getStaticFlatDrawer(green)\n local dot=safe:addTimedCircle(lifetime,laneX,player.pos.y+0.03,laneZ,1.25,0,false,true) if dot then table.insert(state.spinelashDraws,dot) end\n local line=safe:addTimedLine(lifetime,laneX,player.pos.y+0.03,-313.5,laneX,player.pos.y+0.03,-286.5,0.35,0.7,0) if line then table.insert(state.spinelashDraws,line) end\n TensorCore.addAlertText(3300,\"Bait laser on gold line\",1.35,2,true,90)\nend\nself.used=true",
						conditions = 
						{
							
							{
								"1858e218-bee8-fae8-a1d3-4b032dee6a60",
								true,
							},
							
							{
								"9eb8596e-00e5-179a-ab53-15c1d92b13b5",
								true,
							},
							
							{
								"b0622157-2810-b3f4-a961-db6dc7431e8e",
								true,
							},
						},
						name = "Draw Spinelash bait lane and cleave",
						uuid = "bd22ea40-0d85-f384-a55c-3f9aed4aa3af",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1290,
							1333,
						},
						name = "Pilgrim 99 / Final Verse",
						uuid = "1858e218-bee8-fae8-a1d3-4b032dee6a60",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "Spinelash",
						spellIDList = 
						{
							44085,
							44086,
						},
						uuid = "9eb8596e-00e5-179a-ab53-15c1d92b13b5",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local s=data.pilgrim99\nreturn s and s.spinelashTarget and Now()-(s.spinelashAt or 0)<8000",
						name = "Spinelash target known",
						uuid = "b0622157-2810-b3f4-a961-db6dc7431e8e",
						version = 3,
					},
				},
			},
			eventType = 3,
			name = "[Pilgrim 99] Spinelash Safe Gold Line & Cleave",
			uuid = "579d2330-1fb7-a4a8-a37e-fc7a737a8fda",
			version = 2,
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
						actionLua = "local state=data.pilgrim99 or {} data.pilgrim99=state local now=Now()\nif not state.blaze or #(state.blaze.crystals or {})>=8 or now-(state.blaze.startedAt or 0)>25000 then if state.blaze then for _,uuid in ipairs(state.blaze.draws or {}) do if uuid then Argus.deleteTimedShape(uuid) end end end state.blaze={crystals={},draws={},startedAt=now} end\nlocal id=eventArgs.spellID state.blaze.dir=(id==44074 or id==44076) and \"h\" or \"v\" state.blaze.modeAt=now self.used=true",
						conditions = 
						{
							
							{
								"9d92cc1d-2e8c-c99f-a0c5-ee54ac40d162",
								true,
							},
							
							{
								"9b387185-6ccb-bf47-aae3-9c77a930f6a5",
								true,
							},
						},
						name = "Capture crystal travel direction",
						uuid = "7ecd2787-cd42-245f-9524-e26155cc0d0c",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1290,
							1333,
						},
						name = "Pilgrim 99 / Final Verse",
						uuid = "9d92cc1d-2e8c-c99f-a0c5-ee54ac40d162",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "Abyssal Blaze orientation",
						spellIDList = 
						{
							44074,
							44075,
						},
						uuid = "9b387185-6ccb-bf47-aae3-9c77a930f6a5",
						version = 3,
					},
				},
			},
			eventType = 3,
			name = "[Pilgrim 99] Abyssal Blaze Direction Capture",
			uuid = "51e332dd-f037-e595-9ab8-5aad9857c765",
			version = 2,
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
						actionLua = "local state=data.pilgrim99 or {} data.pilgrim99=state local now=Now()\nif not state.blaze or #(state.blaze.crystals or {})>=8 or now-(state.blaze.startedAt or 0)>25000 then if state.blaze then for _,uuid in ipairs(state.blaze.draws or {}) do if uuid then Argus.deleteTimedShape(uuid) end end end state.blaze={crystals={},draws={},startedAt=now} end\nlocal id=eventArgs.spellID state.blaze.dir=(id==44074 or id==44076) and \"h\" or \"v\" state.blaze.modeAt=now self.used=true",
						conditions = 
						{
							
							{
								"37d45233-3887-14f8-bea1-4c8ff3329789",
								true,
							},
							
							{
								"edbbb531-a680-4736-a969-dfb7f80fdf6f",
								true,
							},
						},
						name = "Update crystal travel direction",
						uuid = "db9a2e26-d12e-c89b-8503-18571d8309ce",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1290,
							1333,
						},
						name = "Pilgrim 99 / Final Verse",
						uuid = "37d45233-3887-14f8-bea1-4c8ff3329789",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "Abyssal Blaze instant orientation",
						spellIDList = 
						{
							44076,
							44077,
						},
						uuid = "edbbb531-a680-4736-a969-dfb7f80fdf6f",
						version = 3,
					},
				},
			},
			eventType = 2,
			name = "[Pilgrim 99] Abyssal Blaze Direction Switch",
			uuid = "8574c7f9-8061-62e7-a7c4-72b738fe2bd6",
			version = 2,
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
						actionLua = "local state=data.pilgrim99 local blaze=state and state.blaze local ent=TensorCore.mGetEntity(eventArgs.entityID)\nif not blaze or not blaze.dir or not ent or not ent.pos then self.used=true return end\nblaze.crystals=blaze.crystals or {} table.insert(blaze.crystals,{x=ent.pos.x,z=ent.pos.z,dir=blaze.dir})\nif #blaze.crystals>=8 then\n for _,uuid in ipairs(blaze.draws or {}) do if uuid then Argus.deleteTimedShape(uuid) end end blaze.draws={}\n local candidates={{x=-605.75,z=-313,name=\"Northwest\"},{x=-594.25,z=-313,name=\"Northeast\"},{x=-594.25,z=-287,name=\"Southeast\"},{x=-605.75,z=-287,name=\"Southwest\"}}\n local safePoints={}\n for _,p in ipairs(candidates) do local unsafe=false for _,c in ipairs(blaze.crystals) do if (c.dir==\"h\" and math.abs(p.z-c.z)<=5) or (c.dir==\"v\" and math.abs(p.x-c.x)<=5) then unsafe=true break end end if not unsafe then table.insert(safePoints,p) end end\n if #safePoints>0 then\n  local player=TensorCore.mGetPlayer() local best=safePoints[1]\n  if player then local bestD for _,p in ipairs(safePoints) do local dx=p.x-player.pos.x local dz=p.z-player.pos.z local d=dx*dx+dz*dz if not bestD or d<bestD then bestD=d best=p end end end\n  local y=player and player.pos.y or ent.pos.y local green=GUI:ColorConvertFloat4ToU32(0.10,1.0,0.20,0.92) local drawer=TensorCore.getStaticFlatDrawer(green)\n  local dot=drawer:addTimedCircle(18000,best.x,y+0.03,best.z,1.5,0,false,true) if dot then table.insert(blaze.draws,dot) end\n  if player then local dist=TensorCore.getDistance2d(player.pos,{x=best.x,y=y,z=best.z}) if dist and dist>2.5 then local h=TensorCore.getHeadingToTarget(player.pos,{x=best.x,y=y,z=best.z}) local a=drawer:addTimedArrow(18000,player.pos.x,player.pos.y+0.03,player.pos.z,h,math.max(1,dist-2.5),0.38,2.5,1.1,0,false) if a then table.insert(blaze.draws,a) end end end\n  TensorCore.addAlertText(3000,best.name..\" safe\",1.3,1,true,90)\n end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"ed7b5fec-9c45-4036-ac1d-781f0a11c697",
								true,
							},
							
							{
								"3158ed39-c4a5-a30a-9b44-c65beef1837a",
								true,
							},
						},
						name = "Solve crystal safe corner",
						uuid = "18d304a6-1e0d-e304-b4ea-4b2f9eab443b",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1290,
							1333,
						},
						name = "Pilgrim 99 / Final Verse",
						uuid = "ed7b5fec-9c45-4036-ac1d-781f0a11c697",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.entityContentID == 2014832",
						dequeueIfLuaFalse = true,
						name = "Abyssal crystal event object",
						uuid = "3158ed39-c4a5-a30a-9b44-c65beef1837a",
						version = 3,
					},
				},
			},
			eventType = 5,
			name = "[Pilgrim 99] Abyssal Blaze Safe Corner",
			uuid = "0573eefc-77aa-aaf8-abc1-39f189911cfd",
			version = 2,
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
						actionLua = "local state=data.pilgrim99\nif state then for _,uuid in ipairs(state.drainDraws or {}) do if uuid then Argus.deleteTimedShape(uuid) end end if state.baitDraw then Argus.deleteTimedShape(state.baitDraw) end for _,uuid in ipairs((state.bounds and state.bounds.draws) or {}) do if uuid then Argus.deleteTimedShape(uuid) end end for _,uuid in ipairs(state.spinelashDraws or {}) do if uuid then Argus.deleteTimedShape(uuid) end end for _,uuid in ipairs((state.blaze and state.blaze.draws) or {}) do if uuid then Argus.deleteTimedShape(uuid) end end end data.pilgrim99=nil self.used=true",
						name = "Remove all Pilgrim guidance",
						uuid = "e9f7186e-4dda-e2b6-a675-be417b72217f",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
			},
			eventType = 11,
			name = "[Pilgrim 99] Map Cleanup",
			uuid = "18c97503-c45b-1417-9d4b-c03a56e559be",
			version = 2,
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
						actionLua = "local state=(eventArgs.oldData or {}).pilgrim99\nif state then for _,uuid in ipairs(state.drainDraws or {}) do if uuid then Argus.deleteTimedShape(uuid) end end if state.baitDraw then Argus.deleteTimedShape(state.baitDraw) end for _,uuid in ipairs((state.bounds and state.bounds.draws) or {}) do if uuid then Argus.deleteTimedShape(uuid) end end for _,uuid in ipairs(state.spinelashDraws or {}) do if uuid then Argus.deleteTimedShape(uuid) end end for _,uuid in ipairs((state.blaze and state.blaze.draws) or {}) do if uuid then Argus.deleteTimedShape(uuid) end end end self.used=true",
						name = "Remove all Pilgrim guidance from old state",
						uuid = "8ed95a2f-447c-78c9-81d4-07ae3246e03f",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
			},
			eventType = 9,
			name = "[Pilgrim 99] Wipe Cleanup",
			uuid = "cd7d49be-c2ab-3a69-a2d6-8eee4e6f3259",
			version = 2,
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
						actionLua = "local state=data.tenderValleyLabyrinth or {}\nfor _,u in ipairs(state.drawUUIDs or {}) do if u then Argus.deleteTimedShape(u) end end\nfor _,u in ipairs(state.textUUIDs or {}) do if u then AnyoneCore.removeTimedWorldText(u) end end\nstate.drawUUIDs={}\nstate.textUUIDs={}\nstate.solved=false\nstate.patternKey=nil\nlocal ent=TensorCore.mGetEntity(eventArgs.entityID)\nif ent and ent.pos then\n state.center={x=ent.pos.x,y=ent.pos.y,z=ent.pos.z}\nelse\n state.center={x=-130,y=-170,z=-554}\nend\nstate.armedUntil=Now()+20000\ndata.tenderValleyLabyrinth=state\nself.used=true",
						conditions = 
						{
							
							{
								"35640b00-ab05-1c9e-af37-b7fd49716336",
								true,
							},
						},
						name = "Arm labyrinth pattern capture",
						uuid = "20a19bf2-12d5-6ea1-abcb-2bd8cb5453ab",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.spellID == 36745",
						dequeueIfLuaFalse = true,
						name = "Greatest Labyrinth cast",
						uuid = "35640b00-ab05-1c9e-af37-b7fd49716336",
						version = 3,
					},
				},
			},
			eventType = 3,
			name = "[Tender Valley] Greatest Labyrinth Arm + Reset",
			uuid = "bdc7bf1f-8519-afc8-ae5a-b4b8a5e24ebd",
			version = 2,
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
						actionLua = "local state=data.tenderValleyBarrelBreaker\nlocal now=Now()\nlocal function clearArrows()\n if not state then return end\n if state.arrow then Argus.deleteTimedShape(state.arrow); state.arrow=nil end\n if state.walkArrow then Argus.deleteTimedShape(state.walkArrow); state.walkArrow=nil end\n state.arrowColorKey=nil\nend\nif not state or not state.source or not state.guides or #state.guides==0 or not state.arrowExpiresAt or now>state.arrowExpiresAt then\n clearArrows()\n self.used=true\n return\nend\nif state.lastArrowUpdate and now-state.lastArrowUpdate<50 then self.used=true return end\nstate.lastArrowUpdate=now\nlocal player=TensorCore.mGetPlayer()\nif not player or not player.pos then self.used=true return end\nlocal nearest=nil\nlocal nearestD2=math.huge\nfor _,g in ipairs(state.guides) do\n local gx=g.pre.x-player.pos.x\n local gz=g.pre.z-player.pos.z\n local gd2=gx*gx+gz*gz\n if gd2<nearestD2 then nearestD2=gd2; nearest=g end\nend\nif not nearest then clearArrows(); self.used=true return end\nlocal life=math.max(150,math.floor(state.arrowExpiresAt-now))\nlocal walkDistance=math.sqrt(nearestD2)\nif walkDistance>1.5 then\n local total=math.min(11.0,walkDistance)\n local tip=math.min(1.7,total*0.35)\n local base=math.max(0.6,total-tip)\n local walkDrawer=TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(1.00,0.82,0.10,0.94))\n walkDrawer.colorOutline=4294967295\n local walkHeading=TensorCore.getHeadingToTarget(player.pos,nearest.pre)\n local walkOK=false\n if state.walkArrow then walkOK=walkDrawer:updateTimedArrowOnEnt(state.walkArrow,life,player,base,0.22,tip,0.70,nil,0,false,walkHeading,true) end\n if not walkOK then state.walkArrow=walkDrawer:addTimedArrowOnEnt(life,player,base,0.22,tip,0.70,nil,0,false,walkHeading,true) end\n walkDrawer.colorOutline=nil\nelseif state.walkArrow then\n Argus.deleteTimedShape(state.walkArrow)\n state.walkArrow=nil\nend\nlocal px=player.pos.x\nlocal pz=player.pos.z\nlocal dx=px-state.source.x\nlocal dz=pz-state.source.z\nlocal d=math.sqrt(dx*dx+dz*dz)\nlocal ux,uz\nif d>0.05 then\n ux=dx/d\n uz=dz/d\nelse\n ux=nearest.safe.ux\n uz=nearest.safe.uz\nend\nlocal landing={x=px+ux*20.0,y=player.pos.y,z=pz+uz*20.0}\nlocal valid=false\nfor _,g in ipairs(state.guides) do\n local sx=landing.x-g.safe.x\n local sz=landing.z-g.safe.z\n if sx*sx+sz*sz<=9 then valid=true break end\nend\nlocal colorKey=valid and 1 or 0\nif state.arrow and state.arrowColorKey~=colorKey then\n Argus.deleteTimedShape(state.arrow)\n state.arrow=nil\nend\nstate.arrowColorKey=colorKey\nlocal color=valid and GUI:ColorConvertFloat4ToU32(0.10,1.00,0.18,0.90) or GUI:ColorConvertFloat4ToU32(0.10,0.85,1.00,0.90)\nlocal kbDrawer=TensorCore.getStaticDrawer(color)\nkbDrawer.colorOutline=4294967295\nlocal kbHeading=TensorCore.getHeadingToTarget(player.pos,landing)\nlocal kbOK=false\nif state.arrow then kbOK=kbDrawer:updateTimedArrowOnEnt(state.arrow,life,player,17.8,0.36,2.2,1.00,nil,0,false,kbHeading,true) end\nif not kbOK then state.arrow=kbDrawer:addTimedArrowOnEnt(life,player,17.8,0.36,2.2,1.00,nil,0,false,kbHeading,true) end\nkbDrawer.colorOutline=nil\nself.used=true",
						conditions = 
						{
							
							{
								"3a36f625-033b-8974-8e7a-8c9ea123ce21",
								true,
							},
						},
						name = "Draw walk cue and full 20y KB projection",
						uuid = "baac14f1-0fb8-a06f-8a08-f70ce087e2e7",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local state=data.tenderValleyBarrelBreaker\nreturn not not (state and state.source and state.guides and #state.guides>0 and state.arrowExpiresAt and Now()<=state.arrowExpiresAt)",
						dequeueIfLuaFalse = true,
						name = "Active Barrel Breaker arrows",
						uuid = "3a36f625-033b-8974-8e7a-8c9ea123ce21",
						version = 3,
					},
				},
			},
			name = "[Tender Valley] Barrel Breaker Walk + 20y KB Arrows",
			throttleTime = 50,
			timeout = 1,
			uuid = "514baa45-d2d9-a03d-b745-8db20c6daf86",
			version = 2,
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
						actionLua = "local cid=tonumber(eventArgs.entityContentID)\nlocal now=Now()\nlocal ent=TensorCore.mGetEntity(eventArgs.entityID)\nif not ent or not ent.pos then self.used=true return end\nlocal state=data.tenderValleyBarrelBreaker\nif not state then\n state={small={},large={},source=nil,lastSeenAt=nil,drawUUIDs={},guides=nil,expiresAt=nil,drawnFor=nil,armedSmall={},armedLarge={}}\n data.tenderValleyBarrelBreaker=state\nend\nstate.armedSmall=state.armedSmall or {}\nstate.armedLarge=state.armedLarge or {}\nif not state.armedAt or now-state.armedAt>1000 then\n state.armedSmall={}\n state.armedLarge={}\nend\nstate.armedAt=now\nstate.lastSeenAt=now\nlocal list=cid==2014192 and state.armedSmall or state.armedLarge\nlocal id=tonumber(eventArgs.entityID)\nfor _,p in ipairs(list) do\n if p.id==id then\n  p.x=ent.pos.x\n  p.y=ent.pos.y+0.03\n  p.z=ent.pos.z\n  self.used=true\n  return\n end\nend\nlist[#list+1]={id=id,x=ent.pos.x,y=ent.pos.y+0.03,z=ent.pos.z,radius=cid==2014192 and 6 or 11}\nself.used=true",
						conditions = 
						{
							
							{
								"21bd511a-0f2d-c47d-8fee-c207421ca70e",
								true,
							},
						},
						name = "Cache active cactus geometry",
						uuid = "13871e0a-efaa-3e59-bd35-ea874e92159d",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return tonumber(eventArgs.a2)==1 and tonumber(eventArgs.a3)==2 and tonumber(eventArgs.a4)==0 and (tonumber(eventArgs.entityContentID)==2014192 or tonumber(eventArgs.entityContentID)==2014193)",
						dequeueIfLuaFalse = true,
						name = "Active Barrel cactus object",
						uuid = "21bd511a-0f2d-c47d-8fee-c207421ca70e",
						version = 3,
					},
				},
			},
			eventType = 19,
			name = "[Tender Valley] Barrel Breaker Early Cactus Capture",
			uuid = "09b1f089-e74d-6e90-a54f-ad52527e4d58",
			version = 2,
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
						actionLua = "self.used=true\nlocal a=eventArgs\nlocal id=a.entityID\nlocal model=Argus.getEntityModel(id)\nif model~=12708 and model~=12709 then return end\nlocal now=Now()\nlocal s=data.nierTwins\nif not s or now>s.untilAt or (id~=s.h and id~=s.g) then\n    s={}\n    for k,e in pairs(TensorCore.entityList(\"contentid=9988;9989\")) do\n        local m=Argus.getEntityModel(k)\n        if e.contentid==9988 and m==12709 then s.h=k end\n        if e.contentid==9989 and m==12708 then s.g=k end\n    end\n    if not s.h or not s.g or (s.h~=id and s.g~=id) then return end\n    data.nierTwins=s\nend\ns.lance=id\ns.hint=now+4700\ns.untilAt=now+65000\ns.candidate=nil",
						conditions = 
						{
							
							{
								"4f81385b-c6a4-0188-8267-d8a28e064338",
								true,
							},
							
							{
								"8cd4da23-0ab1-49d4-be14-101cfe2fd70f",
								true,
							},
						},
						name = "Identify real twins",
						uuid = "39c731ef-eeea-97e7-b8df-5987c47da797",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							966,
						},
						name = "Tower 966",
						uuid = "4f81385b-c6a4-0188-8267-d8a28e064338",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "Cast IDs",
						spellIDList = 
						{
							23656,
							23658,
						},
						uuid = "8cd4da23-0ab1-49d4-be14-101cfe2fd70f",
						version = 3,
					},
				},
			},
			eventType = 3,
			name = "[NieR] Hansel & Gretel - Upgraded Lance",
			uuid = "eb5a256d-42af-bc20-acae-c3336d8c6a41",
			version = 2,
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
						actionLua = "self.used=true\nlocal s=data.nierTwins\nif not s then return end\nlocal p=TensorCore.mGetPlayer()\nlocal now=Now()\nif not p or p.localmapid~=966 or now>=s.untilAt then data.nierTwins=nil return end\nif not p.alive or not p.incombat then s.candidate=nil return end\nlocal current=TensorCore.mGetTarget()\nif current and current.id~=s.h and current.id~=s.g then s.candidate=nil return end\nlocal h,g=TensorCore.mGetEntity(s.h),TensorCore.mGetEntity(s.g)\nif not h or not g or h.contentid~=9988 or g.contentid~=9989 then s.candidate=nil return end\nif TensorCore.isTank(p) and (h.targetid==p.id or g.targetid==p.id) then s.candidate=nil return end\nlocal pick\nif not TensorCore.hasBuff(h,2539) and not TensorCore.hasBuff(g,2539) then\n    if h.alive and g.alive then\n        local hs,gs=TensorCore.hasBuff(h,2537),TensorCore.hasBuff(g,2537)\n        if hs~=gs then pick=hs and h or g\n        elseif not hs and now<s.hint and h.targetable and g.targetable then pick=s.lance==s.h and h or g end\n    elseif h.alive~=g.alive then pick=h.alive and h or g end\nend\nif not pick or not pick.attackable or not pick.targetable or TensorCore.hasAnyBuff(pick,2538,680) or (current and current.id==pick.id) then\n    s.candidate=nil\n    return\nend\nif s.candidate~=pick.id then s.candidate=pick.id s.since=now return end\nif now-s.since>=150 and now>=(s.retry or 0) then\n    Player:SetTarget(pick.id)\n    s.retry=now+850\nend",
						conditions = 
						{
							
							{
								"908319f0-d2c4-6260-8efe-74e7f588732a",
								true,
							},
						},
						name = "Select unguarded twin",
						uuid = "58949215-526c-01d7-82cb-38d6f4459150",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							966,
						},
						name = "Tower 966",
						uuid = "908319f0-d2c4-6260-8efe-74e7f588732a",
						version = 3,
					},
				},
			},
			name = "[NieR] Hansel & Gretel - Auto Target",
			throttleTime = 150,
			uuid = "d26df800-bef8-95fa-b993-555ea6c6e5f7",
			version = 2,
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
						actionLua = "self.used=true\nlocal id=eventArgs.sourceEntityID\nif Argus.getEntityModel(id)~=12988 then return end\nlocal d=data.nierDrags\nif not d or Now()-d.t>10000 then d={t=Now()} data.nierDrags=d end\nd[id]=true\nlocal s=data.nierDiff\nif s and s.clones[id] then s.clones[id].drag=true end",
						conditions = 
						{
							
							{
								"35f886f5-38da-3d0f-bfcd-0fa4370c4a4d",
								true,
							},
							
							{
								"e374b3ff-3441-3a42-a73b-8cbf446517cb",
								true,
							},
						},
						name = "Track displaced clones",
						uuid = "877c6bc4-e5e0-cbcb-b5aa-fc2bd8831a7f",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							966,
						},
						name = "Tower 966",
						uuid = "35f886f5-38da-3d0f-bfcd-0fa4370c4a4d",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						comparator = 3,
						dequeueIfLuaFalse = true,
						eventArgType = 5,
						eventIntValue = 149,
						name = "Drag 149",
						uuid = "e374b3ff-3441-3a42-a73b-8cbf446517cb",
						version = 3,
					},
				},
			},
			eventType = 15,
			name = "[NieR] Red Girl - Child's Play",
			uuid = "e1d29164-cc78-38e8-a925-366cdc7e8c1a",
			version = 2,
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
						actionLua = "self.used=true\nlocal id=eventArgs.entityID\nlocal e=TensorCore.mGetEntity(id)\nif not e or e.contentid~=9920 or Argus.getEntityModel(id)~=12988 then return end\nlocal now=Now()\nlocal s=data.nierDiff\nif not s or now-s.start>22000 then\n    if s and s.clear then s.clear() end\n    s={start=now,clones={},n=0,aoe=TensorCore.getMoogleDrawer(),\n       lj=TensorCore.getCachedDrawer(0xFF0000FF,0xFF0000FF,0xFF0000FF,0xFFFFFFFF,2)}\n    data.nierDiff=s\n    function s.hide()\n        if s.arrow then Argus.deleteTimedShape(s.arrow) s.arrow=nil end\n        s.tip=nil\n    end\n    function s.clear()\n        s.hide()\n        for _,c in pairs(s.clones) do\n            if c.uuid then Argus.deleteTimedShape(c.uuid) c.uuid=nil end\n        end\n    end\nend\nif s.clones[id] then return end\nlocal d=data.nierDrags\nlocal a=e.pos\ns.clones[id]={h=a.h,turn=(eventArgs.markerID==167 and -1 or 1)*2*math.pi/3,\n    hits=0,x0=a.x,z0=a.z,drag=d and now-d.t<10000 and d[id],expiry=now+5800}\ns.n=s.n+1",
						conditions = 
						{
							
							{
								"fae3629d-cd82-03e8-bfba-48911a8a63c4",
								true,
							},
							
							{
								"0b0eb4a2-c774-92f9-a20f-55f40a223023",
								true,
							},
						},
						name = "Store clone facing and turn",
						uuid = "e64167ec-30e7-bfe2-bc77-cf43cf66371f",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							966,
						},
						name = "Tower 966",
						uuid = "fae3629d-cd82-03e8-bfba-48911a8a63c4",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgType = 3,
						markerIDList = 
						{
							167,
							168,
						},
						name = "Turn 167 / 168",
						uuid = "0b0eb4a2-c774-92f9-a20f-55f40a223023",
						version = 3,
					},
				},
			},
			eventType = 4,
			name = "[NieR] Red Girl - CW / CCW",
			uuid = "d63b839b-094f-69e9-a9b8-8f0ddf56436c",
			version = 2,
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
						actionLua = "self.used=true\nlocal s=data.nierDiff\nlocal c=s and s.clones[eventArgs.entityID]\nif not c then return end\nlocal now=Now()\nif c.last and now-c.last<1100 then return end\ns.first=s.first or now\nc.last=now\nc.hits=c.hits+1\nc.h=TensorCore.convertHeading(eventArgs.heading+c.turn)\nc.expiry=now+((c.drag and c.hits==2) and 6300 or 3450)\nif now-s.first>12200 or c.hits>=6 then\n    c.finished=true\n    if c.uuid then Argus.deleteTimedShape(c.uuid) c.uuid=nil end\nend",
						conditions = 
						{
							
							{
								"310faf1a-6c81-125e-903f-bca368e4cb38",
								true,
							},
							
							{
								"70b74ba6-d529-a472-a78f-d96250f52e86",
								true,
							},
						},
						name = "Advance caster only",
						uuid = "b3676d95-dcdd-748e-9eec-22d3d1880395",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							966,
						},
						name = "Tower 966",
						uuid = "310faf1a-6c81-125e-903f-bca368e4cb38",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "Cast IDs",
						spellIDList = 
						{
							24611,
							24662,
						},
						uuid = "70b74ba6-d529-a472-a78f-d96250f52e86",
						version = 3,
					},
				},
			},
			eventType = 2,
			name = "[NieR] Red Girl - Diffuse Energy",
			uuid = "9909b16b-37ed-93b2-8cc9-b70e7b558852",
			version = 2,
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
						actionLua = "self.used=true\nlocal s=data.nierDiff\nif not s then return end\nlocal now,p=Now(),TensorCore.mGetPlayer()\nif not p or p.localmapid~=966 or now-s.start>20500 or (s.first and now-s.first>14500) then\n    s.clear() data.nierDiff=nil data.nierDrags=nil return\nend\nlocal count,drags,done,partial=0,0,0,false\nfor id,c in pairs(s.clones) do\n    if c.drag then drags=drags+1 end\n    local e=TensorCore.mGetEntity(id)\n    local pos=e and e.pos\n    c.active=false\n    if c.finished then done=done+1\n    elseif not pos or e.contentid~=9920 or now>=c.expiry then partial=true\n    elseif c.drag and c.hits==2 and (pos.x-c.x0)^2+(pos.z-c.z0)^2<16.35^2 then\n        if now-c.last>2750 then partial=true end\n    else\n        c.active=true\n        count=count+1\n        c.x,c.z=pos.x,pos.z\n        if c.shown~=c.h or not c.uuid then\n            local life=c.expiry-now\n            local h=TensorCore.convertHeading(c.h)\n            local w=2*math.pi/3\n            if not c.uuid or not s.aoe:updateTimedConeOnEnt(c.uuid,life,id,12,w,nil,0,false,true,h,true) then\n                c.uuid=s.aoe:addTimedConeOnEnt(life,id,12,w,nil,0,false,true,h,true)\n            end\n            c.shown=c.h\n            c.dx,c.dz=math.sin(h),math.cos(h)\n            c.fx,c.fz=math.sin(h+c.turn),math.cos(h+c.turn)\n        end\n    end\n    if not c.active and c.uuid then Argus.deleteTimedShape(c.uuid) c.uuid=nil end\nend\nif done==s.n then s.clear() data.nierDiff=nil data.nierDrags=nil return end\nif not p.alive or not p.incombat or partial or count==0 or done>0 or\n   not (s.n==9 or (s.n==6 and drags==4)) then s.hide() return end\nif not s.cost then\n    function s.cost(x,z)\n        if math.abs(x-845)>23.3 or math.abs(z+851)>23.3 then return 100 end\n        local penalty=0\n        for _,c in pairs(s.clones) do\n            if c.active then\n                local u,v=x-c.x,z-c.z\n                if u*u+v*v<13.35^2 then\n                    if 0.8660254*(u*c.dx+v*c.dz)-0.5*math.abs(u*c.dz-v*c.dx)>-1.15 then return 100 end\n                    if 0.8660254*(u*c.fx+v*c.fz)-0.5*math.abs(u*c.fz-v*c.fx)>-1.15 then penalty=2 end\n                end\n            end\n        end\n        return penalty\n    end\nend\nlocal a=p.pos\nif s.tip and (a.x-s.tip.x)^2+(a.z-s.tip.z)^2<12^2 and s.cost(s.tip.x,s.tip.z)<100 then return end\nlocal bx,bz,best=a.x,a.z,s.cost(a.x,a.z)\nfor i=1,16 do\n    local r=i*0.75\n    if r>=best then break end\n    for j=0,31 do\n        local theta=j*math.pi/16\n        local x,z=a.x+r*math.sin(theta),a.z+r*math.cos(theta)\n        local score=r+s.cost(x,z)\n        if score<best then bx,bz,best=x,z,score end\n    end\nend\nif best>=100 then s.hide() return end\nlocal tip={x=bx,y=-786.46,z=bz}\nlocal u,v=bx-a.x,bz-a.z\nif u*u+v*v<0.25 then u,v=bx-845,bz+851 end\nif u*u+v*v<0.25 then u,v=0,1 end\nlocal k=7/math.sqrt(u*u+v*v)\nlocal base={x=bx-k*u,y=tip.y,z=bz-k*v}\nif math.abs(base.x-845)>23.5 or math.abs(base.z+851)>23.5 then\n    local f=7/math.sqrt((bx-845)^2+(bz+851)^2)\n    base.x,base.z=bx-(bx-845)*f,bz-(bz+851)*f\nend\nlocal h=TensorCore.getHeadingToTarget(base,tip)\nlocal flag=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nlocal life=math.max(100,s.start+20700-now)\nif not s.arrow or not s.lj:updateTimedArrow(s.arrow,life,base.x,base.y,base.z,h,4,1,3,3,0,false,flag) then\n    s.arrow=s.lj:addTimedArrow(life,base.x,base.y,base.z,h,4,1,3,3,0,false,flag)\nend\nif s.arrow then s.tip=tip end",
						conditions = 
						{
							
							{
								"34fa6940-84c2-02ec-8005-6c74140257a9",
								true,
							},
						},
						name = "Draw rotating cones and safe tip",
						uuid = "241f51b8-1ab1-75af-9183-cf7fc5265979",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							966,
						},
						name = "Tower 966",
						uuid = "34fa6940-84c2-02ec-8005-6c74140257a9",
						version = 3,
					},
				},
			},
			name = "[NieR] Red Girl - Cleaves + LJ",
			throttleTime = 80,
			uuid = "8bed752c-dfe5-7188-9db5-29ae97a7c851",
			version = 2,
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
						actionLua = "self.used=true\nlocal old=eventArgs.oldData\nif old and old.nierDiff then old.nierDiff.clear() end\nif data.nierDiff then data.nierDiff.clear() end\ndata.nierDiff=nil\ndata.nierDrags=nil\ndata.nierTwins=nil",
						name = "Clear Tower draws",
						uuid = "0d529929-2753-109b-956b-f90c880962f5",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
			},
			eventType = 9,
			name = "[NieR] Wipe cleanup",
			uuid = "e4f79313-be35-773f-a267-d3628bcd5447",
			version = 2,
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
						actionLua = "self.used=true\nif data.nierDiff then data.nierDiff.clear() end\ndata.nierDiff=nil\ndata.nierDrags=nil\ndata.nierTwins=nil",
						name = "Clear Tower state",
						uuid = "6ce75f59-159b-a5fb-a29c-e151cf6a9da4",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
			},
			eventType = 11,
			name = "[NieR] Zone cleanup",
			uuid = "24c49d4b-da78-c124-bc5e-68c5f93b1499",
			version = 2,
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
						actionLua = "self.used=true\nlocal s=data.nierFloor\nlocal t=Now()\nif s then\n    for u,dt in pairs(s.owned) do if dt<t then s.owned[u]=nil end end\n    return\nend\ns={owned={},walls={},marks={},moving={},preview={}}\ndata.nierFloor=s\nlocal danger=TensorCore.getMoogleDrawer()\nlocal shade=TensorCore.getCachedDrawer(0x190080FF,0x220080FF,0x350080FF,0xAB309AFF,1)\nlocal green=TensorCore.getCachedDrawer(0x8000FF00,0x8000FF00,0x8000FF00,0xFF00FF00,2)\ns.orbs=shade\nlocal red=TensorCore.getCachedDrawer(0xFF0000FF,0xFF0000FF,0xFF0000FF,0xFFFFFFFF,2)\nfunction s.keep(u,ms)\n    if u then s.owned[u]=Now()+ms+500 end\n    return u\nend\nfunction s.erase(u)\n    if u and s.owned[u] then Argus.deleteTimedShape(u) s.owned[u]=nil end\nend\nfunction s.rect(ms,x,y,z,l,w,h,d)\n    return s.keep(danger:addTimedRect(ms,x,y,z,l,w,TensorCore.convertHeading(h),d,false,true),ms+d)\nend\nfunction s.circle(ms,x,y,z,r,d)\n    return s.keep(danger:addTimedCircle(ms,x,y,z,r,d,false,true),ms+d)\nend\nfunction s.goal(ms,x,y,z,r)\n    return s.keep(green:addTimedCircle(ms,x,y,z,r,0,false,true),ms)\nend\nfunction s.line(ms,x,y,z,a,b,c)\n    return s.keep(green:addTimedLine(ms,x,y,z,a,b,c,2,2,0),ms)\nend\nfunction s.pin(ms,x,y,z,delay)\n    local p=TensorCore.mGetPlayer().pos\n    local h=TensorCore.getHeadingToTarget(p,{x=x,y=y,z=z})\n    return s.keep(red:addTimedArrow(ms,x-7*math.sin(h),y,z-7*math.cos(h),h,4,1,3,3,delay or 0,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY),ms+(delay or 0))\nend\nfunction s.strip(ms,x,y,z,l,w,h)\n    return s.keep(shade:addTimedRect(ms,x,y,z,l,w,h,0,false,true),ms)\nend\nfunction s.disk(ms,x,y,z,r) return s.circle(ms,x,y,z,r,0) end\nfunction s.moveStrip(u,ms,x,y,z,l,w,h)\n    if u and shade:updateTimedRect(u,ms,x,y,z,l,w,h,0,false,true) then return s.keep(u,ms) end\n    return s.strip(ms,x,y,z,l,w,h)\nend\nfunction s.moveDisk(u,ms,x,y,z,r)\n    if u and danger:updateTimedCircle(u,ms,x,y,z,r,0,false,true) then return s.keep(u,ms) end\n    return s.disk(ms,x,y,z,r)\nend\nfunction s.follow(ms,id,r)\n    return s.keep(danger:addTimedCircleOnEnt(ms,id,r,0,false,true),ms)\nend\nfunction s.beam(id)\n    return s.keep(danger:addTimedRectOnEnt(6600,id,70,4,nil,0,true,false,true),6600)\nend\nlocal b=MoogleTelegraphs and MoogleTelegraphs.Settings and MoogleTelegraphs.Settings.aoeIDUserBlacklist\nif b then\n    for _,id in ipairs({23552,23553,23555,23556}) do\n        if b[id]==nil then b[id]={label=\"Deploy Armaments visual\",source=\"KaptinTower966\"} end\n    end\nend",
						conditions = 
						{
							
							{
								"4a52228c-e57e-54f4-a5c6-4973511f9905",
								true,
							},
						},
						name = "Manage timed shapes",
						uuid = "932b779b-ef97-e803-bb11-cb6a616fa321",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							966,
						},
						name = "Tower 966",
						uuid = "4a52228c-e57e-54f4-a5c6-4973511f9905",
						version = 3,
					},
				},
			},
			name = "[NieR] Tower - Floor Draws",
			throttleTime = 750,
			uuid = "152e0bdf-aa5e-b7d3-99ce-6dc87e4f98f2",
			version = 2,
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
						actionLua = "self.used=true\nlocal s=data.nierFloor\nif not s then return end\nlocal id=eventArgs.newTargetID\nif Argus.getEntityModel(id)~=12989 then return end\ns.chain={id=id,t=Now()}\nif not s.march or s.march.id~=id or math.abs(Now()-s.march.t)>1800 then s.march=nil end",
						conditions = 
						{
							
							{
								"419f5845-4d8b-4d83-803c-feb80454c8af",
								true,
							},
							
							{
								"887c6b1c-7ebc-7abb-9af8-b8233424f189",
								true,
							},
						},
						name = "Remember personal tether",
						uuid = "92511e7d-c34f-f9fd-9c8a-5d29090e6aae",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							966,
						},
						name = "Tower 966",
						uuid = "419f5845-4d8b-4d83-803c-feb80454c8af",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.newTetherID==149 and eventArgs.newTargetContentID==9950 and eventArgs.sourceEntityID==TensorCore.mGetPlayer().id",
						dequeueIfLuaFalse = true,
						name = "My chain 149",
						uuid = "887c6b1c-7ebc-7abb-9af8-b8233424f189",
						version = 3,
					},
				},
			},
			eventType = 15,
			name = "[NieR] Red Girl - My Chain",
			uuid = "78f80fff-9ab4-84b4-873b-878996b746e3",
			version = 2,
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
						actionLua = "self.used=true\nlocal s=data.nierFloor\nif not s then return end\nlocal now=Now()\nlocal a=eventArgs\nlocal e=TensorCore.mGetEntity(a.entityID)\nif not e then return end\nif a.spellID==24614 then\n    local m=s.march\n    if not m or now>m.lock or m.seen[e.id] then return end\n    m.seen[e.id]=true\n    m.pylons[#m.pylons+1]={x=e.pos.x,z=e.pos.z}\nelse\n    if Argus.getEntityModel(e.id)~=12989 then return end\n    local east=a.spellID==24613\n    s.march={id=e.id,t=now,lock=now+math.floor(a.channelTimeMax*1000),seen={},pylons={},marked=s.marks,dx=east and 1 or 0,dz=east and 0 or -1}\nend",
						conditions = 
						{
							
							{
								"b9dd38b3-8f32-9ecf-947e-23487529c6bf",
								true,
							},
							
							{
								"081d6620-0378-0c82-97ba-0e6aa248e639",
								true,
							},
						},
						name = "Collect march and pylons",
						uuid = "d27a1a75-a052-22a6-9a5a-8831f4a8dfe5",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							966,
						},
						name = "Tower 966",
						uuid = "b9dd38b3-8f32-9ecf-947e-23487529c6bf",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "Cast IDs",
						spellIDList = 
						{
							24612,
							24613,
							24614,
						},
						uuid = "081d6620-0378-0c82-97ba-0e6aa248e639",
						version = 3,
					},
				},
			},
			eventType = 3,
			name = "[NieR] Red Girl - Chain Direction",
			uuid = "ab600822-0f94-ad7a-ad41-025b61d9c205",
			version = 2,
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
						actionLua = "self.used=true\nlocal s=data.nierFloor\nif not s then return end\nlocal id,m=eventArgs.entityID,eventArgs.markerID\nlocal e=TensorCore.mGetEntity(id)\nif not e or math.abs(e.pos.x-845)>27 or math.abs(e.pos.z+851)>27 then return end\nlocal ms=(m==218 or m==264) and 5200 or 10200\ns.marks[id]=Now()+ms\ns.follow(ms,id,m==218 and 3 or 5)",
						conditions = 
						{
							
							{
								"0a685da7-52d7-8ac7-9fc9-9dc7b05112ad",
								true,
							},
							
							{
								"63a89122-3f6c-38dc-896a-a33050d057a4",
								true,
							},
						},
						name = "Track marked splashes",
						uuid = "2177bdda-4eed-102d-b343-280903e86737",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							966,
						},
						name = "Tower 966",
						uuid = "0a685da7-52d7-8ac7-9fc9-9dc7b05112ad",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgType = 3,
						markerIDList = 
						{
							218,
							262,
							263,
							264,
						},
						name = "Shock or buster",
						uuid = "63a89122-3f6c-38dc-896a-a33050d057a4",
						version = 3,
					},
				},
			},
			eventType = 4,
			name = "[NieR] Red Girl - Shock and Busters",
			uuid = "23ce5d50-1839-d7bf-af53-96251dffa9bc",
			version = 2,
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
						actionLua = "self.used=true\nlocal s=data.nierFloor\nlocal m=s and s.march\nif not m or m.solved or m.tried or not m.lock or #m.pylons~=8 then return end\nm.tried=true\nlocal now,p=Now(),TensorCore.mGetPlayer()\nlocal dx,dz=m.dx,m.dz\nif not p or not p.pos or m.lock<=now or not dx or not dz or math.abs(dx*dx+dz*dz-1)>0.001 then return end\nlocal marks={}\nfor id,expiry in pairs(m.marked or {}) do\n    if id~=p.id and expiry>now then\n        local e=TensorCore.mGetEntity(id)\n        if e and e.pos then marks[#marks+1]=e.pos end\n    end\nend\nlocal abs,min,max=math.abs,math.min,math.max\nlocal bx,bz,best=nil,nil,math.huge\n-- Both ends inside the outer wall. The swept path must miss the central square.\nlocal function consider(x,z)\n    if abs(x+32*dx-845)>18 or abs(z+32*dz+851)>18 then return end\n    if abs((x-845)*dz-(z+851)*dx)<4 then return end\n    for _,a in ipairs(marks) do\n        if (x-a.x)^2+(z-a.z)^2<6^2 then return end\n    end\n    local clear,short=144,121\n    for _,a in ipairs(m.pylons) do\n        local u,v=a.x-x,a.z-z\n        local along,cross=u*dx+v*dz,(u*dz-v*dx)^2\n        -- Require clearance from 31 through 33y. Prefer clearance from 24y too.\n        clear=min(clear,cross+max(0,abs(along-32)-1)^2)\n        if clear<100 then return end\n        short=min(short,cross+max(0,24-along,along-32)^2)\n    end\n    local score=math.sqrt((x-p.pos.x)^2+(z-p.pos.z)^2)+(144-clear)*0.10+(121-short)*0.18\n    if short<100 then score=score+20 end\n    if score<best then bx,bz,best=x,z,score end\nend\nfor x=827,863 do\n    for z=-869,-833 do consider(x,z) end\nend\nif not bx then return end\nlocal ms,y=m.lock-now,-786.46\nlocal gx,gz=bx+32*dx,bz+32*dz\ns.pin(ms,bx,y,bz)\ns.line(ms+4000,bx,y,bz,gx,y,gz)\ns.goal(ms+4000,gx,y,gz,1)\nm.solved=true",
						conditions = 
						{
							
							{
								"c9b1288b-8f93-3855-9754-7ddebdd588fd",
								true,
							},
							
							{
								"d03d51bc-7cd0-d4c5-be1d-daaa06eb5ac6",
								true,
							},
						},
						name = "Mark setup, route and landing",
						uuid = "d1ff56e5-0024-8e37-b9fe-b81ca28790c7",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							966,
						},
						name = "Tower 966",
						uuid = "c9b1288b-8f93-3855-9754-7ddebdd588fd",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local s=data.nierFloor\nlocal m=s and s.march\nlocal c=s and s.chain\nreturn m~=nil and c~=nil and m.id==c.id and math.abs(m.t-c.t)<1800 and not m.tried and #m.pylons==8 and Now()<m.lock",
						dequeueIfLuaFalse = true,
						name = "My march ready",
						uuid = "d03d51bc-7cd0-d4c5-be1d-daaa06eb5ac6",
						version = 3,
					},
				},
			},
			name = "[NieR] Red Girl - March Setup LJ",
			throttleTime = 100,
			uuid = "ae98e078-3375-3b0d-90a1-cd7bc2a1887b",
			version = 2,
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
						actionLua = "self.used=true\nlocal s=data.nierFloor\nif not s then return end\nlocal a=eventArgs\nlocal i=a.a1\nif i==28 then\n    s.walls={}\n    return\nend\ns.walls[i]=(a.a2==1 and a.a3==2 and 9982) or (a.a2==64 and a.a3==128 and 9981) or nil",
						conditions = 
						{
							
							{
								"3224e460-a7e8-0224-864e-5cfff486e2b5",
								true,
							},
							
							{
								"3777feed-e063-c29b-a130-0912cdfe9417",
								true,
							},
						},
						name = "Remember wall colors",
						uuid = "26c9e151-4d17-0df9-bb30-25efbdcf60cf",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							966,
						},
						name = "Tower 966",
						uuid = "3224e460-a7e8-0224-864e-5cfff486e2b5",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.a1>=28 and eventArgs.a1<=56",
						dequeueIfLuaFalse = true,
						name = "Barrier flags",
						uuid = "3777feed-e063-c29b-a130-0912cdfe9417",
						version = 3,
					},
				},
			},
			eventType = 14,
			name = "[NieR] Red Girl - Active Barriers",
			uuid = "9f367af8-dedc-ba86-8a04-278a02b196f8",
			version = 2,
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
						actionLua = "self.used=true\nlocal s=data.nierFloor\nif not s then return end\nlocal a=eventArgs\nlocal e=TensorCore.mGetEntity(a.entityID)\nif not e then return end\nlocal p=e.pos\nlocal x,z=p.x,p.z\nlocal vertical=math.abs(z+851)>23.5\nlocal off=vertical and x-845 or z+851\nlocal k=math.floor((math.abs(off)-1)/6)\nif k<0 or k>3 then return end\nlocal idx=(vertical and 37 or 29)+(off<0 and 3-k or 4+k)\nlocal stop=s.walls[idx]==a.entityContentID\nlocal h=vertical and (z< -851 and 0 or math.pi) or (x<845 and math.pi/2 or -math.pi/2)\ns.lances=s.lances or {}\ns.erase(s.lances[e.id])\ns.lances[e.id]=s.rect(8250,x,-786.5,z,stop and 24 or 50,6,h,0)",
						conditions = 
						{
							
							{
								"031ace87-7a72-6c79-b990-e66ee04a96a9",
								true,
							},
							
							{
								"2a224eec-5e6e-67f9-9915-19b8363f2e60",
								true,
							},
						},
						name = "Stop matching lances at cover",
						uuid = "74006bca-97d0-ebad-b7d5-49b0b69ce319",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							966,
						},
						name = "Tower 966",
						uuid = "031ace87-7a72-6c79-b990-e66ee04a96a9",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local a=eventArgs\nreturn a.isVisible and (a.entityContentID==9981 or a.entityContentID==9982)",
						dequeueIfLuaFalse = true,
						name = "Visible lances",
						uuid = "2a224eec-5e6e-67f9-9915-19b8363f2e60",
						version = 3,
					},
				},
			},
			eventType = 22,
			name = "[NieR] Red Girl - Point Lanes",
			uuid = "c342556c-d759-82a5-a629-2c48c18fdc71",
			version = 2,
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
						actionLua = "self.used=true\nlocal s=data.nierFloor\nlocal id=eventArgs.entityID\nif s and s.lances then s.erase(s.lances[id]) s.lances[id]=nil end",
						conditions = 
						{
							
							{
								"47028753-b4fe-1b8a-93bd-021c4e504125",
								true,
							},
							
							{
								"0422d06f-e3e6-6db3-b53a-54ff7bb972c5",
								true,
							},
						},
						name = "Release fired lane",
						uuid = "7c212a0f-b77e-4c7d-8d56-398530b84855",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							966,
						},
						name = "Tower 966",
						uuid = "47028753-b4fe-1b8a-93bd-021c4e504125",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "Cast IDs",
						spellIDList = 
						{
							24607,
							24608,
							24609,
							24610,
						},
						uuid = "0422d06f-e3e6-6db3-b53a-54ff7bb972c5",
						version = 3,
					},
				},
			},
			eventType = 2,
			name = "[NieR] Red Girl - Clear Point",
			uuid = "9e468e98-bb9a-2e9e-8b8d-4c6b5a992222",
			version = 2,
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
						actionLua = "self.used=true\nlocal s=data.nierFloor\nif not s then return end\nlocal now=Now()\nlocal a=eventArgs\nlocal m=s.meteor\nif not m or now>m.t+1500 then m={t=now} s.meteor=m end\nm[#m+1]={x=a.x-845,z=a.z+851,color=a.aoeID==24588 and 9981 or 9982}",
						conditions = 
						{
							
							{
								"7aa0b122-2f73-860f-8653-ea89cd8372db",
								true,
							},
							
							{
								"ad1445ce-edad-64fb-98e9-1d843efc0b8d",
								true,
							},
						},
						name = "Read meteor centers",
						uuid = "2fa7b3af-7c58-23cb-add6-a910a7148b2a",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							966,
						},
						name = "Tower 966",
						uuid = "7aa0b122-2f73-860f-8653-ea89cd8372db",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local id=eventArgs.aoeID\nreturn id==24588 or id==24589",
						dequeueIfLuaFalse = true,
						name = "AOE IDs",
						uuid = "ad1445ce-edad-64fb-98e9-1d843efc0b8d",
						version = 3,
					},
				},
			},
			eventType = 18,
			name = "[NieR] Red Girl - Meteor Colors",
			uuid = "686eb0d9-a95c-c67a-9dca-236eedee320d",
			version = 2,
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
						actionLua = "self.used=true\nlocal s=data.nierFloor\nlocal m=s and s.meteor\nif not m then return end\nlocal left=m.t+12950-Now()\nif left>4800 then return end\ns.meteor=nil\nif left<200 then return end\nif #m==1 and (math.abs(m[1].x)>1 or math.abs(m[1].z)>1) then return end\nlocal panels={}\nfor i,col in pairs(s.walls) do\n    local x,z,v\n    if i<=44 then\n        local k=i-29\n        local d=(k%8<4 and -13 or 13)+(k%4-1.5)*6\n        v=k<8\n        x,z=v and 0 or d,v and d or 0\n    else\n        local k=i-45\n        local d=(k%3-1)*6-1\n        if k<3 then x,z=d,-9 elseif k<6 then x,z=9,d elseif k<9 then x,z=-d,9 else x,z=-9,-d end\n        v=k%6>=3\n    end\n    panels[#panels+1]={x=x,z=z,v=v,color=col}\nend\nlocal function sheltered(x,z)\n    for _,a in ipairs(m) do\n        local ok=false\n        for _,w in ipairs(panels) do\n            local normal=w.v and x-w.x or z-w.z\n            local along=w.v and z-w.z or x-w.x\n            if math.abs(normal)<2 and math.abs(along)<4 then return false end\n            if w.color==a.color then\n                local an=w.v and a.x-w.x or a.z-w.z\n                local at=w.v and a.z-w.z or a.x-w.x\n                if an*normal<0 and math.abs((along*an-at*normal)/(an-normal))<2.35 then ok=true end\n            end\n        end\n        if not ok then return false end\n    end\n    return true\nend\nlocal a=TensorCore.mGetPlayer().pos\nlocal best,bx,bz\nlocal step=#m==1 and 1 or 0.5\nfor x=-18,18,step do\n    for z=-18,18,step do\n        if (#m==1 or (math.max(math.abs(x),math.abs(z))>=4 and math.min(math.abs(x),math.abs(z))>=2.5)) and sheltered(x,z) then\n            local d=(a.x-845-x)^2+(a.z+851-z)^2\n            if not best or d<best then best,bx,bz=d,x,z end\n        end\n    end\nend\nif best then s.pin(left,845+bx,-786.46,-851+bz) end",
						conditions = 
						{
							
							{
								"c2c268db-edc0-b83f-b354-185584d40ed1",
								true,
							},
							
							{
								"5b2d26fd-7dbf-84e6-b23f-fd81f5847597",
								true,
							},
						},
						name = "Find cover after walls break",
						uuid = "d6c3e8c1-7ab7-a8ce-90a0-73963e5c852a",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							966,
						},
						name = "Tower 966",
						uuid = "c2c268db-edc0-b83f-b354-185584d40ed1",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local s=data.nierFloor\nreturn s~=nil and s.meteor~=nil and Now()-s.meteor.t>=8150",
						dequeueIfLuaFalse = true,
						name = "Shelter window",
						uuid = "5b2d26fd-7dbf-84e6-b23f-fd81f5847597",
						version = 3,
					},
				},
			},
			name = "[NieR] Red Girl - Meteor Shelter LJ",
			throttleTime = 120,
			uuid = "0a8ac742-bef1-a1ad-8316-1d211a30f950",
			version = 2,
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
						actionLua = "self.used=true\nlocal s=data.nierFloor\nif not s then return end\nlocal id=eventArgs.entityID\nlocal m=Argus.getEntityModel(id)\nif m~=12686 and m~=12687 then return end\nlocal t=Now()\nif not s.notes or t-s.notes.start>20000 then s.notes={start=t,drops={},rays={}} end\nlocal d=s.notes.drops\nd[id]=d[id] or {ew=m==12686}",
						conditions = 
						{
							
							{
								"2b045a3b-eaeb-6df4-94df-22cf92b648ca",
								true,
							},
							
							{
								"c04faf86-405b-cb3e-9f62-5396e75c8f58",
								true,
							},
						},
						name = "Capture directional puddle",
						uuid = "5a6bfb49-512e-e647-84ec-532b09f198f5",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							966,
						},
						name = "Tower 966",
						uuid = "2b045a3b-eaeb-6df4-94df-22cf92b648ca",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 2,
						eventEntityContentID = 108,
						name = "Tracker 108",
						uuid = "c04faf86-405b-cb3e-9f62-5396e75c8f58",
						version = 3,
					},
				},
			},
			eventType = 5,
			name = "[NieR] Lighter Note - Drop Axis",
			uuid = "d0f70497-9308-222f-816d-7c5537d6cad2",
			version = 2,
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
						actionLua = "self.used=true\nlocal s=data.nierFloor\nlocal n=s and s.notes\nif not n then return end\nlocal now=Now()\nfor id,d in pairs(n.drops) do\n    local e=TensorCore.mGetEntity(id)\n    local p=e and e.pos\n    local ms=n.start+8600-now\n    if ms<=0 then\n        s.erase(d.lane) s.erase(d.dot) n.drops[id]=nil\n    elseif p and math.abs(p.x+700)<27 and math.abs(p.z+700)<27 and (not d.x or (p.x-d.x)^2+(p.z-d.z)^2>0.01) then\n        d.x,d.z=p.x,p.z\n        local x,z,h=d.ew and -725 or p.x,d.ew and p.z or -725,d.ew and math.pi/2 or 0\n        d.lane=s.moveStrip(d.lane,ms,x,600,z,50,12,h)\n        d.dot=s.moveDisk(d.dot,ms,p.x,600,p.z,6)\n    end\nend\nfor i=#n.rays,1,-1 do\n    local r=n.rays[i]\n    if now>r.untilAt then s.erase(r.lane) s.erase(r.dot) table.remove(n.rays,i) end\nend\nif not next(n.drops) and #n.rays==0 then s.notes=nil end",
						conditions = 
						{
							
							{
								"a6a0524d-66a7-8efa-b3b5-90332da4997c",
								true,
							},
							
							{
								"1edb3ae6-dc05-9ce5-8474-f99bd2b4e47d",
								true,
							},
						},
						name = "Follow drops until lock",
						uuid = "ad9d3ff6-ce89-81a4-8615-434d97d41d74",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							966,
						},
						name = "Tower 966",
						uuid = "a6a0524d-66a7-8efa-b3b5-90332da4997c",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return data.nierFloor~=nil and data.nierFloor.notes~=nil",
						dequeueIfLuaFalse = true,
						name = "Notes active",
						uuid = "1edb3ae6-dc05-9ce5-8474-f99bd2b4e47d",
						version = 3,
					},
				},
			},
			name = "[NieR] Lighter Note - Moving Lanes",
			throttleTime = 80,
			uuid = "9a3c71bc-ae90-73e3-af6c-83b157c5b4a9",
			version = 2,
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
						actionLua = "self.used=true\nlocal s=data.nierFloor\nlocal n=s and s.notes\nif not n then return end\nlocal a=eventArgs\nlocal e=TensorCore.mGetEntity(a.entityID)\nlocal x,z=a.castPosX,a.castPosZ\nif not x or not z or math.abs(x+700)>29 or math.abs(z+700)>29 then\n    if not e then return end\n    x,z=e.pos.x,e.pos.z\nend\nlocal function advance(dx,dz)\n    local u,v=x+6*dx,z+6*dz\n    if math.abs(u+700)>27.05 or math.abs(v+700)>27.05 then return end\n    local r={x=u,z=v,dx=dx,dz=dz,untilAt=Now()+1450}\n    r.dot=s.disk(1450,u,600,v,6)\n    local length=25-(u+700)*dx-(v+700)*dz\n    if length>1 then\n        local h=dx==1 and math.pi/2 or dx==-1 and 3*math.pi/2 or dz==1 and 0 or math.pi\n        r.lane=s.strip(1450,u,600,v,length,12,h)\n    end\n    n.rays[#n.rays+1]=r\nend\nif a.spellID==23513 then\n    local best,bid=25\n    for id,d in pairs(n.drops) do\n        if d.x then\n            local dist=(x-d.x)^2+(z-d.z)^2\n            if dist<best then best,bid=dist,id end\n        end\n    end\n    if not bid then return end\n    local d=n.drops[bid]\n    s.erase(d.lane) s.erase(d.dot) n.drops[bid]=nil\n    if d.ew then advance(1,0) advance(-1,0) else advance(0,1) advance(0,-1) end\nelse\n    local best,bi=4\n    for i,r in ipairs(n.rays) do\n        local dist=(x-r.x)^2+(z-r.z)^2\n        if dist<best and math.sin(a.heading)*r.dx+math.cos(a.heading)*r.dz>0.9 then best,bi=dist,i end\n    end\n    if bi then\n        local r=table.remove(n.rays,bi)\n        s.erase(r.lane) s.erase(r.dot) advance(r.dx,r.dz)\n    end\nend",
						conditions = 
						{
							
							{
								"bedc23ca-cde7-381e-b8e5-1f91c4230424",
								true,
							},
							
							{
								"c32fd9f3-7e30-95ea-9340-281cba3f8596",
								true,
							},
						},
						name = "Advance both directions on hit",
						uuid = "ab714f45-2760-9828-9980-d72169e7514a",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							966,
						},
						name = "Tower 966",
						uuid = "bedc23ca-cde7-381e-b8e5-1f91c4230424",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "Cast IDs",
						spellIDList = 
						{
							23513,
							23514,
						},
						uuid = "c32fd9f3-7e30-95ea-9340-281cba3f8596",
						version = 3,
					},
				},
			},
			eventType = 2,
			name = "[NieR] Lighter Note - Next Blasts",
			uuid = "a8f36938-3c85-d25c-9071-c4b1a944eea7",
			version = 2,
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
						actionLua = "self.used=true\nlocal s=data.nierFloor\nif not s then return end\nlocal e=TensorCore.mGetEntity(eventArgs.entityID)\nlocal p=e and e.pos\nif not p then return end\nlocal id=eventArgs.entityContentID\nif id==2011497 then\n    -- Five successive lanes can be queued. Only show imminent beams.\n    s.rect(3200,p.x,600,p.z,50,10,0,5000)\nelseif id==2011501 and eventArgs.a2==1 then\n    s.circle(4050,p.x,600,p.z,7,0)\nelse\n    local cast,uuid\n    if id==2011500 then\n        local h=p.h-math.pi/2\n        cast=23522\n        uuid=s.rect(8300,p.x-40*math.sin(h),600,p.z-40*math.cos(h),80,30,h,0)\n    else\n        cast=23540\n        uuid=s.rect(5300,p.x,600,p.z,70,14,p.h,0)\n    end\n    s.preview=s.preview or {}\n    local list=s.preview[cast] or {}\n    list[#list+1]=uuid\n    s.preview[cast]=list\nend",
						conditions = 
						{
							
							{
								"fa2b081d-d907-90db-ba44-3c9fa258dbec",
								true,
							},
							
							{
								"461fb099-b48c-50e0-9808-46fd613add5d",
								true,
							},
						},
						name = "Preview beams, pillars and towers",
						uuid = "9a3737f3-b109-de33-8092-c78acbcd01e2",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							966,
						},
						name = "Tower 966",
						uuid = "fa2b081d-d907-90db-ba44-3c9fa258dbec",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local a=eventArgs\nlocal id=a.entityContentID\nreturn ((id==2011497 or id==2011500 or id==2011501) and a.a2==1 and a.a3==2) or (id==2011501 and a.a2==64 and a.a3==128)",
						dequeueIfLuaFalse = true,
						name = "Early objects",
						uuid = "461fb099-b48c-50e0-9808-46fd613add5d",
						version = 3,
					},
				},
			},
			eventType = 19,
			name = "[NieR] Final - Beam and Structure Cues",
			uuid = "238c4953-14c9-32ae-abf0-cb41493ffa57",
			version = 2,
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
						actionLua = "self.used=true\nlocal s=data.nierFloor\nif not s then return end\nlocal z=-720+10*(eventArgs.a1-8)\nlocal uuid=s.rect(8300,-675,600,z,50,10,-math.pi/2,0)\ns.preview=s.preview or {}\nlocal list=s.preview[23525] or {}\nlist[#list+1]=uuid\ns.preview[23525]=list",
						conditions = 
						{
							
							{
								"c6563ec5-fd55-0e93-bcde-d2c6d5082395",
								true,
							},
							
							{
								"22e51d6d-5634-a946-a131-da719d33ce27",
								true,
							},
						},
						name = "Show incoming train lanes",
						uuid = "aeea10a5-b3f4-309b-81b6-ef4ce1ca5aa7",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							966,
						},
						name = "Tower 966",
						uuid = "c6563ec5-fd55-0e93-bcde-d2c6d5082395",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local a=eventArgs\nreturn a.a1>=8 and a.a1<=12 and a.a2==16 and a.a3==32",
						dequeueIfLuaFalse = true,
						name = "Red signals",
						uuid = "22e51d6d-5634-a946-a131-da719d33ce27",
						version = 3,
					},
				},
			},
			eventType = 14,
			name = "[NieR] Final - Train Signals",
			uuid = "42255313-bb13-884a-8feb-a45e4d5b43f0",
			version = 2,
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
						actionLua = "self.used=true\nlocal s=data.nierFloor\nlocal k=eventArgs.aoeID\nlocal list=s and s.preview[k]\nif list then\n    for _,u in ipairs(list) do s.erase(u) end\n    s.preview[k]=nil\nend",
						conditions = 
						{
							
							{
								"7771417c-6f6c-4510-aed7-1ff9b05b843b",
								true,
							},
							
							{
								"1ed8c81f-96e7-7920-a19f-1d2473b7b96c",
								true,
							},
						},
						name = "Hand off to actual casts",
						uuid = "e8dc1fc2-0cc4-2ef9-977e-eaf2482e8c7c",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							966,
						},
						name = "Tower 966",
						uuid = "7771417c-6f6c-4510-aed7-1ff9b05b843b",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local id=eventArgs.aoeID\nreturn id==23522 or id==23525 or id==23540",
						dequeueIfLuaFalse = true,
						name = "AOE IDs",
						uuid = "1ed8c81f-96e7-7920-a19f-1d2473b7b96c",
						version = 3,
					},
				},
			},
			eventType = 18,
			name = "[NieR] Final - Clear Previews",
			uuid = "9e9bae9d-eeb6-c64d-ba81-969df4f339b2",
			version = 2,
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
						actionLua = "self.used=true\nlocal s=data.nierFloor\nif not s then return end\nlocal now=Now()\nlocal f=s.pillar\nlocal a=eventArgs\nif not f or now-f.t>8000 then s.pillar={x=a.x,z=a.z,t=now} return end\nlocal dx,dz=a.x-f.x,a.z-f.z\nlocal d=math.sqrt(dx*dx+dz*dz)\nif d<50.5 or d>51.4 then return end\nlocal k=(d-35)/(2*d)\nlocal x,z=f.x+dx*k,f.z+dz*k\nlocal u,v=a.x-dx*k,a.z-dz*k\nlocal left=f.t+6450-now\nif left<100 then return end\ns.pin(left,x,600.04,z)\ns.line(left,x,600.04,z,u,600.04,v)\ns.goal(left,u,600.04,v,0.65)\ns.second={x=u,z=v,t=now+6460}",
						conditions = 
						{
							
							{
								"2e95fdf9-9124-20f3-94f5-491af9ebf5ae",
								true,
							},
							
							{
								"3bb45a28-7adb-c591-8c40-fdf104c71815",
								true,
							},
						},
						name = "Line up double knockback",
						uuid = "e33a7664-52bf-185c-910e-a1e994c56bb5",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							966,
						},
						name = "Tower 966",
						uuid = "2e95fdf9-9124-20f3-94f5-491af9ebf5ae",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local id=eventArgs.aoeID\nreturn id==23538",
						dequeueIfLuaFalse = true,
						name = "AOE IDs",
						uuid = "3bb45a28-7adb-c591-8c40-fdf104c71815",
						version = 3,
					},
				},
			},
			eventType = 18,
			name = "[NieR] Final - Pillar Impact LJ",
			uuid = "c13988b5-3d87-f389-b309-7de4186477eb",
			version = 2,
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
						actionLua = "self.used=true\nlocal s=data.nierFloor\nlocal b=s and s.second\nif not b then return end\ns.second=nil\nif b.t>Now() then s.pin(b.t-Now(),b.x,600.04,b.z) end",
						conditions = 
						{
							
							{
								"5d652f5f-4198-54bb-844b-6d453e40ba3e",
								true,
							},
							
							{
								"eba6db43-f84a-6fe0-bb5b-4f29a290f9a8",
								true,
							},
						},
						name = "Mark second knockback setup",
						uuid = "5d9ec162-90f3-fcb5-886b-1684d14191fe",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							966,
						},
						name = "Tower 966",
						uuid = "5d652f5f-4198-54bb-844b-6d453e40ba3e",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "Cast IDs",
						spellIDList = 
						{
							23538,
						},
						uuid = "eba6db43-f84a-6fe0-bb5b-4f29a290f9a8",
						version = 3,
					},
				},
			},
			eventType = 2,
			name = "[NieR] Final - Second Pillar LJ",
			uuid = "2c6bdeda-7622-58a1-8fff-01f9e35c5cf6",
			version = 2,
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
						actionLua = "self.used=true\nlocal s=data.nierFloor\nif not s then return end\nlocal now=Now()\nlocal a=eventArgs\nlocal dx,dz=math.sin(a.heading),math.cos(a.heading)\nif a.aoeID==24240 then\n    if not s.blocks or now-s.blocks.t>1500 then s.blocks={t=now} end\n    local b=s.blocks\n    b[#b+1]={x=a.x+dx*4,z=a.z+dz*4}\n    return\nend\nlocal b=s.blocks\nif not b or now-b.t>29000 or now-b.t<3700 then return end\nlocal p=TensorCore.mGetPlayer().pos\nlocal best,bx,bz,bq\nfor _,q in ipairs(b) do\n    for d=7,53 do\n        local x,z=q.x-dx*d,q.z-dz*d\n        if math.abs(x+800)<28 and math.abs(z+724.406)<28 then\n            local ok=true\n            for _,r in ipairs(b) do\n                if math.abs(x-r.x)<5 and math.abs(z-r.z)<5 then ok=false break end\n            end\n            local score=(x-p.x)^2+(z-p.z)^2\n            if ok and (not best or score<best) then bx,bz,best,bq=x,z,score,q end\n        end\n    end\nend\nif bx then\n    s.pin(7950,bx,-799.96,bz)\n    s.line(7950,bx,-799.96,bz,bq.x-dx*4,-799.96,bq.z-dz*4)\nend",
						conditions = 
						{
							
							{
								"a6b77f3e-828e-9b9f-a8e8-4696f730a706",
								true,
							},
							
							{
								"73333ec6-8d89-fcdd-a847-837b6e7e595f",
								true,
							},
						},
						name = "Line up with current blocks",
						uuid = "7eba1620-2dca-a25d-a313-9eeacdd61b91",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							966,
						},
						name = "Tower 966",
						uuid = "a6b77f3e-828e-9b9f-a8e8-4696f730a706",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local id=eventArgs.aoeID\nreturn id==24240 or id==24241",
						dequeueIfLuaFalse = true,
						name = "AOE IDs",
						uuid = "73333ec6-8d89-fcdd-a847-837b6e7e595f",
						version = 3,
					},
				},
			},
			eventType = 18,
			name = "[NieR] Knave - Lunge LJ",
			uuid = "9313767f-4520-dae6-9e86-ac067c4ea480",
			version = 2,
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
						actionLua = "self.used=true\nlocal s=data.nierFloor\nif not s then return end\nlocal a=eventArgs\nlocal p=TensorCore.mGetPlayer().pos\nlocal t=Now()\nlocal dx,dz=math.sin(a.heading),math.cos(a.heading)\nlocal bx,bz,best\nif a.aoeID==23654 then\n    local rows={}\n    for id,e in pairs(TensorCore.entityList(\"contentid=9993\")) do\n        local x,z=e.pos.x+800,e.pos.z+950.672\n        if math.abs(x*dz-z*dx)<1 and Argus.getEntityModel(id)==12711 then rows[#rows+1]=x*dx+z*dz end\n    end\n    if #rows~=11 then return end\n    table.sort(rows)\n    for i=2,#rows do\n        if math.abs(rows[i]-rows[i-1]-12)<0.4 then\n            local mid=(rows[i]+rows[i-1])/2\n            local side=(p.x+800)*dz-(p.z+950.672)*dx>0 and 17 or -17\n            bx,bz=-800+mid*dx+side*dz,-950.672+mid*dz-side*dx\n        end\n    end\n    if bx then s.pin(9250,bx,-802.52,bz) end\n    return\nend\nif a.aoeID==21939 then\n    local x,z=a.x+dx*26.5,a.z+dz*26.5\n    local vx,vz=-800-x,-950.672-z\n    local len=math.sqrt(vx*vx+vz*vz)\n    if len<7 then return end\n    local side=(p.x+800)*dx+(p.z+950.672)*dz>0 and 13 or -13\n    s.pin(8920,-800+vx*20/len+dx*side,-802.52,-950.672+vz*20/len+dz*side)\n    return\nend\nlocal f=s.sweep\nif not f or t-f.t>1200 then\n    s.sweep={t=t,x=a.x,z=a.z,dx=dx,dz=dz,id=a.entityID}\n    return\nend\nif f.id==a.entityID or f.done then return end\nf.done=true\nfor i=-18,18,3 do\n    for j=-18,18,3 do\n        local x,z=-800+i,-950.672+j\n        if math.abs((x-a.x)*dz-(z-a.z)*dx)>15 and math.abs((x-f.x)*f.dz-(z-f.z)*f.dx)>15 then\n            local d=(x-p.x)^2+(z-p.z)^2\n            if not best or d<best then best,bx,bz=d,x,z end\n        end\n    end\nend\nif bx then s.pin(math.floor(a.duration*1000),bx,-802.52,bz) end",
						conditions = 
						{
							
							{
								"b83e38f9-ca64-1ab6-8526-2e216402ea79",
								true,
							},
							
							{
								"61888534-8c43-7015-b5ba-09cb09212cbd",
								true,
							},
						},
						name = "Sweep, lance gap and charge",
						uuid = "b2c8f6de-d422-c3e0-8510-6ba4285047a3",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							966,
						},
						name = "Tower 966",
						uuid = "b83e38f9-ca64-1ab6-8526-2e216402ea79",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local id=eventArgs.aoeID\nreturn id==23654 or id==21939 or id==23660 or id==23661 or id==23662 or id==23663",
						dequeueIfLuaFalse = true,
						name = "AOE IDs",
						uuid = "61888534-8c43-7015-b5ba-09cb09212cbd",
						version = 3,
					},
				},
			},
			eventType = 18,
			name = "[NieR] Twins - Safe Side LJ",
			uuid = "8129dda3-5ff8-eb37-a532-d9690c3c8be9",
			version = 2,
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
						actionLua = "self.used=true\nlocal s=data.nierFloor\nif not s then return end\nlocal a=eventArgs\ns.pin(4550,a.x-3*math.sin(a.heading),-799.96,a.z-3*math.cos(a.heading),7300)",
						conditions = 
						{
							
							{
								"8e174137-4729-b486-a5b1-f5b27f897451",
								true,
							},
							
							{
								"b188fcb6-8c6b-a3fb-adcf-d653c7fa2dd5",
								true,
							},
						},
						name = "Stagger blade dodges",
						uuid = "f1b905d8-c694-f948-954f-9a34c426dab2",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							966,
						},
						name = "Tower 966",
						uuid = "8e174137-4729-b486-a5b1-f5b27f897451",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local id=eventArgs.aoeID\nreturn id==23550",
						dequeueIfLuaFalse = true,
						name = "AOE IDs",
						uuid = "b188fcb6-8c6b-a3fb-adcf-d653c7fa2dd5",
						version = 3,
					},
				},
			},
			eventType = 18,
			name = "[NieR] Flight Units - Lightfast LJ",
			uuid = "fabd65f0-eaf7-3c04-9b86-7c0a2e32059c",
			version = 2,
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
						actionLua = "self.used=true\nlocal s=data.nierFloor\nlocal id=eventArgs.primaryEntityID\nif s and Argus.getEntityModel(id)==12697 then s.beam(id) end",
						conditions = 
						{
							
							{
								"10d3f54a-c4c1-30e7-ae48-bb1a56893136",
								true,
							},
							
							{
								"3b6bd421-db2c-deb6-bb88-b52078da171d",
								true,
							},
						},
						name = "Track live laser facing",
						uuid = "a2237091-0c05-283f-92d2-6dbb3063cbb9",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							966,
						},
						name = "Tower 966",
						uuid = "10d3f54a-c4c1-30e7-ae48-bb1a56893136",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						comparator = 3,
						dequeueIfLuaFalse = true,
						eventIntValue = 787,
						name = "Laser 787",
						uuid = "3b6bd421-db2c-deb6-bb88-b52078da171d",
						version = 3,
					},
				},
			},
			eventType = 27,
			name = "[NieR] Serial Models - Laser Lines",
			uuid = "bb090e3c-602d-e75e-b57a-1966831936a1",
			version = 2,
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
						actionLua = "self.used=true\nlocal s=data.nierFloor\nif not s then return end\nlocal a=eventArgs\nlocal id=a.entityID\ns.erase(s.moving[id])\ns.moving[id]=nil\nif not a.isVisible then return end\nlocal m=Argus.getEntityModel(id)\nif m==12710 then s.moving[id]=s.follow(20500,id,3)\nelseif m==12695 or m==12690 then\n    local life=m==12695 and 28000 or 16500\n    s.moving[id]=s.keep(s.orbs:addTimedRectOnEnt(life,id,6,0.65,nil,0,true,false,true),life)\nend",
						conditions = 
						{
							
							{
								"38cff931-5a76-2557-ae4e-a29276f095ef",
								true,
							},
							
							{
								"57bab267-fea9-a6ae-8ff7-284d3929a69b",
								true,
							},
						},
						name = "Track discs and energy",
						uuid = "207ee975-51a4-95af-8910-4b86c1583110",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							966,
						},
						name = "Tower 966",
						uuid = "38cff931-5a76-2557-ae4e-a29276f095ef",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local id=eventArgs.entityContentID\nreturn id==9992 or id==9664 or id==9951",
						dequeueIfLuaFalse = true,
						name = "Discs or energy",
						uuid = "57bab267-fea9-a6ae-8ff7-284d3929a69b",
						version = 3,
					},
				},
			},
			eventType = 22,
			name = "[NieR] Tower - Moving Hazards",
			uuid = "da06c924-09a6-44ac-bef7-67421c18b605",
			version = 2,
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
						actionLua = "self.used=true\nlocal root=eventArgs.oldData or data\nlocal s=root.nierFloor\nif s then\n    for u in pairs(s.owned) do s.erase(u) end\n    root.nierFloor=nil\nend\nlocal b=MoogleTelegraphs and MoogleTelegraphs.Settings and MoogleTelegraphs.Settings.aoeIDUserBlacklist\nif b then\n    for _,id in ipairs({23552,23553,23555,23556}) do\n        if type(b[id])==\"table\" and b[id].source==\"KaptinTower966\" then b[id]=nil end\n    end\nend",
						name = "Release owned handles",
						uuid = "0047bbc5-740f-b572-9ff1-5fb9c5ce3faf",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
			},
			eventType = 9,
			name = "[NieR] Tower - Clear on Wipe",
			uuid = "1e8dc414-3347-1932-83f7-46e5d5d68279",
			version = 2,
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
						actionLua = "self.used=true\nlocal root=eventArgs.oldData or data\nlocal s=root.nierFloor\nif s then\n    for u in pairs(s.owned) do s.erase(u) end\n    root.nierFloor=nil\nend\nlocal b=MoogleTelegraphs and MoogleTelegraphs.Settings and MoogleTelegraphs.Settings.aoeIDUserBlacklist\nif b then\n    for _,id in ipairs({23552,23553,23555,23556}) do\n        if type(b[id])==\"table\" and b[id].source==\"KaptinTower966\" then b[id]=nil end\n    end\nend",
						conditions = 
						{
							
							{
								"b953dd6e-2ac8-2ad3-94f6-2ff328b9cb5d",
								true,
							},
						},
						name = "Restore visual filters",
						uuid = "a1d08290-ac65-1e90-9dd9-d03bf389c1a8",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.oldMapID==966",
						dequeueIfLuaFalse = true,
						name = "Leaving Tower",
						uuid = "b953dd6e-2ac8-2ad3-94f6-2ff328b9cb5d",
						version = 3,
					},
				},
			},
			eventType = 11,
			name = "[NieR] Tower - Restore on Exit",
			uuid = "a659f28c-31ff-7d9e-8d3a-fbc98a59b3b1",
			version = 2,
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
						actionLua = "self.used=true\nlocal a=eventArgs\nlocal now=Now()\nlocal s=data.kaptinAntlion\nif not s or now>s.last+8000 then\n    s={seen={}}\n    data.kaptinAntlion=s\n    function s.show(q,first,ms)\n        if q.u then Argus.deleteTimedShape(q.u) q.u=nil end\n        if ms<=0 then return end\n        local d\n        if first then\n            d=TensorCore.getCachedDrawer(0x410000FF,0x510000FF,0x670000FF,0xFF3838FF,2)\n        else\n            d=TensorCore.getCachedDrawer(0x190099FF,0x230099FF,0x2F0099FF,0xBF0099FF,1)\n        end\n        q.u=d:addTimedRect(ms,q.x,q.y,q.z,q.len,8,q.h,0,false,true)\n    end\nend\ns.last=now\nif s.seen[a.entityID] then return end\ns.seen[a.entityID]=true\n-- A type 8 ground charge reports the end of the lane.\nlocal h=TensorCore.convertHeading(a.heading)\nlocal len=a.aoeLength\nlocal q={x=a.x-len*math.sin(h),y=a.y,z=a.z-len*math.cos(h),\n    tx=a.x,tz=a.z,h=h,len=len,untilAt=now+6500}\ns[#s+1]=q\ns.show(q,#s==1,6500)",
						conditions = 
						{
							
							{
								"04171b59-e814-2e29-818f-b00790e52626",
								true,
							},
							
							{
								"49e91735-e714-2402-b37d-7a059561e6b2",
								true,
							},
						},
						name = "Trace charge to endpoint",
						uuid = "05870ffe-4fc8-11a6-a917-df2c4a13e861",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1164,
						},
						name = "Lunar Subterrane",
						uuid = "04171b59-e814-2e29-818f-b00790e52626",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.aoeID==35871 and eventArgs.contentID==12484",
						dequeueIfLuaFalse = true,
						name = "March preview",
						uuid = "49e91735-e714-2402-b37d-7a059561e6b2",
						version = 3,
					},
				},
			},
			eventType = 18,
			name = "[Lunar] Antlion - March Lanes",
			uuid = "9d7d140d-6b2f-f98e-b6c0-e57114fa44c2",
			version = 2,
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
						actionLua = "self.used=true\nlocal s=data.kaptinAntlion\nif not s or not s[1] then return end\nlocal a=eventArgs\nlocal now=Now()\nlocal n=0\nfor i,q in ipairs(s) do\n    if q.untilAt<=now then n=i\n    elseif a.castPosX and a.castPosZ then\n        if (q.tx-a.castPosX)^2+(q.tz-a.castPosZ)^2<1 then n=i break end\n    else\n        if q.untilAt-now<1450 then n=i end\n        break\n    end\nend\nif n==0 then return end\nfor i=1,n do\n    local q=table.remove(s,1)\n    if q.u then Argus.deleteTimedShape(q.u) end\nend\nif s[1] then s.show(s[1],true,s[1].untilAt-now)\nelse data.kaptinAntlion=nil end",
						conditions = 
						{
							
							{
								"7f7c6b3f-8fa7-8f2a-81b6-11a4aaba1488",
								true,
							},
							
							{
								"65695844-1e84-c5ac-9591-0f4c273f7ce8",
								true,
							},
						},
						name = "Clear hit and highlight next",
						uuid = "7a88c958-b0fc-6fe8-ace7-1209295ae2cb",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1164,
						},
						name = "Lunar Subterrane",
						uuid = "7f7c6b3f-8fa7-8f2a-81b6-11a4aaba1488",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "March hit",
						spellIDList = 
						{
							34817,
						},
						uuid = "65695844-1e84-c5ac-9591-0f4c273f7ce8",
						version = 3,
					},
				},
			},
			eventType = 2,
			name = "[Lunar] Antlion - Next Charge",
			uuid = "058099a9-398c-053a-b64c-828b45ec9b1d",
			version = 2,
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
						actionLua = "self.used=true\nlocal s=eventArgs.oldData.kaptinAntlion\nif s then\n    for _,q in ipairs(s) do\n        if q.u then Argus.deleteTimedShape(q.u) end\n    end\nend",
						conditions = 
						{
							
							{
								"f4549e22-dea9-b008-88f1-a36062ec81ab",
								true,
							},
						},
						name = "Clear charge lanes",
						uuid = "39ca52cc-42be-f35c-ac46-b1221517f12b",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.oldData.kaptinAntlion~=nil",
						dequeueIfLuaFalse = true,
						name = "Pending charges",
						uuid = "f4549e22-dea9-b008-88f1-a36062ec81ab",
						version = 3,
					},
				},
			},
			eventType = 9,
			name = "[Lunar] Antlion - Wipe Cleanup",
			uuid = "5cae2ce1-7557-4fa2-aa73-6a16af578ce7",
			version = 2,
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
						actionLua = "self.used=true\nlocal s=data.kaptinAntlion\nif s then\n    for _,q in ipairs(s) do\n        if q.u then Argus.deleteTimedShape(q.u) end\n    end\n    data.kaptinAntlion=nil\nend",
						conditions = 
						{
							
							{
								"0dfebaa5-5c4a-a72c-ac16-60efa11bfdc7",
								true,
							},
						},
						name = "Release remaining lanes",
						uuid = "93c005a8-5aa9-eadc-b64a-3be1b121dee0",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.oldMapID==1164",
						dequeueIfLuaFalse = true,
						name = "Leaving Lunar",
						uuid = "0dfebaa5-5c4a-a72c-ac16-60efa11bfdc7",
						version = 3,
					},
				},
			},
			eventType = 11,
			name = "[Lunar] Antlion - Exit Cleanup",
			uuid = "55df46b7-88a8-a7d7-a334-d3f88ab60244",
			version = 2,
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
						actionLua = "self.used=true\nlocal s=data.kaptinJeuno\nlocal now=Now()\nif s then\n    for u,t in pairs(s.owned) do if t<now then s.owned[u]=nil end end\n    return\nend\ns={owned={},bosses={}}\ndata.kaptinJeuno=s\nlocal danger=TensorCore.getMoogleDrawer()\nlocal green=TensorCore.getCachedDrawer(0x6500FF00,0x6500FF00,0x6500FF00,0xFF00FF00,2)\nlocal red=TensorCore.getCachedDrawer(0xFF0000FF,0xFF0000FF,0xFF0000FF,0xFFFFFFFF,2)\nlocal amber=TensorCore.getCachedDrawer(0x170080FF,0x220080FF,0x300080FF,0xC00080FF,1)\nfunction s.keep(u,ms)\n    if u then s.owned[u]=Now()+ms+500 end\n    return u\nend\nfunction s.erase(u)\n    if u and s.owned[u] then Argus.deleteTimedShape(u) s.owned[u]=nil end\nend\nfunction s.rect(ms,x,y,z,l,w,h,d)\n    return s.keep(danger:addTimedRect(ms,x,y,z,l,w,TensorCore.convertHeading(h),d or 0,false,true),ms+(d or 0))\nend\nfunction s.circle(ms,x,y,z,r,d)\n    return s.keep(danger:addTimedCircle(ms,x,y,z,r,d or 0,false,true),ms+(d or 0))\nend\nfunction s.cone(ms,x,y,z,r,angle,h,d)\n    return s.keep(danger:addTimedCone(ms,x,y,z,r,angle,TensorCore.convertHeading(h),d or 0,false,true),ms+(d or 0))\nend\nfunction s.donut(ms,x,y,z,inner,outer,d)\n    return s.keep(danger:addTimedDonut(ms,x,y,z,inner,outer,d or 0,false,true),ms+(d or 0))\nend\nfunction s.follow(ms,id,r,stack)\n    return s.keep((stack and green or danger):addTimedCircleOnEnt(ms,id,r,0,false,true),ms)\nend\nfunction s.beam(ms,id,target)\n    return s.keep(danger:addTimedRectOnEnt(ms,id,100,8,target,0,true,false,true),ms)\nend\nfunction s.goal(ms,x,y,z,r)\n    return s.keep(green:addTimedCircle(ms,x,y,z,r,0,false,true),ms)\nend\nfunction s.line(ms,x,y,z,a,b,c)\n    return s.keep(green:addTimedLine(ms,x,y,z,a,b,c,2,2,0),ms)\nend\nfunction s.edge(ms,x,y,z,a,b,c)\n    return s.keep(amber:addTimedLine(ms,x,y,z,a,b,c,2,2,0),ms)\nend\nfunction s.pin(ms,x,y,z,d)\n    local p=TensorCore.mGetPlayer().pos\n    local h=TensorCore.getHeadingToTarget(p,{x=x,y=y,z=z})\n    return s.keep(red:addTimedArrow(ms,x-7*math.sin(h),y,z-7*math.cos(h),h,4,1,3,3,d or 0,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY),ms+(d or 0))\nend\nfunction s.text(ms,msg) TensorCore.addAlertText(ms,msg,0.6,2,false) end\nfunction s.release()\n    local f=s.focus\n    if not f then return end\n    for var,prior in pairs(f.saved) do\n        if _G[var]==false then _G[var]=prior end\n    end\n    s.erase(f.ring)\n    s.focus=nil\nend",
						conditions = 
						{
							
							{
								"8d77668d-aee4-ee46-ba77-2d3d8cadc78e",
								true,
							},
							
							{
								"32031193-32a6-f664-aa3e-d57eafeced69",
								true,
							},
						},
						name = "Prepare and retire draw handles",
						uuid = "b3b03a83-6146-3317-8f9e-ad3dd673f214",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1248,
						},
						name = "Jeuno",
						uuid = "8d77668d-aee4-ee46-ba77-2d3d8cadc78e",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local s=data.kaptinJeuno\nreturn not s or next(s.owned)~=nil",
						dequeueIfLuaFalse = true,
						name = "Init or cleanup",
						uuid = "32031193-32a6-f664-aa3e-d57eafeced69",
						version = 3,
					},
				},
			},
			name = "[Jeuno] Arena drawings",
			throttleTime = 750,
			uuid = "9b7d457d-c04d-ebfb-a464-139c74812e82",
			version = 2,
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
						actionLua = "self.used=true\nlocal s=data.kaptinJeuno\nif not s then return end\nlocal i=eventArgs.a1\nlocal b=s.prishe\nif eventArgs.a2==4 then\n    local r=b and b.rods[i]\n    if r then\n        s.erase(r.origin)\n        for _,c in ipairs(r) do b.clear(c) end\n        b.rods[i]=nil\n        if not next(b.rods) then s.prishe=nil end\n    end\n    return\nend\nif not b or Now()-b.t>25000 then\n    b={t=Now(),rods={},hint=TensorCore.getCachedDrawer(0x110080FF,0x170080FF,0x200080FF,0xAB0080FF,1),\n        path=TensorCore.getCachedDrawer(0xB00080FF,0x940080FF,0x760080FF,0,0)}\n    s.prishe=b\n    function b.clear(c)\n        s.erase(c.hit) s.erase(c.preview) s.erase(c.line)\n        c.hit,c.preview,c.line=nil,nil,nil\n    end\n    local function inside(x,z) return math.abs(x-800)<34.99 and math.abs(z-400)<34.99 end\n    function b.show(c,initial)\n        b.clear(c)\n        local x,z=c.x,c.z\n        if not inside(x,z) then c.done=true return end\n        local ms=initial and 9700 or 1100\n        if not initial then c.hit=s.circle(ms,x,70,z,6) end\n        local u,v=x+c.dx,z+c.dz\n        if not inside(u,v) then return end\n        c.preview=s.keep(b.hint:addTimedCircle(ms,u,70,v,6,0,false,true),ms)\n        for n=2,4 do\n            if not inside(u+c.dx,v+c.dz) then break end\n            u,v=u+c.dx,v+c.dz\n        end\n        c.line=s.keep(b.path:addTimedLine(ms,x,70.05,z,u,70.05,v,2,2,0),ms)\n    end\nend\nif b.rods[i] then return end\n-- Fixed rod positions and headings in quarter turns, measured from south.\nlocal layout={\n    false,{785,385,2},{815,400,1},{800,415,2},{785,385,0},{815,400,-1},{800,415,0},\n    {800,385,0},{785,400,-1},{815,415,0},{800,385,2},{785,400,1},{815,415,2},\n    [50]={785,385,2},[51]={800,415,0},[52]={815,415,0},[53]={800,385,2}\n}\nlocal v=layout[i]\nlocal r={origin=s.circle(9700,v[1],70,v[2],6),x=v[1],z=v[2],first=true}\nb.rods[i]=r\nfor n=0,2 do\n    local h=v[3]*math.pi/2+n*2*math.pi/3\n    local c={x=r.x,z=r.z,dx=4*math.sin(h),dz=4*math.cos(h)}\n    r[n+1]=c\n    b.show(c,true)\nend",
						conditions = 
						{
							
							{
								"b7309f20-b6ad-81f2-8f79-2ff08db64f67",
								true,
							},
							
							{
								"c18b075e-9528-07fb-8854-b077f00b0aab",
								true,
							},
						},
						name = "Read rod orientations",
						uuid = "f6bcbece-e995-e9ae-a3f3-d7df9375984e",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1248,
						},
						name = "Jeuno",
						uuid = "b7309f20-b6ad-81f2-8f79-2ff08db64f67",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local a=eventArgs\nlocal i=a.a1\nif not ((i>=2 and i<=13) or (i>=50 and i<=53)) then return false end\nif a.a2==4 and a.a3==8 then return true end\nif a.a2~=1 or a.a3~=2 then return false end\nlocal p=TensorCore.mGetPlayer().pos\nreturn math.abs(p.x-800)<40 and math.abs(p.z-400)<40",
						dequeueIfLuaFalse = true,
						name = "Storm rods",
						uuid = "c18b075e-9528-07fb-8854-b077f00b0aab",
						version = 3,
					},
				},
			},
			eventType = 14,
			name = "[Jeuno] Prishe - Banish Storm",
			uuid = "f5f798ab-b0a1-eda3-86ac-411524d31152",
			version = 2,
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
						actionLua = "self.used=true\nlocal s=data.kaptinJeuno\nif not s then return end\nlocal b=s.prishe\nif not b or Now()-b.t>25000 then return end\nlocal a=eventArgs\nlocal e=TensorCore.mGetEntity(a.entityID)\nlocal p=e and e.pos\nlocal x,z=p and p.x or a.castPosX,p and p.z or a.castPosZ\nif not x or not z then return end\nlocal function close(u,v) return (x-u)^2+(z-v)^2<1 end\nfor _,r in pairs(b.rods) do\n    if r.first and close(r.x,r.z) then\n        s.erase(r.origin)\n        r.first,r.origin=false,nil\n        for _,c in ipairs(r) do\n            c.x,c.z=c.x+c.dx,c.z+c.dz\n            b.show(c,false)\n        end\n        return\n    end\nend\nfor _,r in pairs(b.rods) do\n    for _,c in ipairs(r) do\n        if not c.done and (close(c.x,c.z) or close(c.x+c.dx,c.z+c.dz)) and\n           (not a.heading or c.dx*math.sin(a.heading)+c.dz*math.cos(a.heading)>3.9) then\n            -- Follow the confirmed hit rather than a fixed cadence.\n            if r.first then s.erase(r.origin) r.first,r.origin=false,nil end\n            local step=close(c.x,c.z) and 1 or 2\n            c.x,c.z=c.x+step*c.dx,c.z+step*c.dz\n            b.show(c,false)\n            return\n        end\n    end\nend",
						conditions = 
						{
							
							{
								"83154e80-053e-9ece-9919-4f31fe6dcb98",
								true,
							},
							
							{
								"c8730aa1-f015-6840-ae05-15dd2136096a",
								true,
							},
						},
						name = "Advance confirmed wave",
						uuid = "d28ebe54-51d1-9e82-b311-97ce15d32f41",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1248,
						},
						name = "Jeuno",
						uuid = "83154e80-053e-9ece-9919-4f31fe6dcb98",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "Cast IDs",
						spellIDList = 
						{
							40947,
						},
						uuid = "c8730aa1-f015-6840-ae05-15dd2136096a",
						version = 3,
					},
				},
			},
			eventType = 2,
			name = "[Jeuno] Prishe - Moving puddles",
			uuid = "41779f27-e6b3-3811-89d5-0a0a4bcb64c6",
			version = 2,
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
						actionLua = "self.used=true\nlocal s=data.kaptinJeuno\nif not s then return end\nlocal a=eventArgs\ns.bosses[a.entityContentID]=a.entityID\ns.watch=Now()+155000",
						conditions = 
						{
							
							{
								"a51818f4-ae95-8ee8-9fd6-e8f5bbfe166d",
								true,
							},
							
							{
								"ffd84da6-56eb-c963-98ca-1d59608d2169",
								true,
							},
						},
						name = "Remember the three bosses",
						uuid = "050eea80-d2d2-7e2d-8a06-415455db845f",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1248,
						},
						name = "Jeuno",
						uuid = "a51818f4-ae95-8ee8-9fd6-e8f5bbfe166d",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "Cast IDs",
						spellIDList = 
						{
							41057,
							41058,
							41059,
						},
						uuid = "ffd84da6-56eb-c963-98ca-1d59608d2169",
						version = 3,
					},
				},
			},
			eventType = 3,
			name = "[Jeuno] Ark Angels - Decisive Battle",
			uuid = "cc9fed5b-3b54-3958-9788-3aafecda5041",
			version = 2,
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
						actionLua = "self.used=true\nlocal s=data.kaptinJeuno\nif not s then return end\nlocal a=eventArgs\nif a.kind==\"Lose\" then\n    s.watch=nil\n    if s.focus then s.release() end\nelse\n    s.watch=Now()+155000\nend",
						conditions = 
						{
							
							{
								"b5fd8080-f916-e342-b772-467b399f7227",
								true,
							},
							
							{
								"87f70d93-5b7a-19c5-b77a-f419502024f1",
								true,
							},
						},
						name = "Watch my mark and restore AoE",
						uuid = "861f38a1-4720-a1ae-8f19-4d2e8b76265d",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1248,
						},
						name = "Jeuno",
						uuid = "b5fd8080-f916-e342-b772-467b399f7227",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local a=eventArgs\nreturn (a.buffID==4192 or a.buffID==4194 or a.buffID==4196) and a.entityID==TensorCore.mGetPlayer().id",
						dequeueIfLuaFalse = true,
						name = "My Hero status",
						uuid = "87f70d93-5b7a-19c5-b77a-f419502024f1",
						version = 3,
					},
				},
			},
			eventType = 8,
			name = "[Jeuno] Ark Angels - Hero marks",
			uuid = "44f7e008-0a8e-b58f-ad65-b0390a529f07",
			version = 2,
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
						actionLua = "self.used=true\nlocal s=data.kaptinJeuno\nif not s then return end\nlocal now,p=Now(),TensorCore.mGetPlayer()\nif not p or not p.alive or not p.incombat or p.localmapid~=1248 or now>=(s.watch or 0) then\n    s.release()\n    return\nend\nlocal cid\nif TensorCore.hasBuff(p,4192) then cid=13643\nelseif TensorCore.hasBuff(p,4194) then cid=13641\nelseif TensorCore.hasBuff(p,4196) then cid=13642 end\nif not cid then\n    if s.focus then s.release() end\n    return\nend\nlocal f=s.focus\nif not f or f.cid~=cid then\n    s.release()\n    f={cid=cid,saved={},retry=0,scan=0}\n    s.focus=f\nend\n-- Read only the active routine's actual Quick Toggles, once on entry.\nif not f.vars then\n    local api=TensorCore.API.TensorACR\n    local list=api and api.getQuickToggles()\n    if list and next(list) then\n        f.vars={}\n        for _,qt in pairs(list) do\n            local v=qt.var\n            if v and (v:match(\"_AOE$\") or v:match(\"_SmartAOE$\") or v:match(\"_ForceAOE$\")) and type(_G[v])==\"boolean\" then\n                f.vars[#f.vars+1]=v\n                f.saved[v]=_G[v]\n            end\n        end\n    end\nend\nif f.vars then\n    for _,v in ipairs(f.vars) do if _G[v]==true then _G[v]=false end end\nend\nlocal boss=s.bosses[cid] and TensorCore.mGetEntity(s.bosses[cid])\nif not boss or boss.contentid~=cid or not boss.alive then\n    if now<f.scan then return end\n    f.scan=now+1000\n    boss=nil\n    for _,e in pairs(TensorCore.entityList(\"contentid=\"..cid) or {}) do\n        if e.contentid==cid and e.alive and e.targetable and e.attackable then\n            s.bosses[cid],boss=e.id,e\n            break\n        end\n    end\nend\nif not boss or not boss.attackable or not boss.targetable then return end\nif f.id~=boss.id then\n    s.erase(f.ring)\n    f.id=boss.id\n    f.ring=s.follow(125000,boss.id,3,true)\nend\nlocal target=TensorCore.mGetTarget()\nif now>=f.retry and (not target or (target.id~=boss.id and target.attackable)) then\n    Player:SetTarget(boss.id)\n    f.retry=now+700\nend",
						conditions = 
						{
							
							{
								"9811b5b5-9887-b5af-a7f2-989ddefd49c0",
								true,
							},
							
							{
								"ba25fc60-2270-d57d-afb0-77890b4bdb70",
								true,
							},
						},
						name = "Target my boss and limit AoE",
						uuid = "251d3bf9-8f31-bdb6-830b-d55b5638fc5d",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1248,
						},
						name = "Jeuno",
						uuid = "9811b5b5-9887-b5af-a7f2-989ddefd49c0",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local s=data.kaptinJeuno\nreturn s and (s.focus~=nil or s.watch~=nil and Now()<s.watch)",
						dequeueIfLuaFalse = true,
						name = "During assignments",
						uuid = "ba25fc60-2270-d57d-afb0-77890b4bdb70",
						version = 3,
					},
				},
			},
			name = "[Jeuno] Ark Angels - Assigned boss",
			throttleTime = 175,
			uuid = "77703052-20bf-3807-8361-c699166f5fd6",
			version = 2,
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
						actionLua = "self.used=true\nlocal s=data.kaptinJeuno\nif not s then return end\ns.release()",
						conditions = 
						{
							
							{
								"742c7563-3ff9-434a-b269-fd2778c60cff",
								true,
							},
							
							{
								"9ede0f4a-ac3b-bb8a-b3d7-d35a6ee287b1",
								true,
							},
						},
						name = "Restore rotation toggles",
						uuid = "da8b98dc-0011-4adb-8ab0-701b2494a1ab",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1248,
						},
						name = "Jeuno",
						uuid = "742c7563-3ff9-434a-b269-fd2778c60cff",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return data.kaptinJeuno and data.kaptinJeuno.focus~=nil",
						dequeueIfLuaFalse = true,
						name = "Assignment active",
						uuid = "9ede0f4a-ac3b-bb8a-b3d7-d35a6ee287b1",
						version = 3,
					},
				},
			},
			eventType = 10,
			name = "[Jeuno] Ark Angels - Release on death",
			uuid = "303177c4-bb61-c7f4-8b65-6b18c9f3569e",
			version = 2,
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
						actionLua = "self.used=true\nlocal s=data.kaptinJeuno\nif not s then return end\ns.follow(5500,eventArgs.targetID,6)",
						conditions = 
						{
							
							{
								"6476e479-2324-1e41-b34f-af5d85dad30d",
								true,
							},
							
							{
								"6df34b8b-e684-0956-9a91-9b2897f8e18c",
								true,
							},
						},
						name = "Follow tankbusters",
						uuid = "357d4a5f-283e-54fd-844f-fdefe5b64f5d",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1248,
						},
						name = "Jeuno",
						uuid = "6476e479-2324-1e41-b34f-af5d85dad30d",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "Cast IDs",
						spellIDList = 
						{
							41079,
						},
						uuid = "6df34b8b-e684-0956-9a91-9b2897f8e18c",
						version = 3,
					},
				},
			},
			eventType = 3,
			name = "[Jeuno] Ark Angels - Cloudsplitter",
			uuid = "5a846361-3f6e-6a8c-8454-5c1a9e1b5d77",
			version = 2,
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
						actionLua = "self.used=true\nlocal s=data.kaptinJeuno\nif not s then return end\ns.arks=s.arks or {}\ns.arks.turn=eventArgs.markerID==167 and -math.pi/6 or math.pi/6\ns.arks.turnAt=Now()",
						conditions = 
						{
							
							{
								"99f38316-82ad-86f6-8a33-d58140c790e4",
								true,
							},
							
							{
								"309b5949-9c4c-7e8c-bc1f-73afd77f176a",
								true,
							},
							
							{
								"90ae0760-4c72-bade-a49c-e4b1d30457f2",
								true,
							},
						},
						name = "Track spin direction",
						uuid = "ffafa9be-ae95-8c51-bca3-8cff96e2e47e",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1248,
						},
						name = "Jeuno",
						uuid = "99f38316-82ad-86f6-8a33-d58140c790e4",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 2,
						eventEntityContentID = 13643,
						name = "Actor",
						uuid = "309b5949-9c4c-7e8c-bc1f-73afd77f176a",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgType = 3,
						markerIDList = 
						{
							167,
							168,
						},
						name = "Markers",
						uuid = "90ae0760-4c72-bade-a49c-e4b1d30457f2",
						version = 3,
					},
				},
			},
			eventType = 4,
			name = "[Jeuno] Ark Angels - Havoc Spiral",
			uuid = "c3c5cfa1-1f35-43b6-899b-a2e8dbfd6a66",
			version = 2,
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
						actionLua = "self.used=true\nlocal s=data.kaptinJeuno\nif not s then return end\nlocal a = eventArgs\nlocal id,x,z,h = a.aoeID,a.x,a.z,a.heading\nlocal ms = math.floor(a.duration*1000+325)\ns.arks = s.arks or {}\nlocal k = s.arks\nif id==41081 then\n    s.rect(ms,x,-750,z,50,5,h)\nelseif id==41082 then\n    s.text(ms,\"Look away from the orb\")\nelseif id==41083 then\n    -- Wait until both ice grids have resolved before showing the full bloom.\n    s.circle(ms-7850,x,-750,z,20,7850)\nelseif id==41084 then\n    s.cone(ms,x,-750,z,40,math.rad(40),h)\nelseif id==41085 then\n    -- Don't send the player into the still-active fans.\n    s.donut(ms-2650,x,-750,z,3,40,2650)\n    s.pin(ms-2650,x,-750,z,2650)\nelseif id==41092 then\n    for i=0,1 do\n        local r=h+i*math.pi/2\n        s.rect(ms,x-50*math.sin(r),-750,z-50*math.cos(r),100,12,r)\n    end\nelseif id==41063 then\n    -- The channel ends before the four pulses. Only the rear is safe.\n    k.cleave=s.cone(14900,x,-750,z,40,math.rad(240),h)\n    k.rear=s.pin(14900,x-4*math.sin(h),-750,z-4*math.cos(h))\nelseif id==41070 then\n    k.spins=k.spins or {}\n    k.spins[a.entityID]={x=x,z=z,h=h,count=0,uuid=s.cone(ms,x,-750,z,30,math.pi/6,h)}\nelseif id==41073 then\n    -- Charge telegraphs report the destination, not the starting point.\n    local now=Now()\n    if not k.rush or now-k.rush.start>12000 then k.rush={start=now} end\n    local r=k.rush\n    if #r>=4 then return end\n    local u,v=math.sin(h),math.cos(h)\n    local ax,az=x-u*a.aoeLength,z-v*a.aoeLength\n    r[#r+1]={x=x,z=z,u=u,v=v,\n        uuid=s.rect(9000,ax,-750,az,a.aoeLength,10,h)}\nelseif id==41074 then\n    k.finish=s.circle(4650,x,-750,z,20,4900)\n    local r=k.rush\n    if not r or #r~=4 or Now()-r.start>5500 then return end\n    -- Require a pocket clear of all four strips AND the finishing circle.\n    local best,bx,bz=1.5\n    for i=0,63 do\n        local t=math.pi*i/32\n        for radius=6,22,3 do\n            local px,pz=865+radius*math.sin(t),-820+radius*math.cos(t)\n            local gap=math.min(25-radius,math.sqrt((x-px)^2+(z-pz)^2)-20)\n            if gap>best then\n                for _,b in ipairs(r) do\n                    gap=math.min(gap,math.abs((px-b.x)*b.v-(pz-b.z)*b.u)-5)\n                end\n                if gap>best then best,bx,bz=gap,px,pz end\n            end\n        end\n    end\n    if bx then k.pocket=s.pin(9500,bx,-750,bz) end\nend",
						conditions = 
						{
							
							{
								"6bafba84-35f7-221a-a2fd-47893a567522",
								true,
							},
							
							{
								"0eb4a012-4108-104b-adc5-a0e35682eefe",
								true,
							},
						},
						name = "Read blades, fans, charges and cones",
						uuid = "3ceba546-d487-8bdb-862c-3b12a17059bf",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1248,
						},
						name = "Jeuno",
						uuid = "6bafba84-35f7-221a-a2fd-47893a567522",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local id=eventArgs.aoeID\nreturn id==41063 or id==41070 or id==41073 or id==41074 or id>=41081 and id<=41085 or id==41092",
						dequeueIfLuaFalse = true,
						name = "Attack geometry",
						uuid = "0eb4a012-4108-104b-adc5-a0e35682eefe",
						version = 3,
					},
				},
			},
			eventType = 18,
			name = "[Jeuno] Ark Angels - Attack patterns",
			uuid = "98979df8-4dbe-04ba-8cba-78eb17b1217b",
			version = 2,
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
						actionLua = "self.used=true\nlocal s=data.kaptinJeuno\nif not s then return end\nlocal a,k=eventArgs,s.arks\nif a.spellID==41087 and s.dragons then\n    s.erase(s.dragons[a.targetID])\n    s.dragons[a.targetID]=nil\n    for _,id in ipairs(a.hitTargets or {}) do\n        if id==TensorCore.mGetPlayer().id then\n            for _,u in pairs(s.dragons) do s.erase(u) end\n            s.dragons=nil\n            break\n        end\n    end\n    return\nend\nif not k then return end\nlocal id=a.spellID\nif id==41070 or id==41071 then\n    local b=k.spins and k.spins[a.entityID]\n    if not b then return end\n    if b.uuid then s.erase(b.uuid) b.uuid=nil end\n    b.count=b.count+1\n    if b.count>=8 then\n        k.spins[a.entityID]=nil\n        if not next(k.spins) then\n            k.spins=nil\n            -- All eight waves resolved. A central 6y disk leaves room for the 16y knockback.\n            s.goal(3500,b.x,-750,b.z,6)\n        end\n        return\n    end\n    if id==41070 then\n        if k.turnAt and Now()-k.turnAt<8000 then b.step=k.turn end\n    else\n        local d=math.sin(a.heading-b.h)\n        if math.abs(d)>0.25 then b.step=d>0 and math.pi/6 or -math.pi/6 end\n    end\n    b.h=a.heading\n    if b.step then b.uuid=s.cone(1450,b.x,-750,b.z,30,math.pi/6,b.h+b.step) end\nelseif id==41075 then\n    local r=k.rush\n    if r and #r>0 then s.erase(table.remove(r,1).uuid) end\nelseif id==41077 then\n    if k.rush then for _,b in ipairs(k.rush) do s.erase(b.uuid) end end\n    if k.finish then s.erase(k.finish) end\n    if k.pocket then s.erase(k.pocket) end\n    k.rush,k.finish,k.pocket=nil,nil,nil\nelseif id==41065 then\n    if k.cleave then s.erase(k.cleave) end\n    if k.rear then s.erase(k.rear) end\n    k.cleave,k.rear=nil,nil\nelseif k.orbs then\n    local e=TensorCore.mGetEntity(a.entityID)\n    if e and e.pos then\n        for i=#k.orbs,1,-1 do\n            local b=k.orbs[i]\n            if (e.pos.x-b.x)^2+(e.pos.z-b.z)^2<1 then\n                s.erase(b.uuid)\n                table.remove(k.orbs,i)\n            end\n        end\n    end\nend",
						conditions = 
						{
							
							{
								"d18865d1-bdb9-e22b-9211-dbca9aaff52c",
								true,
							},
							
							{
								"d7a9d80e-02f3-5bd3-a20c-2021c33aebc1",
								true,
							},
						},
						name = "Advance volleys and clear resolved hits",
						uuid = "74bc713f-61dd-71d2-940c-bb9f918e7b2b",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1248,
						},
						name = "Jeuno",
						uuid = "d18865d1-bdb9-e22b-9211-dbca9aaff52c",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "Cast IDs",
						spellIDList = 
						{
							41070,
							41071,
							41075,
							41077,
							41065,
							41094,
							40628,
							41087,
						},
						uuid = "d7a9d80e-02f3-5bd3-a20c-2021c33aebc1",
						version = 3,
					},
				},
			},
			eventType = 2,
			name = "[Jeuno] Ark Angels - Follow-ups",
			uuid = "5b44ff31-1997-8d92-9654-4f1e1ff2bf31",
			version = 2,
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
						actionLua = "self.used=true\nlocal s=data.kaptinJeuno\nif not s then return end\nlocal e=TensorCore.mGetEntity(eventArgs.entityID)\nif not e or not e.pos then return end\ns.arks=s.arks or {}\nlocal k=s.arks\nif not k.orbs or #k.orbs>=5 then k.orbs={} end\nlocal x,z=e.pos.x,e.pos.z\nk.orbs[#k.orbs+1]={x=x,z=z,uuid=s.circle(18400,x,-750,z,6)}",
						conditions = 
						{
							
							{
								"f417bbda-ddc3-478e-be2b-5e9ccb265f85",
								true,
							},
							
							{
								"88416202-d281-36ae-b9b5-b6f9a636f69d",
								true,
							},
							
							{
								"da6c1973-b0e2-8d61-a369-ba29822fa9e0",
								true,
							},
						},
						name = "Mark orb explosions",
						uuid = "6b04383e-33d5-aebb-868b-debd3ad896b3",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1248,
						},
						name = "Jeuno",
						uuid = "f417bbda-ddc3-478e-be2b-5e9ccb265f85",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 2,
						eventEntityContentID = 2014407,
						name = "Actor",
						uuid = "88416202-d281-36ae-b9b5-b6f9a636f69d",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						comparator = 3,
						dequeueIfLuaFalse = true,
						eventArgType = 2,
						eventIntValue = 1,
						name = "Orb appears",
						uuid = "da6c1973-b0e2-8d61-a369-ba29822fa9e0",
						version = 3,
					},
				},
			},
			eventType = 19,
			name = "[Jeuno] Ark Angels - Divine Dominion",
			uuid = "c4c2d617-051e-5610-8342-f0a05097a999",
			version = 2,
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
						actionLua = "self.used=true\nlocal s=data.kaptinJeuno\nif not s then return end\nlocal a=eventArgs\nif a.markerID==305 then\n    s.follow(9500,a.entityID,6,true)\nelse\n    local n=a.markerID==557 and 1 or a.markerID==566 and 2 or 3\n    s.dragons=s.dragons or {}\n    s.erase(s.dragons[a.entityID])\n    s.dragons[a.entityID]=s.follow(10000+3000*(n-1),a.entityID,6,true)\nend",
						conditions = 
						{
							
							{
								"5d903e0b-a69b-f7dd-9ad6-ad22b496861e",
								true,
							},
							
							{
								"fb4872bc-afa4-f1a3-89e4-e813bab6e712",
								true,
							},
							
							{
								"e86f2318-fe34-5ec4-b100-65d48c142562",
								true,
							},
						},
						name = "Follow stack targets",
						uuid = "d1aa6037-4ca1-0002-9441-086ed3a2ea80",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1248,
						},
						name = "Jeuno",
						uuid = "5d903e0b-a69b-f7dd-9ad6-ad22b496861e",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgType = 3,
						markerIDList = 
						{
							305,
							557,
							566,
							567,
						},
						name = "Markers",
						uuid = "fb4872bc-afa4-f1a3-89e4-e813bab6e712",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer().pos\nreturn math.abs(p.x-865)<36 and math.abs(p.z+820)<36",
						dequeueIfLuaFalse = true,
						name = "Ark arena",
						uuid = "e86f2318-fe34-5ec4-b100-65d48c142562",
						version = 3,
					},
				},
			},
			eventType = 4,
			name = "[Jeuno] Ark Angels - Party stacks",
			uuid = "d21c6faa-0789-b386-bdb0-4e0a78716d09",
			version = 2,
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
						actionLua = "self.used=true\nlocal s=data.kaptinJeuno\nif not s then return end\ns.text(5300,\"Kite your clone\")",
						conditions = 
						{
							
							{
								"5c1a06f4-e598-8a6b-b98b-b90c7a741ef0",
								true,
							},
							
							{
								"dc685907-aa66-becc-b0b4-654bc144a0ad",
								true,
							},
							
							{
								"4a0d6123-5429-12c6-ac16-e75a5905686a",
								true,
							},
						},
						name = "Warn the tethered player",
						uuid = "df736a83-ddc2-eb0a-b9e5-915bc7947cde",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1248,
						},
						name = "Jeuno",
						uuid = "5c1a06f4-e598-8a6b-b98b-b90c7a741ef0",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						comparator = 3,
						dequeueIfLuaFalse = true,
						eventArgType = 5,
						eventIntValue = 293,
						name = "Clone tether",
						uuid = "dc685907-aa66-becc-b0b4-654bc144a0ad",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local a=eventArgs\nreturn a.sourceEntityContentID==13640 and a.newTargetID==TensorCore.mGetPlayer().id",
						dequeueIfLuaFalse = true,
						name = "My tether",
						uuid = "4a0d6123-5429-12c6-ac16-e75a5905686a",
						version = 3,
					},
				},
			},
			eventType = 15,
			name = "[Jeuno] Ark Angels - Clone tether",
			uuid = "e3df768e-cd1b-04db-886c-c479df801680",
			version = 2,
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
						actionLua = "self.used=true\nlocal s=data.kaptinJeuno\nif not s then return end\ns.text(2300,eventArgs.spellID==41098 and \"Interrupt Meteor\" or \"Interrupt Mijin Gakure\")",
						conditions = 
						{
							
							{
								"25cf2f2c-de61-3f8d-a300-44a7175ceed2",
								true,
							},
							
							{
								"7f7e86e3-d013-d0c3-a867-b68c6cde07da",
								true,
							},
						},
						name = "Flag interruptible casts",
						uuid = "ee003cc3-e1ca-6c36-b918-76c9c44cf171",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1248,
						},
						name = "Jeuno",
						uuid = "25cf2f2c-de61-3f8d-a300-44a7175ceed2",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "Cast IDs",
						spellIDList = 
						{
							41098,
							41100,
						},
						uuid = "7f7e86e3-d013-d0c3-a867-b68c6cde07da",
						version = 3,
					},
				},
			},
			eventType = 3,
			name = "[Jeuno] Ark Angels - Interrupts",
			uuid = "5bb3cbca-02c5-fbae-aeba-c2c21b72df65",
			version = 2,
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
						actionLua = "self.used=true\nlocal s=data.kaptinJeuno\nif not s then return end\nlocal id=eventArgs.spellID\nif id==40786 then\n    s.spawnUntil=Now()+60000\nelse\n    s.night={at=Now(),id=id}\nend",
						conditions = 
						{
							
							{
								"3b558a78-251c-a3ed-b9ad-187ddf4bb760",
								true,
							},
							
							{
								"e5d2b788-3c15-6197-8bd3-554300629f46",
								true,
							},
						},
						name = "Track cleave sequence",
						uuid = "ead38c1a-f8e2-2562-83db-cc8bc4484a5c",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1248,
						},
						name = "Jeuno",
						uuid = "3b558a78-251c-a3ed-b9ad-187ddf4bb760",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "Cast IDs",
						spellIDList = 
						{
							40786,
							42020,
							42021,
							42022,
							42023,
						},
						uuid = "e5d2b788-3c15-6197-8bd3-554300629f46",
						version = 3,
					},
				},
			},
			eventType = 3,
			name = "[Jeuno] Shadow Lord - Shadow Spawn",
			uuid = "602f0fd5-30c1-f2d6-8206-d7f375796948",
			version = 2,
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
						actionLua = "self.used=true\nlocal s=data.kaptinJeuno\nif not s then return end\nlocal a,now=eventArgs,Now()\nlocal q=s.cleaves\nif not q then\n    q={}\n    s.cleaves=q\n    -- One imminent swing at a time, even while a clone is winding up.\n    function q.show(t)\n        while q[1] and q[1].at<t-250 do table.remove(q,1) end\n        local v=q[1]\n        if q.active==v then return end\n        if q.active then\n            s.erase(q.red)\n            if q.extra then s.erase(q.extra) end\n            q.active,q.extra=nil,nil\n        end\n        if not v then return end\n        q.active=v\n        local life=math.max(100,math.floor(v.at-t+200))\n        q.red=s.cone(life,v.x,v.y,v.z,v.implode and 90 or 60,math.rad(v.angle),v.h)\n        if v.implode then\n            q.extra=s.cone(life,v.x,v.y,v.z,12,math.pi,v.h+math.pi)\n        elseif t>(s.spawnUntil or 0) then\n            local delay=math.max(0,life-4200)\n            q.extra=s.pin(life-delay,v.x-2.7*math.sin(v.h),v.y,v.z-2.7*math.cos(v.h),delay)\n        end\n    end\nend\nlocal id,h=a.aoeID,a.heading\nlocal at=now+1000*a.duration+300\nlocal function add(spell,angle,dir,delta)\n    local impact=at+delta\n    for _,v in ipairs(q) do\n        if v.id==spell and math.abs(v.at-impact)<700 then\n            -- The short follow-up cast confirms or corrects the prediction.\n            if delta==0 and (math.cos(v.h-dir)<0.99999 or math.abs(v.x-a.x)+math.abs(v.z-a.z)>0.1) then\n                v.x,v.y,v.z,v.h,v.at=a.x,a.y,a.z,dir,impact\n                if q.active==v then\n                    s.erase(q.red)\n                    if q.extra then s.erase(q.extra) end\n                    q.active,q.extra=nil,nil\n                end\n            end\n            return\n        end\n    end\n    q[#q+1]={id=spell,x=a.x,y=a.y,z=a.z,h=dir,at=impact,angle=angle,implode=angle==180}\nend\nif id==40774 or id==40776 then\n    add(id,180,h,0)\nelseif id==42024 or id==42025 then\n    add(id,210,h,0)\nelseif id==40768 or id==40770 or id==42027 or id==42029 then\n    local turn=(id==40768 or id==42027) and 1 or -1\n    add(id,225,h,0)\n    add(id+1,270,h-turn*math.rad(157.5),2100)\nelse\n    add(id,270,h,0)\n    -- Both opening events may arrive in the same frame. Read the variant\n    -- here so the initial event ordering cannot hide the third swing.\n    local n=s.night\n    if id>=42028 and n and now-n.at<19000 then\n        local back=n.id==42021 or n.id==42023\n        local front=h+(id==42028 and math.pi/2 or -math.pi/2)\n        add(back and 42025 or 42024,210,front+(back and math.pi or 0),2100)\n    end\nend\ntable.sort(q,function(l,r) return l.at<r.at end)\nq.show(now)",
						conditions = 
						{
							
							{
								"801b1a10-6265-207d-91bd-9eb4058997f8",
								true,
							},
							
							{
								"9625a2af-63dc-e3c5-beeb-4d2f12c1d5f8",
								true,
							},
						},
						name = "Show next swing and dodge",
						uuid = "2b600719-c43c-a6b5-a807-4d44012c4e42",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1248,
						},
						name = "Jeuno",
						uuid = "801b1a10-6265-207d-91bd-9eb4058997f8",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local id=eventArgs.aoeID\nreturn id>=40768 and id<=40771 or id==40774 or id==40776\n    or id==42024 or id==42025 or id>=42027 and id<=42030",
						dequeueIfLuaFalse = true,
						name = "Cleave helpers",
						uuid = "9625a2af-63dc-e3c5-beeb-4d2f12c1d5f8",
						version = 3,
					},
				},
			},
			eventType = 18,
			name = "[Jeuno] Shadow Lord - Giga Slash and Implosion",
			uuid = "b2373584-f1b7-2bd0-a88c-e931812f21d2",
			version = 2,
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
						actionLua = "self.used=true\nlocal s=data.kaptinJeuno\nif not s then return end\nlocal q=s.cleaves\nif not q then return end\nlocal now=Now()\nfor i,v in ipairs(q) do\n    if v.id==eventArgs.spellID and math.abs(v.at-now)<1200 then\n        table.remove(q,i)\n        break\n    end\nend\nq.show(now)",
						conditions = 
						{
							
							{
								"7b841e32-d354-a781-b1a3-6ef37415f39e",
								true,
							},
							
							{
								"bfd29941-ad97-b955-97c9-6bfab6ea5507",
								true,
							},
						},
						name = "Advance confirmed swings",
						uuid = "ed83c7e8-1552-e2d3-bf57-4b17aa6553da",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1248,
						},
						name = "Jeuno",
						uuid = "7b841e32-d354-a781-b1a3-6ef37415f39e",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "Cast IDs",
						spellIDList = 
						{
							40768,
							40769,
							40770,
							40771,
							40774,
							40776,
							42024,
							42025,
							42027,
							42028,
							42029,
							42030,
						},
						uuid = "bfd29941-ad97-b955-97c9-6bfab6ea5507",
						version = 3,
					},
				},
			},
			eventType = 2,
			name = "[Jeuno] Shadow Lord - Cleave follow-ups",
			uuid = "046b3e9c-b87f-db67-a528-161ba96d382f",
			version = 2,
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
						actionLua = "self.used=true\nlocal s=data.kaptinJeuno\nif not s then return end\nlocal a=eventArgs\nlocal id,x,z,h=a.aoeID,a.x,a.z,a.heading\nlocal ms=math.floor(a.duration*1000+325)\nlocal now=Now()\nif id==40788 or (id>=40797 and id<=40800) then\n    -- Highlight each lane only as it approaches its turn.\n    local d=math.max(ms-4550,0)\n    s.rect(ms-d,x,-500,z,60,10,h,d)\nelseif id==40801 then\n    -- The 5y strips advance by one strip per hit on each side.\n    local d=math.max(ms-1050,0)\n    s.rect(ms-d,x,-500,z,5,60,h,d)\nelseif id==40778 then\n    for i=0,3 do\n        local r=i*math.pi/2\n        s.goal(ms,150+16*math.sin(r),-500,800+16*math.cos(r),6)\n    end\n    s.text(2700,\"Move onto a platform\")\nelseif id==40779 then\n    s.text(2500,\"Raidwide - floor returns\")\nelseif id==40780 then\n    s.circle(ms,x,-500,z,8)\nelseif id==40781 then\n    s.donut(ms,x,-500,z,5,15)\nelseif id==40782 then\n    s.rect(ms,x,-500,z,23,23,h)\nelseif id==40783 then\n    -- Inverse 23y square. Four strips outside the rotated square.\n    for i=0,3 do\n        local r=h+i*math.pi/2\n        s.rect(ms,x+11.5*math.sin(r),-500,z+11.5*math.cos(r),20,60,r)\n    end\nelseif id==41532 or id==40785 then\n    local q=s.kb or {}\n    s.kb=q\n    local at=now+ms-25\n    for _,v in ipairs(q) do if v.id==a.entityID and math.abs(v.at-at)<400 then return end end\n    q[#q+1]={id=a.entityID,x=x,z=z,h=h,at=at}\n    table.sort(q,function(l,r) return l.at<r.at end)\nend",
						conditions = 
						{
							
							{
								"f9e5e00c-cd9e-e5c4-b77c-ec9cb9bf061b",
								true,
							},
							
							{
								"fc5c650d-e336-a5d5-a82f-a6f5866aa176",
								true,
							},
						},
						name = "Trace lanes, waves, spikes and knockbacks",
						uuid = "cf131030-b4ea-01f4-a291-bb5bdf5db40f",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1248,
						},
						name = "Jeuno",
						uuid = "f9e5e00c-cd9e-e5c4-b77c-ec9cb9bf061b",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local id=eventArgs.aoeID\nreturn id>=40778 and id<=40783 or id==41532 or id==40785 or id==40788 or id>=40797 and id<=40801",
						dequeueIfLuaFalse = true,
						name = "Arena hazards",
						uuid = "fc5c650d-e336-a5d5-a82f-a6f5866aa176",
						version = 3,
					},
				},
			},
			eventType = 18,
			name = "[Jeuno] Shadow Lord - Umbra and platforms",
			uuid = "9ccba951-a2f2-8a55-be69-e6207332030e",
			version = 2,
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
						actionLua = "self.used=true\nlocal s=data.kaptinJeuno\nif not s then return end\nlocal q=s.kb\nif not q then return end\nlocal now=Now()\nwhile q[1] and q[1].at<now-150 do table.remove(q,1) end\nlocal v=q[1]\nif q.active==v and v then return end\nif q.active then\n    s.erase(q.pin) s.erase(q.line) s.erase(q.goal) s.erase(q.edge)\n    q.active=nil\nend\nif not v then s.kb=nil return end\nlocal ms=math.floor(v.at-now+150)\nif ms>5550 or ms<150 then return end\nq.active=v\nlocal u,w=math.sin(v.h),math.cos(v.h)\nq.edge=s.edge(ms,v.x,-500,v.z,v.x+60*u,-500,v.z+60*w)\n-- Dark Nebula pushes perpendicular to the line, away from it.\n-- Only offer an aim point when the start AND projected landing fit.\nlocal p=TensorCore.mGetPlayer().pos\nlocal best,bx,bz,ex,ez\nfor i=0,3 do\n    local r=i*math.pi/2\n    local x,z=150+16*math.sin(r),800+16*math.cos(r)\n    local side=(x-v.x)*w-(z-v.z)*u\n    for sign=-1,1,2 do\n        local d=math.max(0,2.7-sign*side)\n        local a,b=x+sign*d*w,z-sign*d*u\n        local c,e=a+sign*20*w,b-sign*20*u\n        local gap=(math.max(math.abs(c-150),math.abs(e-800))-16)^2+math.min(math.abs(c-150),math.abs(e-800))^2\n        if d<5 and gap<20 then\n            local cost=(a-p.x)^2+(b-p.z)^2+gap\n            if not best or cost<best then best,bx,bz,ex,ez=cost,a,b,c,e end\n        end\n    end\nend\nif best then\n    q.pin=s.pin(ms,bx,-500,bz)\n    q.line=s.line(ms,bx,-500,bz,ex,-500,ez)\n    q.goal=s.goal(ms,ex,-500,ez,1.7)\nend",
						conditions = 
						{
							
							{
								"9e4f4e51-3606-2df3-af8f-e7df9f3b5a55",
								true,
							},
							
							{
								"657d747e-7178-d885-b99a-fc7577cffd1a",
								true,
							},
						},
						name = "Show knockback start and landing",
						uuid = "dadacdb5-a110-ec81-b2c8-baa0f058bd58",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1248,
						},
						name = "Jeuno",
						uuid = "9e4f4e51-3606-2df3-af8f-e7df9f3b5a55",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local s=data.kaptinJeuno\nreturn s and s.kb~=nil",
						dequeueIfLuaFalse = true,
						name = "Pending push",
						uuid = "657d747e-7178-d885-b99a-fc7577cffd1a",
						version = 3,
					},
				},
			},
			name = "[Jeuno] Shadow Lord - Dark Nebula",
			throttleTime = 100,
			uuid = "45ca84fc-688e-1732-9d5a-08e0492b9a41",
			version = 2,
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
						actionLua = "self.used=true\nlocal s=data.kaptinJeuno\nif not s then return end\nlocal a=eventArgs\nlocal id,now=a.spellID,Now()\nlocal ms=math.floor(a.channelTimeMax*1000+320)\nif id==41899 then\n    s.stackCount=s.afterNight and 7 or 5\n    s.text(2100,\"Stack ×\"..s.stackCount)\nelseif id==41144 then\n    s.afterNight=true\n    s.teraAt=now+36000\nelseif id==40809 or id==40806 then\n    s.text(2400,id==40809 and \"Raidwide\" or \"Raidwide + bleed\")\nelseif id==41335 then\n    s.follow(ms,a.targetID,6)\nelseif id==40807 then\n    s.rageBoss=a.entityID\n    s.rageAt=now\n    s.rageLines=s.rageLines or {}\n    if s.rageTargets then\n        for target,t in pairs(s.rageTargets) do\n            if now-t<1500 and not s.rageLines[target] then\n                s.rageLines[target]=s.beam(ms+850,a.entityID,target)\n            end\n        end\n    end\nelse\n    local e=TensorCore.mGetEntity(a.entityID)\n    if not e or not e.pos then return end\n    local x,z=e.pos.x,e.pos.z\n    if id==41513 then\n        -- Preview vanishes well before Soul Binding actually detonates.\n        s.circle(3050,x,-500,z,9,math.max(0,ms+9600-3050))\n    elseif id==41514 then\n        s.circle(ms,x,-500,z,9)\n    else\n        local idx=id==40792 and 1 or id==41110 and 2 or 3\n        if not s.towers or now-s.towers.t>20000 then s.towers={t=now} end\n        local t=s.towers\n        if not t[idx] then\n            t[idx]={x=x,z=z,u=s.goal(ms,x,-500,z,3)}\n            if idx==1 then s.text(2300,\"Towers - 8 each\") end\n        end\n    end\nend",
						conditions = 
						{
							
							{
								"1c64b542-07d5-1d5f-b7df-5ceb659222eb",
								true,
							},
							
							{
								"ac9cd49b-60b3-a15c-93d3-d8372a005964",
								true,
							},
						},
						name = "Show sigils, soaks and incoming damage",
						uuid = "0af56ac1-335b-d14c-877c-6eb40c577674",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1248,
						},
						name = "Jeuno",
						uuid = "1c64b542-07d5-1d5f-b7df-5ceb659222eb",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "Cast IDs",
						spellIDList = 
						{
							41899,
							41144,
							40809,
							40806,
							41335,
							40807,
							41513,
							41514,
							40792,
							41110,
							41111,
						},
						uuid = "ac9cd49b-60b3-a15c-93d3-d8372a005964",
						version = 3,
					},
				},
			},
			eventType = 3,
			name = "[Jeuno] Shadow Lord - Sigils, towers and raid hits",
			uuid = "c21503a5-3863-7513-b71f-0ef32355e48c",
			version = 2,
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
						actionLua = "self.used=true\nlocal s=data.kaptinJeuno\nif not s then return end\nlocal a=eventArgs\nlocal now=Now()\nif a.markerID==545 then\n    s.erase(s.stack)\n    s.stack=s.follow(s.afterNight and 16300 or 14100,a.entityID,5,true)\nelseif a.markerID==471 then\n    s.rageTargets=s.rageTargets or {}\n    s.rageTargets[a.entityID]=now\n    if s.rageAt and now-s.rageAt<1500 and not s.rageLines[a.entityID] then\n        s.rageLines[a.entityID]=s.beam(5950,s.rageBoss,a.entityID)\n    end\nend",
						conditions = 
						{
							
							{
								"caeec8a2-20de-8142-b63a-f8c14e761c9a",
								true,
							},
							
							{
								"88cce319-5b8e-f3f0-a8c9-48d8ef273b8b",
								true,
							},
							
							{
								"f38f7ea6-2bfe-d599-8792-3088180c90e5",
								true,
							},
						},
						name = "Follow stack and line busters",
						uuid = "6ef25136-ad19-4720-943c-8f4853a28883",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1248,
						},
						name = "Jeuno",
						uuid = "caeec8a2-20de-8142-b63a-f8c14e761c9a",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgType = 3,
						markerIDList = 
						{
							545,
							471,
						},
						name = "Markers",
						uuid = "88cce319-5b8e-f3f0-a8c9-48d8ef273b8b",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer().pos\nreturn math.abs(p.x-150)<36 and math.abs(p.z-800)<36",
						dequeueIfLuaFalse = true,
						name = "Throne room",
						uuid = "f38f7ea6-2bfe-d599-8792-3088180c90e5",
						version = 3,
					},
				},
			},
			eventType = 4,
			name = "[Jeuno] Shadow Lord - Echoes and Rage",
			uuid = "d31e6066-59e8-fd23-b0c5-c8c3e7fab4a0",
			version = 2,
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
						actionLua = "self.used=true\nlocal s=data.kaptinJeuno\nif not s then return end\nlocal a=eventArgs\nlocal id=a.spellID\nif id==41900 then\n    s.stackCount=(s.stackCount or 5)-1\n    if s.stackCount==0 then s.erase(s.stack) s.stack=nil end\nelseif id==40808 then\n    if s.rageLines then for _,u in pairs(s.rageLines) do s.erase(u) end end\n    s.rageLines,s.rageTargets,s.rageAt=nil,nil,nil\nelseif id==41532 or id==40785 then\n    local q=s.kb\n    if q then\n        for i,v in ipairs(q) do\n            if v.id==a.entityID and math.abs(v.at-Now())<1000 then table.remove(q,i) break end\n        end\n    end\nelseif s.towers then\n    local t=s.towers\n    local idx=id==40792 and 1 or id==41110 and 2 or 3\n    if t[idx] then s.erase(t[idx].u) end\n    for _,target in ipairs(a.hitTargets or {}) do\n        if target==TensorCore.mGetPlayer().id then\n            for i=idx+1,3 do\n                if t[i] then s.erase(t[i].u) end\n            end\n            break\n        end\n    end\n    if idx==3 then s.towers=nil end\nend",
						conditions = 
						{
							
							{
								"8308df57-6edc-c27d-9468-eb3eee7dbe94",
								true,
							},
							
							{
								"7149c61f-6199-033c-a40a-23c61fbf70cd",
								true,
							},
						},
						name = "Remove completed assignments",
						uuid = "2df7125e-a488-eee0-a6d7-c02264f217e4",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1248,
						},
						name = "Jeuno",
						uuid = "8308df57-6edc-c27d-9468-eb3eee7dbe94",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "Cast IDs",
						spellIDList = 
						{
							41900,
							40808,
							41532,
							40785,
							40792,
							41110,
							41111,
						},
						uuid = "7149c61f-6199-033c-a40a-23c61fbf70cd",
						version = 3,
					},
				},
			},
			eventType = 2,
			name = "[Jeuno] Shadow Lord - Stack and soak cleanup",
			uuid = "1dd49482-603a-cdc0-be6d-490889d7e18b",
			version = 2,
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
						actionLua = "self.used=true\nlocal s=data.kaptinJeuno\nif not s then return end\nif Now()-s.teraAt<3000 then s.text(2800,\"Tera Slash - raidwide\") end\ns.teraAt=nil",
						conditions = 
						{
							
							{
								"5bc6fc7b-cc28-9120-84bb-9c56cb7402a1",
								true,
							},
							
							{
								"c44752ec-2743-5c7e-aa34-b6c65bcd3766",
								true,
							},
						},
						name = "Warn before the transition hit",
						uuid = "ee611d4e-bb2c-604a-8ed6-a08f78f1de37",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1248,
						},
						name = "Jeuno",
						uuid = "5bc6fc7b-cc28-9120-84bb-9c56cb7402a1",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local s=data.kaptinJeuno\nreturn s and s.teraAt and Now()>=s.teraAt",
						dequeueIfLuaFalse = true,
						name = "Transition ending",
						uuid = "c44752ec-2743-5c7e-aa34-b6c65bcd3766",
						version = 3,
					},
				},
			},
			name = "[Jeuno] Shadow Lord - Tera Slash",
			throttleTime = 350,
			uuid = "e5680a4d-0501-3fd6-bb04-8f0644d0bd07",
			version = 2,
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
						actionLua = "self.used=true\nlocal root=eventArgs.oldData or data\nlocal s=root.kaptinJeuno\nif not s then return end\ns.release()\nfor u in pairs(s.owned) do s.erase(u) end\nroot.kaptinJeuno=nil",
						conditions = 
						{
							
							{
								"0743f0d3-2c1e-d04e-b3c5-034328ce6c2d",
								true,
							},
						},
						name = "Restore AoE and clear Jeuno",
						uuid = "b18a4880-a1a2-53ae-8a43-7b9f8bbc6762",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.oldData and eventArgs.oldData.kaptinJeuno~=nil",
						dequeueIfLuaFalse = true,
						name = "Jeuno pull",
						uuid = "0743f0d3-2c1e-d04e-b3c5-034328ce6c2d",
						version = 3,
					},
				},
			},
			eventType = 9,
			name = "[Jeuno] Wipe cleanup",
			uuid = "aba3f681-9691-438f-8b42-59512aed40b6",
			version = 2,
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
						actionLua = "self.used=true\nlocal root=eventArgs.oldData or data\nlocal s=root.kaptinJeuno\nif not s then return end\ns.release()\nfor u in pairs(s.owned) do s.erase(u) end\nroot.kaptinJeuno=nil",
						conditions = 
						{
							
							{
								"f554aa58-4ba0-2cf1-9b6e-0b4d5f3fa4da",
								true,
							},
						},
						name = "Release Jeuno state",
						uuid = "e9227ac3-8bcb-89f9-a170-87d341f0bd4f",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.oldMapID==1248",
						dequeueIfLuaFalse = true,
						name = "Leaving Jeuno",
						uuid = "f554aa58-4ba0-2cf1-9b6e-0b4d5f3fa4da",
						version = 3,
					},
				},
			},
			eventType = 11,
			name = "[Jeuno] Exit cleanup",
			uuid = "ca976f23-95a8-c387-ad85-a01579f1a7c6",
			version = 2,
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
						actionLua = "self.used=true\nlocal a=eventArgs\nlocal s=data.kaptinDurante\nif not s then\n    local red=TensorCore.getCachedDrawer(0xFF0000FF,0xFF0000FF,0xFF0000FF,0xFFFFFFFF,2)\n    local danger=TensorCore.getMoogleDrawer()\n    local rim=TensorCore.getCachedDrawer(0x080000FF,0x100000FF,0x150000FF,0xBC5050FF,1)\n    s={owned={}}\n    data.kaptinDurante=s\n    function s.keep(u)\n        if u then s.owned[u]=true end\n        return u\n    end\n    function s.erase(u)\n        if u and s.owned[u] then Argus.deleteTimedShape(u) s.owned[u]=nil end\n    end\n    function s.clear()\n        for u in pairs(s.owned) do s.erase(u) end\n        s.fount,s.battery,s.pin,s.pending=nil,nil,nil,nil\n    end\n    function s.arrow(x,z,ms)\n        s.erase(s.pin)\n        local p=TensorCore.mGetPlayer().pos\n        local h=TensorCore.getHeadingToTarget(p,{x=x,y=219.9,z=z})\n        s.pin=s.keep(red:addTimedArrow(ms,x-7*math.sin(h),219.9,z-7*math.cos(h),h,4,1,3,3,0,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY))\n    end\n    function s.disk(x,z,r,ms,light)\n        return s.keep((light and rim or danger):addTimedCircle(ms,x,219.9,z,r,0,false,true))\n    end\n    function s.safe(points,r,x,z,gap,skip)\n        if x*x+(z+422)^2>(20-gap)^2 then return false end\n        for _,v in ipairs(points) do\n            if v~=skip and (x-v.x)^2+(z-v.z)^2<(r+gap)^2 then return false end\n        end\n        return true\n    end\n    function s.show(f,points,r,ms)\n        -- Match the real helpers to the early circles, independent of packet order.\n        local old=f.shown or {}\n        for _,v in ipairs(points) do\n            for i,b in ipairs(old) do\n                if (b.x-v.x)^2+(b.z-v.z)^2<0.25 then\n                    table.remove(old,i)\n                    if b.u and danger:updateTimedCircle(b.u,ms,v.x,219.9,v.z,r,0,false,true) then\n                        v.u=b.u\n                    else s.erase(b.u) end\n                    break\n                end\n            end\n            if not v.u then v.u=s.disk(v.x,v.z,r,ms) end\n        end\n        for _,b in ipairs(old) do s.erase(b.u) end\n        f.shown=points\n        local x,z=f.x,f.z\n        if not x or not s.safe(points,r,x,z,1.15) then\n            local p=TensorCore.mGetPlayer().pos\n            local best\n            x,z=nil,nil\n            local function pick(px,pz)\n                if not s.safe(points,r,px,pz,1.25) then return end\n                local score=(px-p.x)^2+(pz-p.z)^2\n                if not best or score<best then best,x,z=score,px,pz end\n            end\n            if #points==4 and r==11 then\n                -- Four stationary charges. Take the nearer perpendicular pocket.\n                local b=points[1]\n                local d=math.sqrt(b.x^2+(b.z+422)^2)\n                if d>1 then\n                    local u,w=10.4*(b.z+422)/d,-10.4*b.x/d\n                    pick(u,-422+w) pick(-u,-422-w)\n                end\n            elseif #points==6 and r==9 then\n                pick(0,-422)\n            elseif #points==10 and r==9 then\n                -- Include off-platform blasts when testing the grid.\n                for i=-1,1 do for j=-1,1 do pick(i*12.8,-422+j*12.8) end end\n            end\n        end\n        if x then\n            if not s.pin or f.x~=x or f.z~=z then s.arrow(x,z,ms) end\n            f.x,f.z=x,z\n        else\n            s.erase(s.pin) s.pin=nil\n        end\n    end\nend\nlocal id=a.spellID\nif id==35882 then\n    s.keep(TensorCore.getMoogleDrawer():addTimedCircleOnEnt(math.floor(1000*a.channelTimeMax+330),a.targetID,6,0,false,true))\n    return\nend\ns.boss=a.entityID\nif id==35003 then\n    s.clear()\n    s.fount={at=Now(),orbs={},seen={},actual={}}\nelseif id==35905 then\n    local f=s.fount\n    if not f or f.split or Now()-f.at>10000 then return end\n    f.split=true\n    if #f.orbs~=3 and #f.orbs~=5 then return end\n    local points={}\n    for _,v in ipairs(f.orbs) do\n        local u,w=12.8*math.cos(v.h),-12.8*math.sin(v.h)\n        points[#points+1]={x=v.x+u,z=v.z+w}\n        points[#points+1]={x=v.x-u,z=v.z-w}\n    end\n    s.show(f,points,9,16100)\nelseif id==36057 then\n    if not s.battery or Now()-s.battery.at>15000 then\n        s.clear()\n        s.battery={at=Now(),first={},second={}}\n    end\nend",
						conditions = 
						{
							
							{
								"36839f8e-0142-e581-88dc-fad7453551f3",
								true,
							},
							
							{
								"9f13c585-67c2-13b4-8d28-9d033009b8d3",
								true,
							},
						},
						name = "Predict the split and mark spreads",
						uuid = "cb813a69-045b-4873-8ace-d0fa78d80f54",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1164,
						},
						name = "Lunar Subterrane",
						uuid = "36839f8e-0142-e581-88dc-fad7453551f3",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "Cast IDs",
						spellIDList = 
						{
							35011,
							36057,
							35003,
							35905,
							35882,
							35001,
						},
						uuid = "9f13c585-67c2-13b4-8d28-9d033009b8d3",
						version = 3,
					},
				},
			},
			eventType = 3,
			name = "[Lunar] Durante - Forsaken Fount and Contrapasso",
			uuid = "d15f6d3d-122c-a5b0-98cf-5eab9b35fb75",
			version = 2,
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
						actionLua = "self.used=true\nlocal s=data.kaptinDurante\nif not s then return end\nlocal f=s.fount\nif not f or f.split or Now()-f.at>8000 or f.seen[eventArgs.entityID] then return end\nlocal e=TensorCore.mGetEntity(eventArgs.entityID)\nif not e or not e.pos then return end\nlocal p=e.pos\nf.seen[eventArgs.entityID]=true\nf.orbs[#f.orbs+1]={x=p.x,z=p.z,h=p.h}\nif #f.orbs~=4 then return end\n-- Reject the first four spawns of the five-orb variant.\nlocal rings,points=0,{}\nfor _,v in ipairs(f.orbs) do\n    local d=math.sqrt(v.x^2+(v.z+422)^2)\n    if math.abs(d-7)<0.4 then rings=rings+1\n    elseif math.abs(d-15)>0.4 then return end\n    points[#points+1]={x=v.x,z=v.z}\nend\nif rings==2 then s.show(f,points,11,8250) end",
						conditions = 
						{
							
							{
								"275f4bdf-6a1f-3407-9432-fb54cbf9a7da",
								true,
							},
							
							{
								"09119181-637b-e84d-a529-18c350442c9d",
								true,
							},
						},
						name = "Read orb positions and headings",
						uuid = "ecd6bcc9-7605-190e-95d0-4022ad9764ea",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1164,
						},
						name = "Lunar Subterrane",
						uuid = "275f4bdf-6a1f-3407-9432-fb54cbf9a7da",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 2,
						eventEntityContentID = 12585,
						name = "Aetheric Charge",
						uuid = "09119181-637b-e84d-a529-18c350442c9d",
						version = 3,
					},
				},
			},
			eventType = 5,
			name = "[Lunar] Durante - Aetheric Charges",
			uuid = "c28c7003-3c03-9399-8a28-6b9afb0a99da",
			version = 2,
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
						actionLua = "self.used=true\nlocal s=data.kaptinDurante\nif not s then return end\nlocal a=eventArgs\nlocal now=Now()\nif a.aoeID==36058 then\n    local q=s.battery\n    if not q or now-q.at>15000 then\n        s.clear()\n        q={at=now,first={},second={}}\n        s.battery=q\n    end\n    q.start=q.start or now\n    local wave=now-q.start<2050 and q.first or q.second\n    if #wave>=16 then return end\n    for _,v in ipairs(wave) do\n        if (v.x-a.x)^2+(v.z-a.z)^2<0.04 then return end\n    end\n    local v={x=a.x,z=a.z}\n    wave[#wave+1]=v\n    if wave==q.first then\n        v.u=s.disk(v.x,v.z,5,7000,true)\n        if #wave==16 then\n            -- Start opposite the innermost first-wave hit.\n            local b=wave[1]\n            local x,z=-b.x,-844-b.z\n            if s.safe(wave,5,x,z,1.15) then s.arrow(x,z,5300) end\n        end\n    end\nelseif a.aoeID==35002 then\n    s.clear()\n    local ms=math.floor(1000*a.duration+380)\n    s.disk(a.x,a.z,25,ms)\n    local d=math.sqrt(a.x^2+(a.z+422)^2)\n    if d+16.5>26.5 then s.arrow(-16.5*a.x/d,-422-16.5*(a.z+422)/d,ms) end\nelse\n    local f=s.fount\n    if not f or now-f.at>24000 then\n        f={at=now,orbs={},seen={},actual={}}\n        s.fount=f\n    end\n    for _,v in ipairs(f.actual) do if v.id==a.entityID then return end end\n    f.actual[#f.actual+1]={id=a.entityID,x=a.x,z=a.z}\n    f.r=a.aoeID==35006 and 11 or 9\n    f.ends=now+math.floor(a.duration*1000+430)\n    s.pending=now+160\nend",
						conditions = 
						{
							
							{
								"c4179da4-3185-8e8e-9bce-4e1ba3b6c40d",
								true,
							},
							
							{
								"c5d8fda9-48c2-c3bc-b086-0c94dc905176",
								true,
							},
						},
						name = "Read spiral order and blast positions",
						uuid = "a84a5523-c064-9d96-9954-900d061c83a1",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1164,
						},
						name = "Lunar Subterrane",
						uuid = "c4179da4-3185-8e8e-9bce-4e1ba3b6c40d",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local id=eventArgs.aoeID\nreturn id==36058 or id==35005 or id==35006 or id==35002",
						dequeueIfLuaFalse = true,
						name = "Durante blasts",
						uuid = "c5d8fda9-48c2-c3bc-b086-0c94dc905176",
						version = 3,
					},
				},
			},
			eventType = 18,
			name = "[Lunar] Durante - Duplicitous Battery and orbs",
			uuid = "c7fde664-0475-4e83-ad1a-ed3c92aa26c2",
			version = 2,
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
						actionLua = "self.used=true\nlocal s=data.kaptinDurante\nif not s then return end\ns.pending=nil\nlocal f=s.fount\nif not f or not f.ends or f.ends<=Now() then return end\nlocal n=#f.actual\nlocal points={}\nfor _,v in ipairs(f.actual) do points[#points+1]={x=v.x,z=v.z} end\nif (f.r==11 and n==4) or (f.r==9 and (n==10 or n==6 and #f.orbs<=3)) then\n    s.show(f,points,f.r,f.ends-Now())\nelse\n    -- Incomplete packet group: omit the safe arrow until the set is complete.\n    s.erase(s.pin) s.pin=nil\nend",
						conditions = 
						{
							
							{
								"72336b54-d474-2ec5-b74b-33fc1829b8eb",
								true,
							},
							
							{
								"40d77cc5-bef3-9381-bf36-c4f96d23431c",
								true,
							},
						},
						name = "Verify the safe spot against all centers",
						uuid = "3336a34a-bcb6-d0e9-a892-49eca65b434d",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1164,
						},
						name = "Lunar Subterrane",
						uuid = "72336b54-d474-2ec5-b74b-33fc1829b8eb",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local s=data.kaptinDurante\nreturn s and s.pending and Now()>=s.pending",
						dequeueIfLuaFalse = true,
						name = "All helpers received",
						uuid = "40d77cc5-bef3-9381-bf36-c4f96d23431c",
						version = 3,
					},
				},
			},
			name = "[Lunar] Durante - Explosion confirmation",
			throttleTime = 80,
			uuid = "44713707-c95f-f484-8d26-3cdf6d5d8040",
			version = 2,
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
						actionLua = "self.used=true\nlocal s=data.kaptinDurante\nif not s then return end\nlocal a=eventArgs\nif a.spellID~=34994 then\n    s.clear()\n    return\nend\nlocal q=s.battery\nif not q or not a.castPosX or not a.castPosZ then return end\nlocal function hit(wave)\n    for _,v in ipairs(wave) do\n        if (a.castPosX-v.x)^2+(a.castPosZ-v.z)^2<0.25 then\n            if v.hit then return end\n            v.hit=true\n            s.erase(v.u)\n            return v\n        end\n    end\nend\nlocal v=hit(q.first)\nif v then\n    if q.swapped then return end\n    s.erase(s.pin) s.pin=nil\n    if #q.first~=16 or #q.second~=16 then return end\n    -- The preview cast (36058) ends three seconds before the real impact.\n    -- Only move into a cleared circle outside all remaining hazards.\n    if s.safe(q.first,5,v.x,v.z,1.1,v) and s.safe(q.second,5,v.x,v.z,1.1) then\n        q.swapped=true\n        for _,b in ipairs(q.second) do b.u=s.disk(b.x,b.z,5,4400,true) end\n        s.arrow(v.x,v.z,2700)\n    end\nelseif hit(q.second) and not q.released then\n    q.released=true\n    s.erase(s.pin) s.pin=nil\nend",
						conditions = 
						{
							
							{
								"c3902f83-4207-89a4-b298-065864a83e0e",
								true,
							},
							
							{
								"7cfd0734-6ddd-06c8-9363-52393203f088",
								true,
							},
						},
						name = "Swap into the first resolved circle",
						uuid = "940ebe17-5119-4e31-85a8-fe526ce63b09",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1164,
						},
						name = "Lunar Subterrane",
						uuid = "c3902f83-4207-89a4-b298-065864a83e0e",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "Cast IDs",
						spellIDList = 
						{
							34994,
							35005,
							35006,
							35002,
						},
						uuid = "7cfd0734-6ddd-06c8-9363-52393203f088",
						version = 3,
					},
				},
			},
			eventType = 2,
			name = "[Lunar] Durante - Spiral dodge",
			uuid = "ea67ae18-27b1-6576-b222-d01e08327e7c",
			version = 2,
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
						actionLua = "self.used=true\nlocal root=eventArgs.oldData or data\nlocal s=root.kaptinDurante\nif s then\n    s.clear()\n    root.kaptinDurante=nil\nend",
						conditions = 
						{
							
							{
								"8517f3b4-c2ed-5e0f-9397-b99bafddcc1b",
								true,
							},
							
							{
								"35787b4c-5d08-7156-96bd-ad38126d6d14",
								true,
							},
							
							{
								"d6bb38eb-826d-1444-966d-94f2cf57f5da",
								true,
							},
							
							{
								"a8de9628-4057-489d-89e3-370b481aae06",
								true,
							},
						},
						name = "Clear unfinished attacks",
						uuid = "fa894977-0dfe-4973-82b2-9f36f98631b4",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1164,
						},
						name = "Lunar Subterrane",
						uuid = "8517f3b4-c2ed-5e0f-9397-b99bafddcc1b",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 2,
						eventEntityContentID = 12584,
						name = "Durante",
						uuid = "35787b4c-5d08-7156-96bd-ad38126d6d14",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgType = 3,
						eventBoolValue = 2,
						name = "Untargetable",
						uuid = "d6bb38eb-826d-1444-966d-94f2cf57f5da",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local s=data.kaptinDurante\nreturn s and s.boss==eventArgs.entityID",
						dequeueIfLuaFalse = true,
						name = "Main boss",
						uuid = "a8de9628-4057-489d-89e3-370b481aae06",
						version = 3,
					},
				},
			},
			eventType = 26,
			name = "[Lunar] Durante - Boss cleanup",
			uuid = "7f1d5f94-c95c-b991-8aab-1ba7a7e08aa1",
			version = 2,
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
						actionLua = "self.used=true\nlocal root=eventArgs.oldData or data\nlocal s=root.kaptinDurante\nif s then\n    s.clear()\n    root.kaptinDurante=nil\nend",
						conditions = 
						{
							
							{
								"7e59945c-5724-154c-b5a2-7ac6494127e9",
								true,
							},
						},
						name = "Clear Durante draws",
						uuid = "9cd55d56-a8a3-1090-ac79-2e75753b3be9",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.oldData and eventArgs.oldData.kaptinDurante~=nil",
						dequeueIfLuaFalse = true,
						name = "Durante pull",
						uuid = "7e59945c-5724-154c-b5a2-7ac6494127e9",
						version = 3,
					},
				},
			},
			eventType = 9,
			name = "[Lunar] Durante - Wipe cleanup",
			uuid = "1b59bf0c-587c-ec4f-8c72-6794a8b8145a",
			version = 2,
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
						actionLua = "self.used=true\nlocal root=eventArgs.oldData or data\nlocal s=root.kaptinDurante\nif s then\n    s.clear()\n    root.kaptinDurante=nil\nend",
						conditions = 
						{
							
							{
								"6263f55f-7a26-599c-91b0-d9fdadf7c963",
								true,
							},
						},
						name = "Release remaining draws",
						uuid = "08861d20-71f2-007e-a5dd-b38980a102c1",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.oldMapID==1164",
						dequeueIfLuaFalse = true,
						name = "Leaving Lunar",
						uuid = "6263f55f-7a26-599c-91b0-d9fdadf7c963",
						version = 3,
					},
				},
			},
			eventType = 11,
			name = "[Lunar] Durante - Exit cleanup",
			uuid = "4b8f53ba-ac29-c9d0-a9b7-9ca365ef6080",
			version = 2,
		},
	}, 
	inheritedProfiles = 
	{
	},
}



return tbl