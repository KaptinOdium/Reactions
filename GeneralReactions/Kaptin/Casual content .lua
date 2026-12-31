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
						conditionLua = "return eventArgs.aoeID == 37386",
						dequeueIfLuaFalse = true,
						name = "Heavyweight Needles cones (37386)",
						uuid = "dac8eed5-ccf7-9990-946c-2fda53aa83bb",
						version = 5,
					},
				},
			},
			eventType = 18,
			name = "[Tender Valley] Heavyweight Needles Unsafe Cones",
			timeout = 10,
			uuid = "6c945190-67b8-6392-a2dc-43143cee4629",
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
						conditionLua = "return eventArgs.aoeID == 39154 or eventArgs.aoeID == 39155",
						dequeueIfLuaFalse = true,
						name = "Prickly Left or Right",
						uuid = "b332b018-64c1-3e9b-b428-d98f40076dc2",
						version = 5,
					},
				},
			},
			eventType = 18,
			name = "[Tender Valley] Prickly Safe Side",
			timeout = 8,
			uuid = "e90d1dd3-5379-fa74-bf7c-697518afc310",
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
						conditionLua = "return eventArgs.aoeID == 37388 or eventArgs.aoeID == 37389 or eventArgs.aoeID == 37390",
						dequeueIfLuaFalse = true,
						name = "Barrel or cactus tell",
						uuid = "0f92d8d8-0f6c-7c3b-815f-be94f53cd665",
						version = 5,
					},
				},
			},
			eventType = 18,
			name = "[Tender Valley] Barrel Breaker KB Safe + Player Arrow",
			timeout = 10,
			uuid = "27ecbd79-ddbf-6a87-a234-27a306fcb773",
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
						conditionLua = "local state=data.tenderValleyLabyrinth\nif not state or type(state.armedUntil)~=\"number\" or Now()>state.armedUntil then return false end\nlocal a1=tonumber(eventArgs.a1) or 0\nlocal a2=tonumber(eventArgs.a2) or 0\nlocal a3=tonumber(eventArgs.a3) or 0\nif state.solved then\n return a1==2 and a2==4 and a3==4\nend\nif a1~=1 then return false end\nlocal key=a3*65536+a2\nreturn key==16777344 or key==67109376 or key==268437504 or key==131073",
						dequeueIfLuaFalse = true,
						name = "Packed Labyrinth pattern or cleanup while armed",
						uuid = "77b92825-bd38-bc10-b5ec-7b18125ad29a",
						version = 5,
					},
				},
			},
			eventType = 14,
			name = "[Tender Valley] Greatest Labyrinth Safe Cubes",
			timeout = 18,
			uuid = "d66b87c0-286e-67b3-8200-704fd6472b1a",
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
						version = 2.2,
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
						name = "Drain Aether sequence",
						spellIDList = 
						{
							44088,
							44089,
							44091,
							44093,
						},
						uuid = "61b10af3-2f87-179d-a183-d9f080f345ce",
						version = 5,
					},
				},
			},
			eventType = 3,
			name = "[Pilgrim 99] Drain Aether Color Guidance",
			uuid = "a449fd02-6725-1eef-8ea6-223e3725afd8",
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
						version = 2.2,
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
						name = "Ball of Fire or Chains",
						spellIDList = 
						{
							44061,
							44068,
							44063,
							44069,
						},
						uuid = "d1a82154-f9d4-4d32-a6db-261937a3737e",
						version = 5,
					},
				},
			},
			eventType = 3,
			name = "[Pilgrim 99] Puddle Bait / Stand Still TTS",
			uuid = "6d0f09f7-770b-294a-93dd-22ebeeb48f9d",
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
						version = 2.2,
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
						version = 5,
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
						version = 5,
					},
				},
			},
			eventType = 18,
			name = "[Pilgrim 99] Bounds of Sin Exit Spot",
			uuid = "896ecf4e-9dda-dae7-9005-9f2057a9f888",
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
						version = 2.2,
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
						version = 5,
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
						version = 5,
					},
				},
			},
			eventType = 4,
			name = "[Pilgrim 99] Spinelash Marker Capture",
			uuid = "e13bed3c-692a-2356-ae23-3820939d09ee",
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
						version = 2.2,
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
						name = "Spinelash",
						spellIDList = 
						{
							44085,
							44086,
						},
						uuid = "9eb8596e-00e5-179a-ab53-15c1d92b13b5",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local s=data.pilgrim99\nreturn s and s.spinelashTarget and Now()-(s.spinelashAt or 0)<8000",
						name = "Spinelash target known",
						uuid = "b0622157-2810-b3f4-a961-db6dc7431e8e",
						version = 5,
					},
				},
			},
			eventType = 3,
			name = "[Pilgrim 99] Spinelash Safe Gold Line & Cleave",
			uuid = "579d2330-1fb7-a4a8-a37e-fc7a737a8fda",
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
						version = 2.2,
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
						name = "Abyssal Blaze orientation",
						spellIDList = 
						{
							44074,
							44075,
						},
						uuid = "9b387185-6ccb-bf47-aae3-9c77a930f6a5",
						version = 5,
					},
				},
			},
			eventType = 3,
			name = "[Pilgrim 99] Abyssal Blaze Direction Capture",
			uuid = "51e332dd-f037-e595-9ab8-5aad9857c765",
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
						version = 2.2,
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
						name = "Abyssal Blaze instant orientation",
						spellIDList = 
						{
							44076,
							44077,
						},
						uuid = "edbbb531-a680-4736-a969-dfb7f80fdf6f",
						version = 5,
					},
				},
			},
			eventType = 2,
			name = "[Pilgrim 99] Abyssal Blaze Direction Switch",
			uuid = "8574c7f9-8061-62e7-a7c4-72b738fe2bd6",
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
						version = 2.2,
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
						version = 5,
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
						version = 5,
					},
				},
			},
			eventType = 5,
			name = "[Pilgrim 99] Abyssal Blaze Safe Corner",
			uuid = "0573eefc-77aa-aaf8-abc1-39f189911cfd",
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
						actionLua = "local state=data.pilgrim99\nif state then for _,uuid in ipairs(state.drainDraws or {}) do if uuid then Argus.deleteTimedShape(uuid) end end if state.baitDraw then Argus.deleteTimedShape(state.baitDraw) end for _,uuid in ipairs((state.bounds and state.bounds.draws) or {}) do if uuid then Argus.deleteTimedShape(uuid) end end for _,uuid in ipairs(state.spinelashDraws or {}) do if uuid then Argus.deleteTimedShape(uuid) end end for _,uuid in ipairs((state.blaze and state.blaze.draws) or {}) do if uuid then Argus.deleteTimedShape(uuid) end end end data.pilgrim99=nil self.used=true",
						name = "Remove all Pilgrim guidance",
						uuid = "e9f7186e-4dda-e2b6-a675-be417b72217f",
						version = 2.2,
					},
				},
			},
			conditions = 
			{
			},
			eventType = 11,
			name = "[Pilgrim 99] Map Cleanup",
			uuid = "18c97503-c45b-1417-9d4b-c03a56e559be",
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
						actionLua = "local state=(eventArgs.oldData or {}).pilgrim99\nif state then for _,uuid in ipairs(state.drainDraws or {}) do if uuid then Argus.deleteTimedShape(uuid) end end if state.baitDraw then Argus.deleteTimedShape(state.baitDraw) end for _,uuid in ipairs((state.bounds and state.bounds.draws) or {}) do if uuid then Argus.deleteTimedShape(uuid) end end for _,uuid in ipairs(state.spinelashDraws or {}) do if uuid then Argus.deleteTimedShape(uuid) end end for _,uuid in ipairs((state.blaze and state.blaze.draws) or {}) do if uuid then Argus.deleteTimedShape(uuid) end end end self.used=true",
						name = "Remove all Pilgrim guidance from old state",
						uuid = "8ed95a2f-447c-78c9-81d4-07ae3246e03f",
						version = 2.2,
					},
				},
			},
			conditions = 
			{
			},
			eventType = 9,
			name = "[Pilgrim 99] Wipe Cleanup",
			uuid = "cd7d49be-c2ab-3a69-a2d6-8eee4e6f3259",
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
						conditionLua = "return eventArgs.spellID == 36745",
						dequeueIfLuaFalse = true,
						name = "Greatest Labyrinth cast",
						uuid = "35640b00-ab05-1c9e-af37-b7fd49716336",
						version = 5,
					},
				},
			},
			eventType = 3,
			name = "[Tender Valley] Greatest Labyrinth Arm + Reset",
			uuid = "bdc7bf1f-8519-afc8-ae5a-b4b8a5e24ebd",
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
						conditionLua = "local state=data.tenderValleyBarrelBreaker\nreturn not not (state and state.source and state.guides and #state.guides>0 and state.arrowExpiresAt and Now()<=state.arrowExpiresAt)",
						dequeueIfLuaFalse = true,
						name = "Active Barrel Breaker arrows",
						uuid = "3a36f625-033b-8974-8e7a-8c9ea123ce21",
						version = 5,
					},
				},
			},
			name = "[Tender Valley] Barrel Breaker Walk + 20y KB Arrows",
			throttleTime = 50,
			timeout = 1,
			uuid = "514baa45-d2d9-a03d-b745-8db20c6daf86",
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
						conditionLua = "return tonumber(eventArgs.a2)==1 and tonumber(eventArgs.a3)==2 and tonumber(eventArgs.a4)==0 and (tonumber(eventArgs.entityContentID)==2014192 or tonumber(eventArgs.entityContentID)==2014193)",
						dequeueIfLuaFalse = true,
						name = "Active Barrel cactus object",
						uuid = "21bd511a-0f2d-c47d-8fee-c207421ca70e",
						version = 5,
					},
				},
			},
			eventType = 19,
			name = "[Tender Valley] Barrel Breaker Early Cactus Capture",
			uuid = "09b1f089-e74d-6e90-a54f-ad52527e4d58",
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
						version = 2.2,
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
						name = "Cast IDs",
						spellIDList = 
						{
							23656,
							23658,
						},
						uuid = "8cd4da23-0ab1-49d4-be14-101cfe2fd70f",
						version = 5,
					},
				},
			},
			eventType = 3,
			name = "[NieR] Hansel & Gretel - Upgraded Lance",
			uuid = "eb5a256d-42af-bc20-acae-c3336d8c6a41",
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
						actionLua = "self.used=true\nlocal s=data.nierTwins\nif not s then return end\nlocal p=TensorCore.mGetPlayer()\nlocal now=Now()\nif not p or p.localmapid~=966 or now>=s.untilAt then data.nierTwins=nil return end\nif not p.alive or not p.incombat then s.candidate=nil s.signs=nil return end\nlocal h,g=TensorCore.mGetEntity(s.h),TensorCore.mGetEntity(s.g)\nif not h or not g or h.id~=s.h or g.id~=s.g or h.contentid~=9988 or g.contentid~=9989 then\n    s.candidate=nil s.signs=nil return\nend\nlocal pick,shield\nif not TensorCore.hasBuff(h,2539) and not TensorCore.hasBuff(g,2539) then\n    if h.alive and g.alive then\n        local hs,gs=TensorCore.hasBuff(h,2537),TensorCore.hasBuff(g,2537)\n        if hs~=gs then\n            pick=hs and h or g\n            local other=hs and g or h\n            if other.targetable and TensorCore.hasBuff(other,2538) then shield=other end\n        elseif not hs and now<s.hint and h.targetable and g.targetable then pick=s.lance==s.h and h or g end\n    elseif h.alive~=g.alive then pick=h.alive and h or g end\nend\nif pick and (not pick.attackable or not pick.targetable or TensorCore.hasAnyBuff(pick,2538,680)) then pick=nil end\n\n-- Only share signs for a confirmed Spear + Shield pair, never a cast prediction.\nlocal attack=pick and shield and pick.id\nlocal r=s.signs\nif r and (r.by~=p.id or now-r.last>1800) then s.signs=nil r=nil end\nif attack and not r then\n    r={by=p.id,attack=attack,start=now,\n       {id=attack,first=1,last=4,prefix=\"attack\"},\n       {id=shield.id,first=9,last=10,prefix=\"stop\"}}\n    s.signs=r\nend\nif r then\n    r.last=now\n    if r.attack~=attack then r.closing=true end\n    local sent=false\n    for i=1,2 do\n        local slot=r[i]\n        local e=slot.id==s.h and h or g\n        if slot.sign then\n            -- A request is not proof of placement. Never reclaim a moved or late sign.\n            if not slot.confirmed and now-slot.at>1500 then slot.sign=nil\n            elseif e.marker==slot.sign then slot.confirmed=true\n            elseif slot.confirmed or e.marker~=0 then slot.sign=nil end\n            if r.closing and slot.sign and slot.confirmed and not sent then\n                -- Explicit off, addressed to the matching sign. Never toggle the boss.\n                TensorCore.sendParsedChatMessage(\"/mk off <\"..slot.prefix..(slot.sign-slot.first+1)..\">\")\n                slot.sign=nil\n                sent=true\n            end\n        elseif not r.closing and not sent and not slot.tried and now-r.start>=150 then\n            slot.tried=true\n            if e.marker==0 and type(p.marker)==\"number\" then\n                -- Scan only at assignment. Include players, helpers, and other enemies.\n                local actors=TensorCore.entityList(\"\")\n                if actors and actors[s.h] and actors[s.g] then\n                    local busy={[p.marker]=true}\n                    local known=true\n                    for _,a in pairs(actors) do\n                        if type(a.marker)==\"number\" then busy[a.marker]=true\n                        elseif a.targetable then known=false break end\n                    end\n                    if known and actors[e.id].marker==0 then\n                        for sign=slot.first,slot.last do\n                            if not busy[sign] then\n                                local action=ActionList:Get(12,sign)\n                                if action and action.type==12 and action.id==sign then\n                                    if action:Cast(e.id)==true then slot.sign=sign slot.at=now end\n                                    sent=true\n                                    break\n                                end\n                            end\n                        end\n                    end\n                end\n            end\n        end\n    end\n    if r.closing and not r[1].sign and not r[2].sign then s.signs=nil end\nend\n\n-- Keep the existing personal targeting behaviour independent of shared signs.\nlocal current=TensorCore.mGetTarget()\nif not pick or (current and (current.id==pick.id or (current.id~=s.h and current.id~=s.g)))\n   or (TensorCore.isTank(p) and (h.targetid==p.id or g.targetid==p.id)) then\n    s.candidate=nil\n    return\nend\nif s.candidate~=pick.id then s.candidate=pick.id s.since=now return end\nif now-s.since>=150 and now>=(s.retry or 0) then\n    Player:SetTarget(pick.id)\n    s.retry=now+850\nend",
						conditions = 
						{
							
							{
								"908319f0-d2c4-6260-8efe-74e7f588732a",
								true,
							},
						},
						name = "Select unguarded twin",
						uuid = "58949215-526c-01d7-82cb-38d6f4459150",
						version = 2.2,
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
						version = 5,
					},
				},
			},
			name = "[NieR] Hansel & Gretel - Auto Target",
			throttleTime = 150,
			uuid = "d26df800-bef8-95fa-b993-555ea6c6e5f7",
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
						version = 2.2,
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
						version = 5,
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
						version = 5,
					},
				},
			},
			eventType = 15,
			name = "[NieR] Red Girl - Child's Play",
			uuid = "e1d29164-cc78-38e8-a925-366cdc7e8c1a",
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
						version = 2.2,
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
						version = 5,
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
						version = 5,
					},
				},
			},
			eventType = 4,
			name = "[NieR] Red Girl - CW / CCW",
			uuid = "d63b839b-094f-69e9-a9b8-8f0ddf56436c",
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
						version = 2.2,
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
						name = "Cast IDs",
						spellIDList = 
						{
							24611,
							24662,
						},
						uuid = "70b74ba6-d529-a472-a78f-d96250f52e86",
						version = 5,
					},
				},
			},
			eventType = 2,
			name = "[NieR] Red Girl - Diffuse Energy",
			uuid = "9909b16b-37ed-93b2-8cc9-b70e7b558852",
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
						actionLua = "self.used=true\nlocal s=data.nierDiff\nif not s then return end\nlocal now,p=Now(),TensorCore.mGetPlayer()\nif not p or p.localmapid~=966 or now-s.start>20500 or (s.first and now-s.first>14500) then\n    s.clear() data.nierDiff=nil data.nierDrags=nil return\nend\nlocal count,drags,done,partial=0,0,0,false\nlocal changed=false\nfor id,c in pairs(s.clones) do\n    if c.drag then drags=drags+1 end\n    local e=TensorCore.mGetEntity(id)\n    local pos=e and e.pos\n    local was=c.active\n    c.active=false\n    local x,z,project\n    if c.finished then done=done+1\n    elseif not pos or e.contentid~=9920 or now>=c.expiry then partial=true\n    else\n        x,z=pos.x,pos.z\n        if c.drag and c.hits==2 then\n            local u,v=x-c.x0,z-c.z0\n            if u*u+v*v<16.35^2 then\n                -- The four tethered clones skip one shot and slide one grid cell.\n                -- Only commit when the actual axis is visible, never from tether color.\n                x,z=nil,nil\n                if math.abs(u)>=1.5 and math.abs(v)<0.35 then\n                    x,z=c.x0+(u>0 and 16.9 or -16.9),c.z0\n                elseif math.abs(v)>=1.5 and math.abs(u)<0.35 then\n                    x,z=c.x0,c.z0+(v>0 and 16.9 or -16.9)\n                end\n                if x and math.abs(x-845)<17.2 and math.abs(z+851)<17.2 then\n                    project=true\n                else\n                    x,z=nil,nil\n                    if now-c.last>2750 then partial=true end\n                end\n            end\n        end\n    end\n    if c.project and not project and c.uuid then Argus.deleteTimedShape(c.uuid) c.uuid=nil end\n    c.project=project\n    if x then\n        c.active=true\n        count=count+1\n        c.x,c.z=x,z\n        -- There is no following volley after the sixth, or at the original\n        -- position after a tethered clone's second shot.\n        c.forecast=c.hits<(c.drag and 4 or 5) and not (c.drag and c.hits==1)\n        if c.shown~=c.h or not c.uuid then\n            changed=true\n            local life=c.expiry-now\n            local h=TensorCore.convertHeading(c.h)\n            local w=2*math.pi/3\n            if project then\n                c.uuid=s.aoe:addTimedCone(life,x,-786.46,z,12,w,h,0,false,true)\n            elseif not c.uuid or not s.aoe:updateTimedConeOnEnt(c.uuid,life,id,12,w,nil,0,false,true,h,true) then\n                c.uuid=s.aoe:addTimedConeOnEnt(life,id,12,w,nil,0,false,true,h,true)\n            end\n            c.shown=c.h\n            c.dx,c.dz=math.sin(h),math.cos(h)\n            c.fx,c.fz=math.sin(h+c.turn),math.cos(h+c.turn)\n        end\n    end\n    if was~=c.active then changed=true end\n    if not c.active and c.uuid then Argus.deleteTimedShape(c.uuid) c.uuid=nil end\nend\nif done==s.n then s.clear() data.nierDiff=nil data.nierDrags=nil return end\nif not p.alive or not p.incombat or partial or count==0 or done>0 or\n   not (s.n==9 or (s.n==6 and drags==4)) then s.hide() return end\nif not s.cost then\n    function s.cost(x,z)\n        if math.abs(x-845)>23.3 or math.abs(z+851)>23.3 then return 100 end\n        local penalty=0\n        for _,c in pairs(s.clones) do\n            if c.active then\n                local u,v=x-c.x,z-c.z\n                if u*u+v*v<13.35^2 then\n                    if 0.8660254*(u*c.dx+v*c.dz)-0.5*math.abs(u*c.dz-v*c.dx)>-1.15 then return 100 end\n                    if c.forecast and 0.8660254*(u*c.fx+v*c.fz)-0.5*math.abs(u*c.fz-v*c.fx)>-1.15 then penalty=4 end\n                end\n            end\n        end\n        return penalty\n    end\nend\nlocal a=p.pos\n-- Recheck nearby tips on every turn, even when still safe for this shot.\n-- A four-yalm penalty can move a safe player up to 3.75y in advance.\nlocal here=s.cost(a.x,a.z)\nlocal keep\nif s.tip then\n    local cost=s.cost(s.tip.x,s.tip.z)\n    if cost<100 then\n        local d=(a.x-s.tip.x)^2+(a.z-s.tip.z)^2\n        if cost==0 and d<=2.25^2 then return end\n        if not changed and s.solveX and s.here==here and\n            (a.x-s.solveX)^2+(a.z-s.solveZ)^2<0.6^2 and d<12^2 then return end\n        if d<12^2 and (here>=100 or d<=4^2) then keep=math.sqrt(d)+cost end\n    end\nend\ns.solveX,s.solveZ,s.here=a.x,a.z,here\nlocal bx,bz,best=a.x,a.z,here\nfor i=1,16 do\n    local r=i*0.75\n    if r>=best then break end\n    for j=0,31 do\n        local theta=j*math.pi/16\n        local x,z=a.x+r*math.sin(theta),a.z+r*math.cos(theta)\n        local score=r+s.cost(x,z)\n        if score<best then bx,bz,best=x,z,score end\n    end\nend\nif keep and keep<=best+(keep>=4 and best<4 and 0 or 1.5) then return end\nif best>=100 then s.hide() return end\nlocal tip={x=bx,y=-786.46,z=bz}\nlocal u,v=bx-a.x,bz-a.z\nif u*u+v*v<0.25 then u,v=bx-845,bz+851 end\nif u*u+v*v<0.25 then u,v=0,1 end\nlocal k=7/math.sqrt(u*u+v*v)\nlocal base={x=bx-k*u,y=tip.y,z=bz-k*v}\nif math.abs(base.x-845)>23.5 or math.abs(base.z+851)>23.5 then\n    local f=7/math.sqrt((bx-845)^2+(bz+851)^2)\n    base.x,base.z=bx-(bx-845)*f,bz-(bz+851)*f\nend\nlocal h=TensorCore.getHeadingToTarget(base,tip)\nlocal flag=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nlocal life=math.max(100,s.start+20700-now)\nif not s.arrow or not s.lj:updateTimedArrow(s.arrow,life,base.x,base.y,base.z,h,4,1,3,3,0,false,flag) then\n    s.arrow=s.lj:addTimedArrow(life,base.x,base.y,base.z,h,4,1,3,3,0,false,flag)\nend\nif s.arrow then s.tip=tip end",
						conditions = 
						{
							
							{
								"34fa6940-84c2-02ec-8005-6c74140257a9",
								true,
							},
						},
						name = "Draw rotating cones and safe tip",
						uuid = "241f51b8-1ab1-75af-9183-cf7fc5265979",
						version = 2.2,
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
						version = 5,
					},
				},
			},
			name = "[NieR] Red Girl - Cleaves + LJ",
			throttleTime = 80,
			uuid = "8bed752c-dfe5-7188-9db5-29ae97a7c851",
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
						actionLua = "self.used=true\nlocal old=eventArgs.oldData\nif old and old.nierDiff then old.nierDiff.clear() end\nif data.nierDiff then data.nierDiff.clear() end\ndata.nierDiff=nil\ndata.nierDrags=nil\ndata.nierTwins=nil",
						name = "Clear Tower draws",
						uuid = "0d529929-2753-109b-956b-f90c880962f5",
						version = 2.2,
					},
				},
			},
			conditions = 
			{
			},
			eventType = 9,
			name = "[NieR] Wipe cleanup",
			uuid = "e4f79313-be35-773f-a267-d3628bcd5447",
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
						actionLua = "self.used=true\nif data.nierDiff then data.nierDiff.clear() end\ndata.nierDiff=nil\ndata.nierDrags=nil\ndata.nierTwins=nil",
						name = "Clear Tower state",
						uuid = "6ce75f59-159b-a5fb-a29c-e151cf6a9da4",
						version = 2.2,
					},
				},
			},
			conditions = 
			{
			},
			eventType = 11,
			name = "[NieR] Zone cleanup",
			uuid = "24c49d4b-da78-c124-bc5e-68c5f93b1499",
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
						actionLua = "self.used=true\nlocal s=data.nierFloor\nlocal t=Now()\nif s then\n    if s.syncPlane then s.syncPlane() end\n    for u,dt in pairs(s.owned) do if dt<t then s.owned[u]=nil end end\n    return\nend\ns={owned={},walls={},marks={},moving={},preview={}}\ndata.nierFloor=s\n-- Keep auto-generated telegraphs level when the previews hand over to them.\n-- Install temporary overrides only on the last platform and never replace a user entry.\nlocal function renderTable()\n    return MoogleTelegraphs and MoogleTelegraphs.Settings and MoogleTelegraphs.Settings.aoeIDUserSetRender\nend\nfunction s.restorePlane()\n    local owned=s.planeEntries\n    if not owned then return end\n    local render=renderTable()\n    if render then\n        for id,entry in pairs(owned) do\n            if render[id]==entry and entry.source==\"KaptinTower966\" and entry.disableTerrainWarp\n               and not (entry.overlay or entry.oldDraw or entry.flat or entry.disableVFX) and entry.delay==0 then\n                render[id]=nil\n            end\n        end\n    end\n    s.planeEntries=nil\nend\nfunction s.syncPlane()\n    local player=TensorCore.mGetPlayer()\n    local p=player and player.pos\n    if not p or math.abs(p.y-600)>15 or math.abs(p.x+700)>50 or math.abs(p.z+700)>50 then\n        s.restorePlane()\n        return\n    end\n    if s.planeEntries then return end\n    local render=renderTable()\n    if not render then return end\n    s.planeEntries={}\n    local spells={[23509]=\"Magical Interference\",[23513]=\"Lighter Note\",[23514]=\"Lighter Note\",\n        [23519]=\"Scattered Magic\",[23522]=\"Uneven Footing\",[23525]=\"Crash\",[23537]=\"Shockwave\",[23540]=\"Towerfall\"}\n    for id,name in pairs(spells) do\n        if render[id]==nil then\n            local entry={name=name,source=\"KaptinTower966\",disableTerrainWarp=true,\n                         overlay=false,flat=false,oldDraw=false,disableVFX=false,delay=0}\n            render[id]=entry\n            s.planeEntries[id]=entry\n        end\n    end\nend\ns.syncPlane()\nlocal function plane(y)\n    -- With no warp flag the building and elevated emitters cannot lift the warning.\n    if y==600 or y==600.04 then return 600.04,0 end\n    return y,nil\nend\nlocal danger=TensorCore.getMoogleDrawer()\nlocal shade=TensorCore.getCachedDrawer(0x190080FF,0x220080FF,0x350080FF,0xAB309AFF,1)\nlocal green=TensorCore.getCachedDrawer(0x8000FF00,0x8000FF00,0x8000FF00,0xFF00FF00,2)\ns.orbs=shade\nlocal red=TensorCore.getCachedDrawer(0xFF0000FF,0xFF0000FF,0xFF0000FF,0xFFFFFFFF,2)\nfunction s.keep(u,ms)\n    if u then s.owned[u]=Now()+ms+500 end\n    return u\nend\nfunction s.erase(u)\n    if u and s.owned[u] then Argus.deleteTimedShape(u) s.owned[u]=nil end\nend\nfunction s.rect(ms,x,y,z,l,w,h,d)\n    local py,flags=plane(y)\n    return s.keep(danger:addTimedRect(ms,x,py,z,l,w,TensorCore.convertHeading(h),d,false,true,flags),ms+d)\nend\nfunction s.circle(ms,x,y,z,r,d)\n    local py,flags=plane(y)\n    return s.keep(danger:addTimedCircle(ms,x,py,z,r,d,false,true,flags),ms+d)\nend\nfunction s.goal(ms,x,y,z,r)\n    local py,flags=plane(y)\n    return s.keep(green:addTimedCircle(ms,x,py,z,r,0,false,true,flags),ms)\nend\nfunction s.line(ms,x,y,z,a,b,c)\n    return s.keep(green:addTimedLine(ms,x,y,z,a,b,c,2,2,0),ms)\nend\nfunction s.pin(ms,x,y,z,delay)\n    local p=TensorCore.mGetPlayer().pos\n    local h=TensorCore.getHeadingToTarget(p,{x=x,y=y,z=z})\n    return s.keep(red:addTimedArrow(ms,x-7*math.sin(h),y,z-7*math.cos(h),h,4,1,3,3,delay or 0,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY),ms+(delay or 0))\nend\nfunction s.strip(ms,x,y,z,l,w,h)\n    local py,flags=plane(y)\n    return s.keep(shade:addTimedRect(ms,x,py,z,l,w,h,0,false,true,flags),ms)\nend\nfunction s.disk(ms,x,y,z,r) return s.circle(ms,x,y,z,r,0) end\nfunction s.moveStrip(u,ms,x,y,z,l,w,h)\n    local py,flags=plane(y)\n    if u and shade:updateTimedRect(u,ms,x,py,z,l,w,h,0,false,true,flags) then return s.keep(u,ms) end\n    return s.strip(ms,x,y,z,l,w,h)\nend\nfunction s.moveDisk(u,ms,x,y,z,r)\n    local py,flags=plane(y)\n    if u and danger:updateTimedCircle(u,ms,x,py,z,r,0,false,true,flags) then return s.keep(u,ms) end\n    return s.disk(ms,x,y,z,r)\nend\nfunction s.follow(ms,id,r)\n    return s.keep(danger:addTimedCircleOnEnt(ms,id,r,0,false,true),ms)\nend\nfunction s.beam(id)\n    return s.keep(danger:addTimedRectOnEnt(6600,id,70,4,nil,0,true,false,true),6600)\nend\nlocal b=MoogleTelegraphs and MoogleTelegraphs.Settings and MoogleTelegraphs.Settings.aoeIDUserBlacklist\nif b then\n    for _,id in ipairs({23552,23553,23555,23556}) do\n        if b[id]==nil then b[id]={label=\"Deploy Armaments visual\",source=\"KaptinTower966\"} end\n    end\nend",
						conditions = 
						{
							
							{
								"4a52228c-e57e-54f4-a5c6-4973511f9905",
								true,
							},
						},
						name = "Manage timed shapes",
						uuid = "932b779b-ef97-e803-bb11-cb6a616fa321",
						version = 2.2,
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
						version = 5,
					},
				},
			},
			name = "[NieR] Tower - Floor Draws",
			throttleTime = 750,
			uuid = "152e0bdf-aa5e-b7d3-99ce-6dc87e4f98f2",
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
						version = 2.2,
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
						version = 5,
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
						version = 5,
					},
				},
			},
			eventType = 15,
			name = "[NieR] Red Girl - My Chain",
			uuid = "78f80fff-9ab4-84b4-873b-878996b746e3",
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
						actionLua = "self.used=true\nlocal s=data.nierFloor\nif not s then return end\nlocal now=Now()\nlocal a=eventArgs\nlocal e=TensorCore.mGetEntity(a.entityID)\nif not e then return end\nif a.spellID==24614 then\n    local m=s.march\n    if not m or now>m.lock or m.seen[e.id] then return end\n    m.seen[e.id]=true\n    m.pylons[#m.pylons+1]={x=e.pos.x,z=e.pos.z}\nelse\n    if Argus.getEntityModel(e.id)~=12989 then return end\n    local east=a.spellID==24613\n    local m={id=e.id,t=now,lock=now+math.floor(a.channelTimeMax*1000),seen={},pylons={},marked=s.marks,dx=east and 1 or 0,dz=east and 0 or -1}\n    s.march=m\n    -- Use only an intact, freshly spawned set. Otherwise wait for the eight casts.\n    local b=s.newPylons\n    if b and not b.invalid and now-b.t<=6500 and #b.points==8 then\n        m.seen,m.pylons=b.seen,b.points\n    end\nend",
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
						version = 2.2,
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
						name = "Cast IDs",
						spellIDList = 
						{
							24612,
							24613,
							24614,
						},
						uuid = "081d6620-0378-0c82-97ba-0e6aa248e639",
						version = 5,
					},
				},
			},
			eventType = 3,
			name = "[NieR] Red Girl - Chain Direction",
			uuid = "ab600822-0f94-ad7a-ad41-025b61d9c205",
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
						version = 2.2,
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
						version = 5,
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
						version = 5,
					},
				},
			},
			eventType = 4,
			name = "[NieR] Red Girl - Shock and Busters",
			uuid = "23ce5d50-1839-d7bf-af53-96251dffa9bc",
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
						version = 2.2,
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
						version = 5,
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
						version = 5,
					},
				},
			},
			name = "[NieR] Red Girl - March Setup LJ",
			throttleTime = 100,
			uuid = "ae98e078-3375-3b0d-90a1-cd7bc2a1887b",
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
						actionLua = "self.used=true\nlocal s=data.nierFloor\nif not s then return end\nlocal a=eventArgs\nlocal i=a.a1\nif i==28 then\n    s.walls={}\n    return\nend\ns.walls[i]=(a.a2==1 and a.a3==2 and 9982) or (a.a2==64 and a.a3==128 and 9981) or nil\nlocal m=s.meteor\nif m and #m==2 and a.a2==4 and (a.a3==8 or a.a3==256) then\n    local now=Now()\n    if now-m.t>=4000 then m.breakAt=now end\nend",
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
						version = 2.2,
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
						version = 5,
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
						version = 5,
					},
				},
			},
			eventType = 14,
			name = "[NieR] Red Girl - Active Barriers",
			uuid = "9f367af8-dedc-ba86-8a04-278a02b196f8",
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
						version = 2.2,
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
						version = 5,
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
						version = 5,
					},
				},
			},
			eventType = 22,
			name = "[NieR] Red Girl - Point Lanes",
			uuid = "c342556c-d759-82a5-a629-2c48c18fdc71",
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
						version = 2.2,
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
						name = "Cast IDs",
						spellIDList = 
						{
							24607,
							24608,
							24609,
							24610,
						},
						uuid = "0422d06f-e3e6-6db3-b53a-54ff7bb972c5",
						version = 5,
					},
				},
			},
			eventType = 2,
			name = "[NieR] Red Girl - Clear Point",
			uuid = "9e468e98-bb9a-2e9e-8b8d-4c6b5a992222",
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
						version = 2.2,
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
						version = 5,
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
						version = 5,
					},
				},
			},
			eventType = 18,
			name = "[NieR] Red Girl - Meteor Colors",
			uuid = "686eb0d9-a95c-c67a-9dca-236eedee320d",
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
						actionLua = "self.used=true\nlocal s=data.nierFloor\nlocal m=s and s.meteor\nif not m then return end\nlocal left=m.t+12950-Now()\nif left>4800 and not (#m==2 and m.breakAt and left<=7350 and Now()-m.breakAt>=500) then return end\ns.meteor=nil\nif left<200 then return end\nif #m==1 and (math.abs(m[1].x)>1 or math.abs(m[1].z)>1) then return end\nlocal panels={}\nfor i,col in pairs(s.walls) do\n    local x,z,v\n    if i<=44 then\n        local k=i-29\n        local d=(k%8<4 and -13 or 13)+(k%4-1.5)*6\n        v=k<8\n        x,z=v and 0 or d,v and d or 0\n    else\n        local k=i-45\n        local d=(k%3-1)*6-1\n        if k<3 then x,z=d,-9 elseif k<6 then x,z=9,d elseif k<9 then x,z=-d,9 else x,z=-9,-d end\n        v=k%6>=3\n    end\n    panels[#panels+1]={x=x,z=z,v=v,color=col}\nend\nlocal function sheltered(x,z)\n    for _,a in ipairs(m) do\n        local ok=false\n        for _,w in ipairs(panels) do\n            local normal=w.v and x-w.x or z-w.z\n            local along=w.v and z-w.z or x-w.x\n            if math.abs(normal)<2 and math.abs(along)<4 then return false end\n            if w.color==a.color then\n                local an=w.v and a.x-w.x or a.z-w.z\n                local at=w.v and a.z-w.z or a.x-w.x\n                if an*normal<0 and math.abs((along*an-at*normal)/(an-normal))<2.35 then ok=true end\n            end\n        end\n        if not ok then return false end\n    end\n    return true\nend\nlocal a=TensorCore.mGetPlayer().pos\nlocal best,bx,bz\nlocal step=#m==1 and 1 or 0.5\nfor x=-18,18,step do\n    for z=-18,18,step do\n        if (#m==1 or (math.max(math.abs(x),math.abs(z))>=4 and math.min(math.abs(x),math.abs(z))>=2.5)) and sheltered(x,z) then\n            local d=(a.x-845-x)^2+(a.z+851-z)^2\n            if not best or d<best then best,bx,bz=d,x,z end\n        end\n    end\nend\nif best then s.pin(left,845+bx,-786.46,-851+bz) end",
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
						version = 2.2,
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
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local s=data.nierFloor\nlocal m=s and s.meteor\nif not m then return false end\nlocal now=Now()\nreturn now-m.t>=8150 or (#m==2 and m.breakAt~=nil and now-m.t>=5600 and now-m.breakAt>=500)",
						dequeueIfLuaFalse = true,
						name = "Shelter window",
						uuid = "5b2d26fd-7dbf-84e6-b23f-fd81f5847597",
						version = 5,
					},
				},
			},
			name = "[NieR] Red Girl - Meteor Shelter LJ",
			throttleTime = 120,
			uuid = "0a8ac742-bef1-a1ad-8316-1d211a30f950",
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
						version = 2.2,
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
						version = 5,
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
						version = 5,
					},
				},
			},
			eventType = 5,
			name = "[NieR] Lighter Note - Drop Axis",
			uuid = "d0f70497-9308-222f-816d-7c5537d6cad2",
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
						version = 2.2,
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
						version = 5,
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
						version = 5,
					},
				},
			},
			name = "[NieR] Lighter Note - Moving Lanes",
			throttleTime = 80,
			uuid = "9a3c71bc-ae90-73e3-af6c-83b157c5b4a9",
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
						version = 2.2,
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
						name = "Cast IDs",
						spellIDList = 
						{
							23513,
							23514,
						},
						uuid = "c32fd9f3-7e30-95ea-9340-281cba3f8596",
						version = 5,
					},
				},
			},
			eventType = 2,
			name = "[NieR] Lighter Note - Next Blasts",
			uuid = "a8f36938-3c85-d25c-9071-c4b1a944eea7",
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
						actionLua = "self.used=true\nlocal s=data.nierFloor\nif not s then return end\nlocal e=TensorCore.mGetEntity(eventArgs.entityID)\nlocal p=e and e.pos\nif not p then return end\nlocal id=eventArgs.entityContentID\nif id==2011497 then\n    -- Five successive lanes can be queued. Only show imminent beams.\n    s.rect(3200,p.x,600,p.z,50,10,0,5000)\nelseif id==2011501 and eventArgs.a2==1 then\n    s.impactSpawn={x=p.x,z=p.z,t=Now()}\n    s.circle(4050,p.x,600,p.z,7,0)\nelse\n    local cast,uuid\n    if id==2011500 then\n        local h=p.h-math.pi/2\n        cast=23522\n        uuid=s.rect(8300,p.x-40*math.sin(h),600,p.z-40*math.cos(h),80,30,h,0)\n    else\n        cast=23540\n        uuid=s.rect(5300,p.x,600,p.z,70,14,p.h,0)\n    end\n    s.preview=s.preview or {}\n    local list=s.preview[cast] or {}\n    list[#list+1]=uuid\n    s.preview[cast]=list\nend",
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
						version = 2.2,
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
						version = 5,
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
						version = 5,
					},
				},
			},
			eventType = 19,
			name = "[NieR] Final - Beam and Structure Cues",
			uuid = "238c4953-14c9-32ae-abf0-cb41493ffa57",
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
						version = 2.2,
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
						version = 5,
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
						version = 5,
					},
				},
			},
			eventType = 14,
			name = "[NieR] Final - Train Signals",
			uuid = "42255313-bb13-884a-8feb-a45e4d5b43f0",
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
						version = 2.2,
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
						version = 5,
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
						version = 5,
					},
				},
			},
			eventType = 18,
			name = "[NieR] Final - Clear Previews",
			uuid = "9e9bae9d-eeb6-c64d-ba81-969df4f339b2",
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
						actionLua = "self.used=true\nlocal s=data.nierFloor\nif not s then return end\nlocal now=Now()\nlocal a=eventArgs\nlocal f=s.pillar\nlocal first=not f or now<f.t or now-f.t>8000\nif first then\n    f={x=a.x,z=a.z,t=now}\n    s.pillar=f\n    -- The second pillar can appear just before the first Shockwave telegraph.\n    -- Only accept the fresh opposite spawn. Otherwise wait for the next telegraph.\n    a=s.impactSpawn\n    s.impactSpawn=nil\n    if not a or now<a.t or now-a.t>1500 then return end\nend\nlocal dx,dz=a.x-f.x,a.z-f.z\nlocal d=math.sqrt(dx*dx+dz*dz)\nif d<50.5 or d>51.4 then return end\nif f.guided then\n    if s.second then s.second.t=now+6560 end\n    return\nend\nlocal k=(d-35)/(2*d)\nlocal x,z=f.x+dx*k,f.z+dz*k\nlocal u,v=a.x-dx*k,a.z-dz*k\nlocal left=f.t+6450-now\nif left<100 then return end\ns.pin(left,x,600.04,z)\ns.line(left,x,600.04,z,u,600.04,v)\ns.goal(left,u,600.04,v,0.65)\nf.guided=true\ns.second={x=u,z=v,t=first and f.t+10560 or now+6560}",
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
						version = 2.2,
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
						version = 5,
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
						version = 5,
					},
				},
			},
			eventType = 18,
			name = "[NieR] Final - Pillar Impact LJ",
			uuid = "c13988b5-3d87-f389-b309-7de4186477eb",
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
						version = 2.2,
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
						name = "Cast IDs",
						spellIDList = 
						{
							23538,
						},
						uuid = "eba6db43-f84a-6fe0-bb5b-4f29a290f9a8",
						version = 5,
					},
				},
			},
			eventType = 2,
			name = "[NieR] Final - Second Pillar LJ",
			uuid = "2c6bdeda-7622-58a1-8fff-01f9e35c5cf6",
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
						actionLua = "self.used=true\nlocal s=data.nierFloor\nif not s then return end\nlocal now=Now()\nlocal a=eventArgs\nlocal dx,dz=math.sin(a.heading),math.cos(a.heading)\nif a.aoeID==24240 then\n    if not s.blocks or now-s.blocks.t>1500 then s.blocks={t=now} end\n    local b=s.blocks\n    b[#b+1]={x=a.x+dx*4,z=a.z+dz*4}\n    return\nend\nlocal b=s.blocks\nif not b or now-b.t>29000 or now-b.t<3700 then return end\nlocal l=b.lunge\nlocal function unsafe(q)\n    if a.aoeID~=24776 then return false end\n    -- Check the knockback stop at the box face, with player clearance.\n    local u,v=q.x-dx*4.65-a.x,q.z-dz*4.65-a.z\n    local h,k=math.sin(a.heading),math.cos(a.heading)\n    local f=u*h+v*k\n    return f>=-1.5 and f<=62.5 and math.abs(u*k-v*h)<=11.5\nend\nif a.aoeID==24776 then\n    -- Impact appears after Lunge. Keep the original direction and deadline.\n    if not l or not l.box or now>=l.expires then return end\n    local gap=now+(a.duration or 9.2)*1000+250-l.expires\n    if gap<0 or gap>3000 then return end\n    dx,dz=l.dx,l.dz\n    if not unsafe(l.box) then return end\n    s.erase(l.pin)\n    s.erase(l.line)\n    l.box=nil\nelseif a.aoeID==24241 then\n    l={dx=dx,dz=dz,expires=now+7950}\n    b.lunge=l\nelse\n    return\nend\nlocal p=TensorCore.mGetPlayer().pos\nlocal best,bx,bz,bq\nfor _,q in ipairs(b) do\n    local limit=unsafe(q) and 0 or 53\n    for d=7,limit do\n        local x,z=q.x-dx*d,q.z-dz*d\n        if math.abs(x+800)<28 and math.abs(z+724.406)<28 then\n            local ok=true\n            for _,r in ipairs(b) do\n                if math.abs(x-r.x)<5 and math.abs(z-r.z)<5 then ok=false break end\n            end\n            local score=(x-p.x)^2+(z-p.z)^2\n            if ok and (not best or score<best) then bx,bz,best,bq=x,z,score,q end\n        end\n    end\nend\nif bx then\n    l.box=bq\n    l.pin=s.pin(l.expires-now,bx,-799.96,bz)\n    l.line=s.line(l.expires-now,bx,-799.96,bz,bq.x-dx*4,-799.96,bq.z-dz*4)\nend",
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
						version = 2.2,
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
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local id=eventArgs.aoeID\nreturn id==24240 or id==24241 or id==24776",
						dequeueIfLuaFalse = true,
						name = "AOE IDs",
						uuid = "73333ec6-8d89-fcdd-a847-837b6e7e595f",
						version = 5,
					},
				},
			},
			eventType = 18,
			name = "[NieR] Knave - Lunge LJ",
			uuid = "9313767f-4520-dae6-9e86-ac067c4ea480",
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
						actionLua = "self.used=true\nlocal s=data.nierFloor\nif not s then return end\nlocal a=eventArgs\nlocal p=TensorCore.mGetPlayer().pos\nlocal t=Now()\nlocal dx,dz=math.sin(a.heading),math.cos(a.heading)\nlocal bx,bz,best\nif a.aoeID==23654 then\n    local b=s.lanceBullets\n    if not b or t<b.t or t-b.t>1800 then\n        b={t=t,points={}}\n        s.lanceBullets=b\n    end\n    if b.started then return end\n    b.started=true\n    b.t=t\n    local side=(p.x+800)*dz-(p.z+950.672)*dx>0 and 17 or -17\n    for id,e in pairs(TensorCore.entityList(\"contentid=9993\")) do\n        if e.pos and Argus.getEntityModel(id)==12711 then b.points[id]={x=e.pos.x,z=e.pos.z} end\n    end\n    function b.try(now)\n        if now<t or now-t>2000 then b.try=nil return end\n        local rows={}\n        for _,q in pairs(b.points) do\n            local x,z=q.x+800,q.z+950.672\n            if math.abs(x*dz-z*dx)<1 then rows[#rows+1]=x*dx+z*dz end\n        end\n        if #rows~=11 then return end\n        table.sort(rows)\n        local mid\n        for i=2,#rows do\n            local gap=rows[i]-rows[i-1]\n            if math.abs(gap-12)<0.4 and not mid then mid=(rows[i]+rows[i-1])/2\n            elseif math.abs(gap-4)>0.4 then return end\n        end\n        if not mid then return end\n        b.try=nil\n        s.pin(t+9250-now,-800+mid*dx+side*dz,-802.52,-950.672+mid*dz-side*dx)\n    end\n    b.try(t)\n    return\nend\nif a.aoeID==21939 then\n    local x,z=a.x+dx*26.5,a.z+dz*26.5\n    local vx,vz=-800-x,-950.672-z\n    local len=math.sqrt(vx*vx+vz*vz)\n    if len<7 then return end\n    local side=(p.x+800)*dx+(p.z+950.672)*dz>0 and 13 or -13\n    s.pin(9060,-800+vx*20/len+dx*side,-802.52,-950.672+vz*20/len+dz*side)\n    return\nend\nlocal f=s.sweep\nif not f or t-f.t>1200 then\n    s.sweep={t=t,x=a.x,z=a.z,dx=dx,dz=dz,id=a.entityID}\n    return\nend\nif f.id==a.entityID or f.done then return end\nf.done=true\nfor i=-18,18,3 do\n    for j=-18,18,3 do\n        local x,z=-800+i,-950.672+j\n        if i*i+j*j<=23*23 and math.abs((x-a.x)*dz-(z-a.z)*dx)>15 and math.abs((x-f.x)*f.dz-(z-f.z)*f.dx)>15 then\n            local d=(x-p.x)^2+(z-p.z)^2\n            if not best or d<best then best,bx,bz=d,x,z end\n        end\n    end\nend\nif bx then s.pin(math.floor(a.duration*1000)+350,bx,-802.52,bz) end",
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
						version = 2.2,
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
						version = 5,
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
						version = 5,
					},
				},
			},
			eventType = 18,
			name = "[NieR] Twins - Safe Side LJ",
			uuid = "8129dda3-5ff8-eb37-a532-d9690c3c8be9",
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
						actionLua = "self.used=true\nlocal s=data.nierFloor\nif not s then return end\nlocal a=eventArgs\nlocal now=Now()\n-- Lightfast casts overlap. Hand the cue to the next unit only after the previous hit.\nlocal life=12100\nlocal delay=(s.bladeEnd or 0)-now\nif delay<0 or delay>=life then delay=0 end\ns.pin(life-delay,a.x-3*math.sin(a.heading),-799.96,a.z-3*math.cos(a.heading),delay)\ns.bladeEnd=now+life",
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
						version = 2.2,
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
						version = 5,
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
						version = 5,
					},
				},
			},
			eventType = 18,
			name = "[NieR] Flight Units - Lightfast LJ",
			uuid = "fabd65f0-eaf7-3c04-9b86-7c0a2e32059c",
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
						version = 2.2,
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
						version = 5,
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
						version = 5,
					},
				},
			},
			eventType = 27,
			name = "[NieR] Serial Models - Laser Lines",
			uuid = "bb090e3c-602d-e75e-b57a-1966831936a1",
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
						actionLua = "self.used=true\nlocal s=data.nierFloor\nif not s then return end\nlocal a=eventArgs\nlocal id=a.entityID\nif a.entityContentID==9993 then\n    -- Passing Lance can start while the last bullets are still appearing.\n    if not a.isVisible or Argus.getEntityModel(id)~=12711 then return end\n    local b=s.lanceBullets\n    local now=Now()\n    if not b or now<b.t or now-b.t>2800 then\n        b={t=now,points={}}\n        s.lanceBullets=b\n    end\n    local e=TensorCore.mGetEntity(id)\n    if e and e.pos then b.points[id]={x=e.pos.x,z=e.pos.z} end\n    if b.try then b.try(now) end\n    return\nend\ns.erase(s.moving[id])\ns.moving[id]=nil\nif s.orbPaths then\n    s.erase(s.orbPaths[id])\n    s.orbPaths[id]=nil\nend\nif not a.isVisible then return end\nlocal m=Argus.getEntityModel(id)\nif m==12710 then s.moving[id]=s.follow(20500,id,3)\nelseif m==12695 or m==12690 then\n    local life=m==12695 and 31000 or 16500\n    -- Contact warnings have a small movement allowance. These are not blast radii.\n    local radius=m==12695 and 2.25 or 3\n    s.moving[id]=s.keep(s.orbs:addTimedCircleOnEnt(life,id,radius,0,false,true,0),life)\n    -- Scattered Magic always travels south, even when the actor turns on contact.\n    -- Energy Bomb approaches from different corners and follows its heading.\n    s.orbPaths=s.orbPaths or {}\n    s.orbPaths[id]=s.keep(s.orbs:addTimedRectOnEnt(life,id,6,0.65,nil,0,true,false,true,0,m==12690,0),life)\nend",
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
						version = 2.2,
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
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local id=eventArgs.entityContentID\nreturn id==9992 or id==9664 or id==9951 or id==9993",
						dequeueIfLuaFalse = true,
						name = "Discs or energy",
						uuid = "57bab267-fea9-a6ae-8ff7-284d3929a69b",
						version = 5,
					},
				},
			},
			eventType = 22,
			name = "[NieR] Tower - Moving Hazards",
			uuid = "da06c924-09a6-44ac-bef7-67421c18b605",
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
						actionLua = "self.used=true\nlocal root=eventArgs.oldData or data\nlocal s=root.nierFloor\nif s then\n    if s.restorePlane then s.restorePlane() end\n    for u in pairs(s.owned) do s.erase(u) end\n    root.nierFloor=nil\nend\nlocal b=MoogleTelegraphs and MoogleTelegraphs.Settings and MoogleTelegraphs.Settings.aoeIDUserBlacklist\nif b then\n    for _,id in ipairs({23552,23553,23555,23556}) do\n        if type(b[id])==\"table\" and b[id].source==\"KaptinTower966\" then b[id]=nil end\n    end\nend",
						name = "Release owned handles",
						uuid = "0047bbc5-740f-b572-9ff1-5fb9c5ce3faf",
						version = 2.2,
					},
				},
			},
			conditions = 
			{
			},
			eventType = 9,
			name = "[NieR] Tower - Clear on Wipe",
			uuid = "1e8dc414-3347-1932-83f7-46e5d5d68279",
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
						actionLua = "self.used=true\nlocal root=eventArgs.oldData or data\nlocal s=root.nierFloor\nif s then\n    if s.restorePlane then s.restorePlane() end\n    for u in pairs(s.owned) do s.erase(u) end\n    root.nierFloor=nil\nend\nlocal b=MoogleTelegraphs and MoogleTelegraphs.Settings and MoogleTelegraphs.Settings.aoeIDUserBlacklist\nif b then\n    for _,id in ipairs({23552,23553,23555,23556}) do\n        if type(b[id])==\"table\" and b[id].source==\"KaptinTower966\" then b[id]=nil end\n    end\nend",
						conditions = 
						{
							
							{
								"b953dd6e-2ac8-2ad3-94f6-2ff328b9cb5d",
								true,
							},
						},
						name = "Restore visual filters",
						uuid = "a1d08290-ac65-1e90-9dd9-d03bf389c1a8",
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
						conditionLua = "return eventArgs.oldMapID==966",
						dequeueIfLuaFalse = true,
						name = "Leaving Tower",
						uuid = "b953dd6e-2ac8-2ad3-94f6-2ff328b9cb5d",
						version = 5,
					},
				},
			},
			eventType = 11,
			name = "[NieR] Tower - Restore on Exit",
			uuid = "a659f28c-31ff-7d9e-8d3a-fbc98a59b3b1",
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
						version = 2.2,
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
						version = 5,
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
						version = 5,
					},
				},
			},
			eventType = 18,
			name = "[Lunar] Antlion - March Lanes",
			uuid = "9d7d140d-6b2f-f98e-b6c0-e57114fa44c2",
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
						version = 2.2,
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
						name = "March hit",
						spellIDList = 
						{
							34817,
						},
						uuid = "65695844-1e84-c5ac-9591-0f4c273f7ce8",
						version = 5,
					},
				},
			},
			eventType = 2,
			name = "[Lunar] Antlion - Next Charge",
			uuid = "058099a9-398c-053a-b64c-828b45ec9b1d",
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
						conditionLua = "return eventArgs.oldData.kaptinAntlion~=nil",
						dequeueIfLuaFalse = true,
						name = "Pending charges",
						uuid = "f4549e22-dea9-b008-88f1-a36062ec81ab",
						version = 5,
					},
				},
			},
			eventType = 9,
			name = "[Lunar] Antlion - Wipe Cleanup",
			uuid = "5cae2ce1-7557-4fa2-aa73-6a16af578ce7",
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
						conditionLua = "return eventArgs.oldMapID==1164",
						dequeueIfLuaFalse = true,
						name = "Leaving Lunar",
						uuid = "0dfebaa5-5c4a-a72c-ac16-60efa11bfdc7",
						version = 5,
					},
				},
			},
			eventType = 11,
			name = "[Lunar] Antlion - Exit Cleanup",
			uuid = "55df46b7-88a8-a7d7-a334-d3f88ab60244",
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
						version = 2.2,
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
						version = 5,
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
						version = 5,
					},
				},
			},
			name = "[Jeuno] Arena drawings",
			throttleTime = 750,
			uuid = "9b7d457d-c04d-ebfb-a464-139c74812e82",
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
						version = 2.2,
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
						version = 5,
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
						version = 5,
					},
				},
			},
			eventType = 14,
			name = "[Jeuno] Prishe - Banish Storm",
			uuid = "f5f798ab-b0a1-eda3-86ac-411524d31152",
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
						version = 2.2,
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
						name = "Cast IDs",
						spellIDList = 
						{
							40947,
						},
						uuid = "c8730aa1-f015-6840-ae05-15dd2136096a",
						version = 5,
					},
				},
			},
			eventType = 2,
			name = "[Jeuno] Prishe - Moving puddles",
			uuid = "41779f27-e6b3-3811-89d5-0a0a4bcb64c6",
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
						version = 2.2,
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
						name = "Cast IDs",
						spellIDList = 
						{
							41057,
							41058,
							41059,
						},
						uuid = "ffd84da6-56eb-c963-98ca-1d59608d2169",
						version = 5,
					},
				},
			},
			eventType = 3,
			name = "[Jeuno] Ark Angels - Decisive Battle",
			uuid = "cc9fed5b-3b54-3958-9788-3aafecda5041",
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
						version = 2.2,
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
						version = 5,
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
						version = 5,
					},
				},
			},
			eventType = 8,
			name = "[Jeuno] Ark Angels - Hero marks",
			uuid = "44f7e008-0a8e-b58f-ad65-b0390a529f07",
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
						version = 2.2,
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
						version = 5,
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
						version = 5,
					},
				},
			},
			name = "[Jeuno] Ark Angels - Assigned boss",
			throttleTime = 175,
			uuid = "77703052-20bf-3807-8361-c699166f5fd6",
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
						version = 2.2,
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
						version = 5,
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
						version = 5,
					},
				},
			},
			eventType = 10,
			name = "[Jeuno] Ark Angels - Release on death",
			uuid = "303177c4-bb61-c7f4-8b65-6b18c9f3569e",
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
						version = 2.2,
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
						name = "Cast IDs",
						spellIDList = 
						{
							41079,
						},
						uuid = "6df34b8b-e684-0956-9a91-9b2897f8e18c",
						version = 5,
					},
				},
			},
			eventType = 3,
			name = "[Jeuno] Ark Angels - Cloudsplitter",
			uuid = "5a846361-3f6e-6a8c-8454-5c1a9e1b5d77",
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
						version = 2.2,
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
						version = 5,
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
						version = 5,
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
						version = 5,
					},
				},
			},
			eventType = 4,
			name = "[Jeuno] Ark Angels - Havoc Spiral",
			uuid = "c3c5cfa1-1f35-43b6-899b-a2e8dbfd6a66",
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
						version = 2.2,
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
						version = 5,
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
						version = 5,
					},
				},
			},
			eventType = 18,
			name = "[Jeuno] Ark Angels - Attack patterns",
			uuid = "98979df8-4dbe-04ba-8cba-78eb17b1217b",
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
						version = 2.2,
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
						version = 5,
					},
				},
			},
			eventType = 2,
			name = "[Jeuno] Ark Angels - Follow-ups",
			uuid = "5b44ff31-1997-8d92-9654-4f1e1ff2bf31",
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
						version = 2.2,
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
						version = 5,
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
						eventIntValue = 1,
						name = "Orb appears",
						uuid = "da6c1973-b0e2-8d61-a369-ba29822fa9e0",
						version = 5,
					},
				},
			},
			eventType = 19,
			name = "[Jeuno] Ark Angels - Divine Dominion",
			uuid = "c4c2d617-051e-5610-8342-f0a05097a999",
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
						version = 2.2,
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
						version = 5,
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
						version = 5,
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
						version = 5,
					},
				},
			},
			eventType = 4,
			name = "[Jeuno] Ark Angels - Party stacks",
			uuid = "d21c6faa-0789-b386-bdb0-4e0a78716d09",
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
						version = 2.2,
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
						version = 5,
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
						version = 5,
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
						version = 5,
					},
				},
			},
			eventType = 15,
			name = "[Jeuno] Ark Angels - Clone tether",
			uuid = "e3df768e-cd1b-04db-886c-c479df801680",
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
						version = 2.2,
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
						name = "Cast IDs",
						spellIDList = 
						{
							41098,
							41100,
						},
						uuid = "7f7e86e3-d013-d0c3-a867-b68c6cde07da",
						version = 5,
					},
				},
			},
			eventType = 3,
			name = "[Jeuno] Ark Angels - Interrupts",
			uuid = "5bb3cbca-02c5-fbae-aeba-c2c21b72df65",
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
						version = 2.2,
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
						version = 5,
					},
				},
			},
			eventType = 3,
			name = "[Jeuno] Shadow Lord - Shadow Spawn",
			uuid = "602f0fd5-30c1-f2d6-8206-d7f375796948",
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
						version = 2.2,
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
						version = 5,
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
						version = 5,
					},
				},
			},
			eventType = 18,
			name = "[Jeuno] Shadow Lord - Giga Slash and Implosion",
			uuid = "b2373584-f1b7-2bd0-a88c-e931812f21d2",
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
						version = 2.2,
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
						version = 5,
					},
				},
			},
			eventType = 2,
			name = "[Jeuno] Shadow Lord - Cleave follow-ups",
			uuid = "046b3e9c-b87f-db67-a528-161ba96d382f",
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
						version = 2.2,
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
						version = 5,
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
						version = 5,
					},
				},
			},
			eventType = 18,
			name = "[Jeuno] Shadow Lord - Umbra and platforms",
			uuid = "9ccba951-a2f2-8a55-be69-e6207332030e",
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
						version = 2.2,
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
						version = 5,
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
						version = 5,
					},
				},
			},
			name = "[Jeuno] Shadow Lord - Dark Nebula",
			throttleTime = 100,
			uuid = "45ca84fc-688e-1732-9d5a-08e0492b9a41",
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
						version = 2.2,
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
						version = 5,
					},
				},
			},
			eventType = 3,
			name = "[Jeuno] Shadow Lord - Sigils, towers and raid hits",
			uuid = "c21503a5-3863-7513-b71f-0ef32355e48c",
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
						version = 2.2,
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
						version = 5,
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
						version = 5,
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
						version = 5,
					},
				},
			},
			eventType = 4,
			name = "[Jeuno] Shadow Lord - Echoes and Rage",
			uuid = "d31e6066-59e8-fd23-b0c5-c8c3e7fab4a0",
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
						version = 2.2,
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
						version = 5,
					},
				},
			},
			eventType = 2,
			name = "[Jeuno] Shadow Lord - Stack and soak cleanup",
			uuid = "1dd49482-603a-cdc0-be6d-490889d7e18b",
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
						version = 2.2,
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
						version = 5,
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
						version = 5,
					},
				},
			},
			name = "[Jeuno] Shadow Lord - Tera Slash",
			throttleTime = 350,
			uuid = "e5680a4d-0501-3fd6-bb04-8f0644d0bd07",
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
						conditionLua = "return eventArgs.oldData and eventArgs.oldData.kaptinJeuno~=nil",
						dequeueIfLuaFalse = true,
						name = "Jeuno pull",
						uuid = "0743f0d3-2c1e-d04e-b3c5-034328ce6c2d",
						version = 5,
					},
				},
			},
			eventType = 9,
			name = "[Jeuno] Wipe cleanup",
			uuid = "aba3f681-9691-438f-8b42-59512aed40b6",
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
						conditionLua = "return eventArgs.oldMapID==1248",
						dequeueIfLuaFalse = true,
						name = "Leaving Jeuno",
						uuid = "f554aa58-4ba0-2cf1-9b6e-0b4d5f3fa4da",
						version = 5,
					},
				},
			},
			eventType = 11,
			name = "[Jeuno] Exit cleanup",
			uuid = "ca976f23-95a8-c387-ad85-a01579f1a7c6",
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
						version = 2.2,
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
						version = 5,
					},
				},
			},
			eventType = 3,
			name = "[Lunar] Durante - Forsaken Fount and Contrapasso",
			uuid = "d15f6d3d-122c-a5b0-98cf-5eab9b35fb75",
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
						version = 2.2,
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
						version = 5,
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
						version = 5,
					},
				},
			},
			eventType = 5,
			name = "[Lunar] Durante - Aetheric Charges",
			uuid = "c28c7003-3c03-9399-8a28-6b9afb0a99da",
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
						version = 2.2,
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
						version = 5,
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
						version = 5,
					},
				},
			},
			eventType = 18,
			name = "[Lunar] Durante - Duplicitous Battery and orbs",
			uuid = "c7fde664-0475-4e83-ad1a-ed3c92aa26c2",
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
						version = 2.2,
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
						version = 5,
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
						version = 5,
					},
				},
			},
			name = "[Lunar] Durante - Explosion confirmation",
			throttleTime = 80,
			uuid = "44713707-c95f-f484-8d26-3cdf6d5d8040",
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
						version = 2.2,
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
						name = "Cast IDs",
						spellIDList = 
						{
							34994,
							35005,
							35006,
							35002,
						},
						uuid = "7cfd0734-6ddd-06c8-9363-52393203f088",
						version = 5,
					},
				},
			},
			eventType = 2,
			name = "[Lunar] Durante - Spiral dodge",
			uuid = "ea67ae18-27b1-6576-b222-d01e08327e7c",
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
						version = 2.2,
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
						version = 5,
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
						version = 5,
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
						version = 5,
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
						version = 5,
					},
				},
			},
			eventType = 26,
			name = "[Lunar] Durante - Boss cleanup",
			uuid = "7f1d5f94-c95c-b991-8aab-1ba7a7e08aa1",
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
						conditionLua = "return eventArgs.oldData and eventArgs.oldData.kaptinDurante~=nil",
						dequeueIfLuaFalse = true,
						name = "Durante pull",
						uuid = "7e59945c-5724-154c-b5a2-7ac6494127e9",
						version = 5,
					},
				},
			},
			eventType = 9,
			name = "[Lunar] Durante - Wipe cleanup",
			uuid = "1b59bf0c-587c-ec4f-8c72-6794a8b8145a",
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
						conditionLua = "return eventArgs.oldMapID==1164",
						dequeueIfLuaFalse = true,
						name = "Leaving Lunar",
						uuid = "6263f55f-7a26-599c-91b0-d9fdadf7c963",
						version = 5,
					},
				},
			},
			eventType = 11,
			name = "[Lunar] Durante - Exit cleanup",
			uuid = "4b8f53ba-ac29-c9d0-a9b7-9ca365ef6080",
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
						actionLua = "local e = eventArgs\nlocal id = e.spellID\nlocal me = TensorCore.mGetPlayer()\nlocal p = me and me.pos\nlocal cx, cy, cz = -230.03, 30, 191.974\nif not p or me.localmapid ~= 917 or (p.x-cx)^2 + (p.z-cz)^2 > 36^2 then self.used = true return end\nlocal flag = Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif id == 20631 then\n    -- Three bombing units spawn together. Outline each add, never the room.\n    TensorCore.getCachedDrawer(0x4630C9FF,0x5630C9FF,0x6530C9FF,0xFF30C9FF,2):addTimedCircleOnEnt(6000,e.entityID,2.4,0,false,true,flag)\nelseif id == 20633 then\n    TensorCore.addAlertText(3800,\"Diffusion Cannon  /  Raidwide\",1,2,false)\nelseif id == 20604 or id == 20605 then\n    -- These spins didn't finish in the recording. Keep the final wedges visible.\n    TensorCore.addAlertText(4200,\"Collider  /  Dodge the final fan positions\",1,2,false)\nelse\n    local boss = TensorCore.mGetEntity(e.entityID)\n    local b = boss and boss.pos\n    if not b or not b.h or (b.x-cx)^2 + (b.z-cz)^2 > 1 then self.used = true return end\n    local angles, ms, delay = {}, 0, 0\n    if id == 20595 then\n        -- These are the observed seams between UNEQUAL wing sectors.\n        angles, ms = {36,193,239}, 12200\n        -- The last Beam begins with moving Surface Laser targets. Let them drop first.\n        if data.pb1 and data.pb1.surface then\n            local age = TimeSince(data.pb1.surface)\n            if age >= 0 and age < 5200 then delay = 5200-age end\n        end\n    else\n        -- Five blades, each 72 degrees apart. Mark their midpoints.\n        local first = id == 20603 and -12 or (id == 20607 and 18 or -18)\n        for i = 0,4 do angles[i+1] = first + i*72 end\n        ms = id == 20603 and 7350 or 6250\n    end\n    local green = TensorCore.getCachedDrawer(0x8034EF52,0x9934EF52,0xC034EF52,0xFF67FF83,2)\n    local best, score\n    for _,deg in ipairs(angles) do\n        local a = (b.h + math.rad(deg)) % (2*math.pi)\n        local dx, dz = math.sin(a), math.cos(a)\n        local dot = dx*(p.x-cx) + dz*(p.z-cz)\n        if not score or dot > score then best, score = a, dot end\n        -- Narrow marks indicate only the observed centreline, never an inferred cone width.\n        green:addTimedRect(ms-delay,cx+13*dx,cy,cz+13*dz,10,0.42,a,delay,false,true,flag)\n    end\n    local dx, dz = math.sin(best), math.cos(best)\n    local red = TensorCore.getCachedDrawer(0xE02020FF,0xEE2020FF,0xFF2020FF,0xFFFFFFFF,2)\n    -- The pointer is anchored to the gap. It never follows a later boss turn.\n    local arrowEnd = id == 20607 and 4900 or ms\n    red:addTimedArrow(arrowEnd-delay,cx+11*dx,cy,cz+11*dz,best,3.8,0.68,1.9,2,delay,false,flag)\n    green:addTimedCircle(arrowEnd-delay,cx+17*dx,cy,cz+17*dz,0.64,delay,false,true,flag)\nend\nself.used = true",
						conditions = 
						{
							
							{
								"f065d922-b813-9e3d-950e-fbc5e6fa6888",
								true,
							},
							
							{
								"f7911927-2cdc-912b-a6a8-946484402814",
								true,
							},
							
							{
								"af36d581-879f-3fd7-9184-03a01bfd7f41",
								true,
							},
						},
						name = "Wing gaps and Refraction",
						uuid = "a2e724b1-cb96-1791-80f4-aaccac4d824d",
						version = 2.2,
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
							917,
						},
						name = "Bunker 917",
						uuid = "f065d922-b813-9e3d-950e-fbc5e6fa6888",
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
						name = "Cast IDs",
						spellIDList = 
						{
							20595,
							20633,
							20603,
							20604,
							20605,
							20607,
							20608,
							20631,
						},
						uuid = "f7911927-2cdc-912b-a6a8-946484402814",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local e = eventArgs\nlocal id = e.spellID\nreturn (e.entityContentID == 9642 and (id == 20595 or id == 20633 or id == 20603 or id == 20604 or id == 20605 or id == 20607 or id == 20608))\n    or (e.entityContentID == 9140 and id == 20631)",
						dequeueIfLuaFalse = true,
						name = "813P - Match event",
						uuid = "af36d581-879f-3fd7-9184-03a01bfd7f41",
						version = 5,
					},
				},
			},
			eventType = 3,
			name = "[Bunker] 813P - Wing gaps and Refraction",
			uuid = "a35b6f8e-1bb2-0367-9fb9-e618a75bcecb",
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
						actionLua = "-- Once locked, ticks continue for 5.2s on the ground, independent of the marker holder.\nlocal e = eventArgs\nlocal me = TensorCore.mGetPlayer()\nif not me or me.localmapid ~= 917 then self.used = true return end\nif e.castPosX and e.castPosZ and (e.castPosX+230)^2+(e.castPosZ-192)^2 < 33^2 then\n    TensorCore.getMoogleDrawer():addTimedCircle(5350,e.castPosX,30,e.castPosZ,4,0,false,true)\nend\nself.used = true",
						conditions = 
						{
							
							{
								"6b59e1ba-a69c-10a2-b2d5-fb40a6609f8b",
								true,
							},
							
							{
								"c7a3925c-60a1-a592-a42c-4602255746b1",
								true,
							},
							
							{
								"9a828285-33be-a7d0-b51f-909e54e9e2db",
								true,
							},
						},
						name = "Surface Laser puddles",
						uuid = "0420d8c5-4363-58e8-959d-2e111ab6bc4b",
						version = 2.2,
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
							917,
						},
						name = "Bunker 917",
						uuid = "6b59e1ba-a69c-10a2-b2d5-fb40a6609f8b",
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
						name = "Cast IDs",
						spellIDList = 
						{
							20625,
						},
						uuid = "c7a3925c-60a1-a592-a42c-4602255746b1",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.entityContentID == 9642 and eventArgs.spellID == 20625",
						dequeueIfLuaFalse = true,
						name = "813P - Match event",
						uuid = "9a828285-33be-a7d0-b51f-909e54e9e2db",
						version = 5,
					},
				},
			},
			eventType = 2,
			name = "[Bunker] 813P - Surface Laser puddles",
			uuid = "dae9f3b5-a021-7b30-9eae-640c3a7a169c",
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
						actionLua = "local e = eventArgs\nlocal me = TensorCore.mGetPlayer()\nif not me or me.localmapid ~= 917 then self.used = true return end\nif e.aoeID == 20620 then\n    -- Flight Path channel headings can still be turning. The actual omen has the locked lane.\n    TensorCore.getMoogleDrawer():addTimedRect(e.duration*1000+180,e.x,e.y,e.z,e.aoeLength,e.aoeWidth,e.heading,0,false,true)\nelse\n    -- All three script fans have the same three gaps. Solve once for the wave.\n    local p = me.pos\n    if not p or not e.heading then self.used = true return end\n    data.pb1 = data.pb1 or {}\n    local t = e.startTime or Now()\n    local elapsed = data.pb1.song and t-data.pb1.song or 10000\n    -- Helpers can arrive slightly out of timestamp order within the same pulse.\n    if math.abs(elapsed) < 500 then self.used = true return end\n    data.pb1.song = t\n    -- Rapid sequence starts every 5s, before the previous 7.2s omen resolves.\n    -- Delayed timed shapes keep the old destination until its actual hit.\n    local delay = elapsed > 0 and math.max(0,7510-elapsed) or 0\n    local ms = math.max(100,e.duration*1000+260-delay)\n    local cx, cy, cz = e.x, 30, e.z\n    local green = TensorCore.getCachedDrawer(0x8034EF52,0x9934EF52,0xC034EF52,0xFF67FF83,2)\n    local flag = Argus2.RenderFlags.FLAG_RENDER_OVERLAY\n    local best, score\n    for i = 0,2 do\n        local a = (e.heading + math.rad(60 + 120*i)) % (2*math.pi)\n        local dx, dz = math.sin(a), math.cos(a)\n        local dot = dx*(p.x-cx) + dz*(p.z-cz)\n        if not score or dot > score then best, score = a, dot end\n        green:addTimedRect(ms,cx+13*dx,cy,cz+13*dz,10,0.55,a,delay,false,true,flag)\n    end\n    local dx, dz = math.sin(best), math.cos(best)\n    local red = TensorCore.getCachedDrawer(0xE02020FF,0xEE2020FF,0xFF2020FF,0xFFFFFFFF,2)\n    red:addTimedArrow(ms,cx+11*dx,cy,cz+11*dz,best,3.8,0.68,1.9,2,delay,false,flag)\n    green:addTimedCircle(ms,cx+17*dx,cy,cz+17*dz,0.9,delay,false,true,flag)\nend\nself.used = true",
						conditions = 
						{
							
							{
								"d5227f82-8e81-c93a-ba01-710cb625b779",
								true,
							},
							
							{
								"f76436d8-20d1-6534-b6d0-285c086dd0b1",
								true,
							},
						},
						name = "Flight Path and Song gaps",
						uuid = "ffd3881c-e980-9331-9aef-a4f2ebe242ba",
						version = 2.2,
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
							917,
						},
						name = "Bunker 917",
						uuid = "d5227f82-8e81-c93a-ba01-710cb625b779",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local e = eventArgs\nreturn (e.aoeID == 20620 and e.contentID == 9140) or (e.aoeID == 21427 and e.contentID == 9642)",
						dequeueIfLuaFalse = true,
						name = "813P - Match event",
						uuid = "f76436d8-20d1-6534-b6d0-285c086dd0b1",
						version = 5,
					},
				},
			},
			eventType = 18,
			name = "[Bunker] 813P - Flight Path and Song gaps",
			uuid = "c4432d94-029e-2978-9f56-4a5914bb2040",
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
						actionLua = "local me = TensorCore.mGetPlayer()\nlocal p = me and me.pos\nif not p or me.localmapid ~= 917 or (p.x+230)^2 + (p.z-192)^2 > 36^2 then self.used = true return end\nlocal e = eventArgs\nlocal mine = e.entityID == me.id\nif e.markerID == 62 then\n    -- A stack for each alliance. Only indicate a preferred stack if party membership is known.\n    local ally = mine\n    if not ally then\n        for _,unit in pairs(TensorCore.getEntityGroupList(\"Party\") or {}) do\n            if (type(unit) == \"number\" and unit or unit.id) == e.entityID then ally = true break end\n        end\n    end\n    local stack = ally and TensorCore.getCachedDrawer(0x4334EF52,0x5E34EF52,0x7734EF52,0xFF67FF83,2)\n        or TensorCore.getCachedDrawer(0x22FFB45D,0x32FFB45D,0x42FFB45D,0xB0FFB45D,1)\n    stack:addTimedCircleOnEnt(5100,e.entityID,6,0,false,true)\n    if ally then TensorCore.addAlertText(4300,\"High-powered Laser  /  Stack in green\",1,1,false) end\nelse\n    local tb = e.markerID == 198\n    if not tb then\n        data.pb1 = data.pb1 or {}\n        data.pb1.surface = Now()\n    end\n    TensorCore.getMoogleDrawer():addTimedCircleOnEnt(tb and 4100 or 5050,e.entityID,tb and 3 or 4,0,false,true)\n    if mine then TensorCore.addAlertText(tb and 3900 or 4700,tb and \"Tankbuster  /  Separate\" or \"Surface Laser  /  Drop away\",1,3,false) end\nend\nself.used = true",
						conditions = 
						{
							
							{
								"ec1dbf83-6c4a-ecd9-9962-066b5793d34b",
								true,
							},
							
							{
								"3210f25f-2b98-70ec-bd87-c7c288e76338",
								true,
							},
							
							{
								"400d1e32-1a6a-524b-9f63-53b9dfbd3427",
								true,
							},
						},
						name = "Laser marks and stacks",
						uuid = "288dd4bc-6fcc-6de7-bf42-7f1e3d5a140c",
						version = 2.2,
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
							917,
						},
						name = "Bunker 917",
						uuid = "ec1dbf83-6c4a-ecd9-9962-066b5793d34b",
						version = 5,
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
							23,
							62,
							198,
						},
						name = "Marker IDs",
						uuid = "3210f25f-2b98-70ec-bd87-c7c288e76338",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local e = eventArgs\nreturn e.entityContentID == 0 and (e.markerID == 198 or e.markerID == 23 or e.markerID == 62)",
						dequeueIfLuaFalse = true,
						name = "813P - Match event",
						uuid = "400d1e32-1a6a-524b-9f63-53b9dfbd3427",
						version = 5,
					},
				},
			},
			eventType = 4,
			name = "[Bunker] 813P - Laser marks and stacks",
			uuid = "6df183d2-0643-a076-a7c0-4dc98b0b7a75",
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
						actionLua = "self.used=true\nlocal p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=917 or not p.pos then return end\nlocal e=eventArgs\nlocal c,id=e.entityContentID,e.spellID\nif c~=9364 and c~=9617 and c~=9618 then return end\nlocal now=Now()\ndata.pb2=data.pb2 or {}\nlocal s=data.pb2\nif id==20413 then\n    if not s.raid or now-s.raid>5000 then\n        s.raid=now\n        TensorCore.addAlertText(4000,\"Missile Command  /  3 raidwide hits\",0.6,2,false)\n    end\n    return\nend\nlocal danger=TensorCore.getCachedDrawer(0x230000FF,0x230000FF,0x230000FF,0xB02020FF,1)\nif id==20421 or id==20411 then\n    if not e.targetID or not TensorCore.mGetEntity(e.targetID) then return end\n    local ms=math.floor(e.channelTimeMax*1000+325)\n    danger:addTimedCircleOnEnt(ms,e.targetID,6,0,false,true)\n    if p.id==e.targetID then\n        TensorCore.addAlertText(ms,id==20421 and \"Tankbuster  /  move away\" or \"Missile  /  spread\",0.6,3,false)\n    end\n    return\nend\nlocal src=TensorCore.mGetEntity(e.entityID)\nlocal q=src and src.pos\nif not q then return end\nlocal x,z,y=q.x,q.z,-150.5\nlocal function aim(t,gx,gz,d,fromX,fromZ)\n    local h=TensorCore.getHeadingToTarget2(fromX or p.pos.x,p.pos.y,fromZ or p.pos.z,gx,y,gz)\n    TensorCore.getCachedDrawer(0x5000FF00,0x5000FF00,0x5000FF00,0xFF00FF00,2)\n        :addTimedCircle(t,gx,y,gz,1.25,d,false,true)\n    TensorCore.getCachedDrawer(0xFF0000FF,0xFF0000FF,0xFF0000FF,0xFFFFFFFF,2)\n        :addTimedArrow(t,gx-7*math.sin(h),y,gz-7*math.cos(h),h,4,1,3,3,d,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nend\n-- The blade extends 30y to one side of the dash, not 15y on both sides.\nlocal swipe=({[20396]=1,[20397]=-1,[21773]=1,[21774]=-1,[21775]=1,[21776]=-1})[id]\nif swipe then\n    local h=TensorCore.convertHeading(q.h)\n    local u,v=math.sin(h),math.cos(h)\n    local forward=(-230-x)*u+(-171.8-z)*v\n    if forward<40 or forward>75 or math.abs((-230-x)*v-(-171.8-z)*u)>1.5 then return end\n    -- Announce only the next lane. Each cast begins two seconds after the\n    -- previous one. Hand off at the previous cast's snapshot, before damage.\n    local d=math.max(0,(s.swipeEnd or 0)-now)\n    local t=math.floor(e.channelTimeMax*1000+350)-d\n    if t<600 then return end\n    s.swipeEnd=now+d+t\n    danger:addTimedRect(t,x-15*swipe*v,y,z+15*swipe*u,130,30,h,d,false,true)\n    local k=forward-25\n    local gx,gz=x+k*u+3.2*swipe*v,z+k*v-3.2*swipe*u\n    -- For a queued side change, point across from the preceding pin.\n    if d>0 and s.swipeSide and swipe~=s.swipeSide then\n        aim(t,gx,gz,d,s.swipeX,s.swipeZ)\n    else\n        aim(t,gx,gz,d)\n    end\n    s.swipeSide,s.swipeX,s.swipeZ=swipe,gx,gz\n    return\nend\nlocal turn=({[20393]=1,[20394]=-1,[21777]=1,[21778]=-1,[21779]=1,[21780]=-1})[id]\nlocal link=s.links and s.links[e.entityID]\nif not turn or not link or now-link.t>2000 then return end\nlocal to=TensorCore.mGetEntity(link.target)\nif not to or not to.pos then return end\nlocal u,v=to.pos.x-x,to.pos.z-z\nlocal len=math.sqrt(u*u+v*v)\nif len<38 or len>42 then return end\nu,v=u/len,v/len\nlocal h=TensorCore.getHeadingToTarget2(x,y,z,to.pos.x,y,to.pos.z)\nlocal ms=math.floor(e.channelTimeMax*1000+350)\ndanger:addTimedRect(ms,x-15*turn*v,y,z+15*turn*u,110,30,h,0,false,true)\nif not s.turn or now-s.turn.t>1200 then s.turn={t=now} end\nlocal lanes=s.turn\nlanes[#lanes+1]={x=x,z=z,u=u,v=v,side=turn,c=c}\nif #lanes~=3 then return end\n-- Score inner and outer melee spots against all three actual blades.\nlocal best,gx,gz=math.huge\nfor _,corner in ipairs(lanes) do\n    for _,r in ipairs({17.5,29.5}) do\n        local a,b=corner.x+230,corner.z+171.8\n        local length=math.sqrt(a*a+b*b)\n        if length>20 and length<26 then\n            local px,pz=-230+r*a/length,-171.8+r*b/length\n            local safe=true\n            for _,blade in ipairs(lanes) do\n                local dx,dz=px-blade.x,pz-blade.z\n                local along=dx*blade.u+dz*blade.v\n                local across=blade.side*(dz*blade.u-dx*blade.v)\n                if along>=-2 and across>=-2 and across<=32 then safe=false break end\n            end\n            local score=(px-p.pos.x)^2+(pz-p.pos.z)^2\n            if corner.c==s.mine then score=score-250 end\n            if safe and score<best then best,gx,gz=score,px,pz end\n        end\n    end\nend\nif gx then aim(ms,gx,gz,0) end",
						conditions = 
						{
							
							{
								"2658e28d-e6f2-4762-ad01-57f30a74de7d",
								true,
							},
							
							{
								"abd1eb9c-2d3f-5886-8de3-ffb18250d257",
								true,
							},
							
							{
								"6273ff64-a7b2-f101-a79a-2d8243519aa7",
								true,
							},
						},
						name = "Sharp Turn and sword swipes",
						uuid = "fa49f1b6-4c15-584e-aafb-f73c295b8fed",
						version = 2.2,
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
							917,
						},
						name = "Bunker 917",
						uuid = "2658e28d-e6f2-4762-ad01-57f30a74de7d",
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
						name = "Cast IDs",
						spellIDList = 
						{
							20411,
							20421,
							20413,
							20393,
							20394,
							20396,
							20397,
							21773,
							21774,
							21775,
							21776,
							21777,
							21778,
							21779,
							21780,
						},
						uuid = "abd1eb9c-2d3f-5886-8de3-ffb18250d257",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local e=eventArgs\nlocal c,id=e.entityContentID,e.spellID\nreturn (c==9364 or c==9617 or c==9618) and (id==20411 or id==20421 or id==20413 or (id>=20393 and id<=20397 and id~=20395) or (id>=21773 and id<=21780))",
						dequeueIfLuaFalse = true,
						name = "Flight Units - Match event",
						uuid = "6273ff64-a7b2-f101-a79a-2d8243519aa7",
						version = 5,
					},
				},
			},
			eventType = 3,
			name = "[Bunker] Flight Units - Sharp Turn and sword swipes",
			uuid = "6395b75e-a19f-b65f-8877-0828d2f2dee6",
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
						actionLua = "self.used=true\nlocal p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=917 or not p.pos then return end\nlocal e=eventArgs\nlocal c=e.entityContentID\nif c~=9364 and c~=9617 and c~=9618 then return end\nlocal s=data.pb2 or {}\nif e.spellID==20406 then\n    -- 20404 aims at self. This helper cast provides the moving 20405 stack target.\n    local id=e.targetID\n    if not id or not TensorCore.mGetEntity(id) then return end\n    local same=s.mine==c or id==p.id\n    if not s.mine and not same then\n        for _,ally in pairs(TensorCore.getEntityGroupList(\"Party\") or {}) do\n            if (type(ally)==\"number\" and ally or ally.id)==id then same=true break end\n        end\n    end\n    local boss=s.units and s.units[c]\n    if not boss or not TensorCore.mGetEntity(boss) then boss=e.entityID end\n    local lane=same and TensorCore.getCachedDrawer(0x2300FF00,0x2300FF00,0x2300FF00,0xE000FF00,2)\n        or TensorCore.getCachedDrawer(0x240000FF,0x240000FF,0x240000FF,0xB00000FF,1)\n    lane:addTimedRectOnEnt(5350,boss,80,14,id,0,true,false,true)\n    if same then\n        lane:addTimedCircleOnEnt(5350,id,1.6,0,false,true)\n        if id~=p.id then\n            TensorCore.getCachedDrawer(0xFF0000FF,0xFF0000FF,0xFF0000FF,0xFFFFFFFF,2)\n                :addTimedArrowOnEnt(5200,p.id,3,0.8,2,2.4,id,0,false,0,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\n        end\n    end\nelseif e.spellID==20403 then\n    -- Once all three inner circles explode, cross behind the travelling missiles.\n    local a=s.air\n    if not a or not a.nextX or Now()-a.start>9500 then return end\n    local x,z=a.nextX,a.nextZ\n    a.nextX=nil\n    local h=TensorCore.getHeadingToTarget2(p.pos.x,p.pos.y,p.pos.z,x,-150.5,z)\n    TensorCore.getCachedDrawer(0x5000FF00,0x5000FF00,0x5000FF00,0xFF00FF00,2)\n        :addTimedCircle(5600,x,-150.5,z,1.25,0,false,true)\n    TensorCore.getCachedDrawer(0xFF0000FF,0xFF0000FF,0xFF0000FF,0xFFFFFFFF,2)\n        :addTimedArrow(5600,x-7*math.sin(h),-150.5,z-7*math.cos(h),h,4,1,3,3,0,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nend",
						conditions = 
						{
							
							{
								"36c3753c-182c-8a06-a639-c98d7f06ce23",
								true,
							},
							
							{
								"32fb93bd-dafd-2a09-aed2-008d4b6a3f69",
								true,
							},
							
							{
								"272ef3a9-ce74-6ac1-ab1a-9200a9eb17f0",
								true,
							},
						},
						name = "Stack lanes and Air Raid step",
						uuid = "e5b6f3fd-c5a7-e751-b13c-6793f24ec3bf",
						version = 2.2,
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
							917,
						},
						name = "Bunker 917",
						uuid = "36c3753c-182c-8a06-a639-c98d7f06ce23",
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
						name = "Cast IDs",
						spellIDList = 
						{
							20403,
							20406,
						},
						uuid = "32fb93bd-dafd-2a09-aed2-008d4b6a3f69",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local e=eventArgs\nlocal c=e.entityContentID\nreturn (e.spellID==20406 or e.spellID==20403) and (c==9364 or c==9617 or c==9618)",
						dequeueIfLuaFalse = true,
						name = "Flight Units - Match event",
						uuid = "272ef3a9-ce74-6ac1-ab1a-9200a9eb17f0",
						version = 5,
					},
				},
			},
			eventType = 2,
			name = "[Bunker] Flight Units - Stack lanes and Air Raid step",
			uuid = "a4856f79-ad25-b1ef-8394-c7608164842d",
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
						actionLua = "self.used=true\nlocal p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=917 or not p.pos then return end\nlocal e=eventArgs\nlocal c,id=e.contentID,e.aoeID\nif c~=9364 and c~=9617 and c~=9618 then return end\nlocal r=({[20399]=27,[20401]=10,[20402]=10,[20403]=15,[20408]=4,[20409]=8,[20410]=6})[id]\nif not r or not e.x or not e.z or not e.duration or e.duration<=0 then return end\nlocal x,z,y=e.x,e.z,-150.5\nlocal ms=math.floor(e.duration*1000+325)\n-- The 24 secondary missiles resolve five seconds after creation, including\n-- their hidden lead-in. Only show the imminent impacts, in their true order.\nlocal delay=id==20402 and math.max(0,ms-2350) or 0\nTensorCore.getCachedDrawer(0x200000FF,0x200000FF,0x200000FF,0xAA2020FF,1)\n    :addTimedCircle(ms-delay,x,y,z,r,delay,false,true)\nif id~=20399 and id~=20401 and id~=20402 then return end\ndata.pb2=data.pb2 or {}\nlocal s=data.pb2\nlocal now=Now()\nlocal function aim(t,gx,gz)\n    local h=TensorCore.getHeadingToTarget2(p.pos.x,p.pos.y,p.pos.z,gx,y,gz)\n    TensorCore.getCachedDrawer(0x5000FF00,0x5000FF00,0x5000FF00,0xFF00FF00,2)\n        :addTimedCircle(t,gx,y,gz,1.25,0,false,true)\n    TensorCore.getCachedDrawer(0xFF0000FF,0xFF0000FF,0xFF0000FF,0xFFFFFFFF,2)\n        :addTimedArrow(t,gx-7*math.sin(h),y,gz-7*math.cos(h),h,4,1,3,3,0,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nend\nif id==20399 then\n    local b=s.barrage\n    if not b or now-b.t>900 then s.barrage={x=x,z=z,t=now} return end\n    if b.used or (x-b.x)^2+(z-b.z)^2<400 then return end\n    -- The unbombed corner is also the starting end of the swipe lanes.\n    for i=0,2 do\n        local h=(1+2*i)*math.pi/3\n        local gx,gz=-230+25*math.sin(h),-171.8+25*math.cos(h)\n        if (x-gx)^2+(z-gz)^2>31^2 and (b.x-gx)^2+(b.z-gz)^2>31^2 then\n            b.used=true\n            aim(5800,gx,gz)\n            break\n        end\n    end\nelseif id==20401 then\n    if not s.air or now-s.air.start>1500 then s.air={start=now,points={}} end\n    s.air.points[c]={x=x,z=z}\nelseif id==20402 then\n    local a=s.air\n    if not a or a.marked or now-a.start>1650 then return end\n    local from=a.points[c]\n    if not from then return end\n    local dx,dz=x-from.x,z-from.z\n    if dx*dx+dz*dz<64 or dx*dx+dz*dz>144 then return end\n    local closest,dist,n=nil,math.huge,0\n    for _,v in pairs(a.points) do\n        local d=(p.pos.x-v.x)^2+(p.pos.z-v.z)^2\n        if d<dist then closest,dist=v,d end\n        n=n+1\n    end\n    if n~=3 then return end\n    -- Pick the opposite shoulder to the outgoing missile, then reverse when\n    -- Lethal Revolution lands. Do not assume a fixed player alliance or rotation.\n    local cross=(from.x+230)*dz-(from.z+171.8)*dx\n    local u,v=closest.x+230,closest.z+171.8\n    local len=math.sqrt(u*u+v*v)\n    if math.abs(cross)<180 or math.abs(cross)>275 or len<45 or len>48 then return end\n    u,v=u/len,v/len\n    local side=cross>0 and 8 or -8\n    local mx,mz=-230+32*u,-171.8+32*v\n    a.marked=true\n    a.nextX,a.nextZ=mx-side*v,mz+side*u\n    aim(6300,mx+side*v,mz-side*u)\nend",
						conditions = 
						{
							
							{
								"92fc0ee0-69e1-4d32-a783-e9aecdb29d32",
								true,
							},
							
							{
								"bf00285c-4a6b-ef01-ac90-7eb3b95ea823",
								true,
							},
						},
						name = "Barrage and missile waves",
						uuid = "c569390f-84b5-3138-afea-1b63a102715f",
						version = 2.2,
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
							917,
						},
						name = "Bunker 917",
						uuid = "92fc0ee0-69e1-4d32-a783-e9aecdb29d32",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local e=eventArgs\nlocal c,id=e.contentID,e.aoeID\nreturn (c==9364 or c==9617 or c==9618) and (id==20399 or id==20401 or id==20402 or id==20403 or id==20408 or id==20409 or id==20410)",
						dequeueIfLuaFalse = true,
						name = "Flight Units - Match event",
						uuid = "bf00285c-4a6b-ef01-ac90-7eb3b95ea823",
						version = 5,
					},
				},
			},
			eventType = 18,
			name = "[Bunker] Flight Units - Barrage and missile waves",
			uuid = "3d467a9d-ec85-9e95-8e76-51470394f530",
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
						actionLua = "self.used=true\nlocal p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=917 or eventArgs.markerID~=23 then return end\nlocal m=TensorCore.mGetEntity(eventArgs.entityID)\nlocal q=m and m.pos\nif not q or math.abs(q.y+150.5)>3 or (q.x+230)^2+(q.z+171.8)^2>50^2 then return end\n-- Moving dropper indicator only. The actual bomb is fixed by 20409.\nTensorCore.getCachedDrawer(0x310080FF,0x310080FF,0x310080FF,0xFF0080FF,2)\n    :addTimedCircleOnEnt(5950,eventArgs.entityID,1.8,0,false,true)\nif p.id==eventArgs.entityID then TensorCore.addAlertText(4600,\"Drop your bomb away from the party\",0.6,2,false) end",
						conditions = 
						{
							
							{
								"3c2581f4-0153-aa09-ad49-0f072210925d",
								true,
							},
							
							{
								"379de2df-fce1-3268-8cc4-045be31d8dd0",
								true,
							},
							
							{
								"0c93f7be-5371-82da-9576-fe06f3d6c9cf",
								true,
							},
						},
						name = "Missile spread",
						uuid = "8f98f309-3a97-798d-945c-68a6f3c5a5a4",
						version = 2.2,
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
							917,
						},
						name = "Bunker 917",
						uuid = "3c2581f4-0153-aa09-ad49-0f072210925d",
						version = 5,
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
							23,
						},
						name = "Marker IDs",
						uuid = "379de2df-fce1-3268-8cc4-045be31d8dd0",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.markerID==23 and eventArgs.entityContentID==0",
						dequeueIfLuaFalse = true,
						name = "Flight Units - Match event",
						uuid = "0c93f7be-5371-82da-9576-fe06f3d6c9cf",
						version = 5,
					},
				},
			},
			eventType = 4,
			name = "[Bunker] Flight Units - Missile spread",
			uuid = "247c34d1-3b7a-1562-a829-d246ca012c66",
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
						actionLua = "self.used=true\nlocal p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=917 then return end\nlocal e=eventArgs\nlocal c=e.newTargetContentID\nif c~=9364 and c~=9617 and c~=9618 then return end\ndata.pb2=data.pb2 or {}\nlocal s=data.pb2\nif e.newTetherID==7 then\n    -- Only the three visible flight units receive Protocol links.\n    s.units=s.units or {}\n    s.units[c]=e.newTargetID\n    if e.sourceEntityID~=p.id then return end\n    s.mine=c\n    TensorCore.getCachedDrawer(0x1900FF00,0x1900FF00,0x1900FF00,0xFF00FF00,2)\n        :addTimedCircleOnEnt(6000,e.newTargetID,3,0,false,true)\nelseif e.newTetherID==54 then\n    -- Tether targets are already final while the cast-start heading is still turning.\n    s.links=s.links or {}\n    s.links[e.sourceEntityID]={target=e.newTargetID,t=Now()}\nend",
						conditions = 
						{
							
							{
								"27d51523-e48d-aa7c-8027-e744da890373",
								true,
							},
							
							{
								"71a117fb-6aa3-ed0d-a89a-fb178e0a73a0",
								true,
							},
						},
						name = "Alliance and blade links",
						uuid = "5afda98b-763b-b7a5-9e40-e8dd0bd1756d",
						version = 2.2,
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
							917,
						},
						name = "Bunker 917",
						uuid = "27d51523-e48d-aa7c-8027-e744da890373",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local e=eventArgs\nlocal c=e.newTargetContentID\nreturn (e.newTetherID==7 or e.newTetherID==54) and (c==9364 or c==9617 or c==9618)",
						dequeueIfLuaFalse = true,
						name = "Flight Units - Match event",
						uuid = "71a117fb-6aa3-ed0d-a89a-fb178e0a73a0",
						version = 5,
					},
				},
			},
			eventType = 15,
			name = "[Bunker] Flight Units - Alliance and blade links",
			uuid = "5de53a8b-e2d4-0d7e-8c91-d6ebb2ecd9da",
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
						actionLua = "self.used = true\nlocal p = TensorCore.mGetPlayer()\nif not p or p.localmapid ~= 917 then return end\ndata.pb3 = data.pb3 or {}\nlocal s = data.pb3\nlocal a = eventArgs.spellID\ns.boss = eventArgs.entityID\nif a == 20481 or a == 20483 then\n    -- First markers arrive one packet before the channel. The second tank is marked about 2 s later.\n    if not s.aim then\n        s.aim = function(boss, id, tank, ms, me)\n            if ms < 100 then return end\n            local d\n            if tank then\n                d = TensorCore.getCachedDrawer(0x482325FF, nil, 0x952325FF, 0xEC4343FF, 2)\n                d:addTimedRectOnEnt(ms, boss, 60, 8, id, 0, true, false, true)\n            else\n                -- Voltage is a tracking fan. This stripe marks its axis only.\n                d = TensorCore.getCachedDrawer(0x9D00BEFF, nil, 0xD000BEFF, 0xF040CFFF, 1.5)\n                d:addTimedRectOnEnt(ms, boss, 60, 0.32, id, 0, true, false, true)\n            end\n            d:addTimedCircleOnEnt(ms, id, 1.05, 0, false, true)\n            if id == me then\n                TensorCore.addAlertText(math.min(ms, 3300), tank and \"YOUR TANKBUSTER  /  Aim away\" or \"YOUR CONE  /  Spread and hold\", 1.15, 3, false)\n            end\n        end\n    end\n    local tank = a == 20481\n    s.mark, s.started = tank and 230 or 172, Now()\n    TensorCore.addAlertText(2500, tank and \"Tank lasers  /  Clear the red lanes\" or \"Spread  /  Avoid the yellow cone axes\", 1, 2, false)\n    for id, m in pairs(s.early or {}) do\n        local age = TimeSince(m.at)\n        if m.mark == s.mark and age < 1100 then\n            s.aim(s.boss, id, tank, (tank and 5660 or 6860) - age, p.id)\n        end\n    end\n    s.early = nil\nelseif a == 20486 then\n    TensorCore.addAlertText(2700, \"Volt Array  /  Raidwide\", 1, 2, false)\nelseif a == 20461 then\n    TensorCore.addAlertText(4800, \"Turrets  /  Outer edge in front of HIGH lasers\", 1, 2, false)\nelseif a == 20462 then\n    TensorCore.addAlertText(3400, \"Dodge the incoming orbs\", 1, 2, false)\nelseif a == 20475 then\n    TensorCore.addAlertText(3800, \"Bait circles  /  Keep moving\", 1, 2, false)\nelseif a == 20460 then\n    TensorCore.addAlertText(4200, \"Soak the pads  /  Check the count on each screen\", 1, 2, false)\nend",
						conditions = 
						{
							
							{
								"bd960ede-3a1e-5180-bd7e-da3e86826b9d",
								true,
							},
							
							{
								"636ddc98-ec15-c8e0-9be7-f983eeda7df6",
								true,
							},
							
							{
								"b1876309-fc98-b41c-841b-966210ea1c77",
								true,
							},
						},
						name = "Tank lasers and Voltage",
						uuid = "28ef3f28-6de4-c180-b0fc-e25ff741e665",
						version = 2.2,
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
							917,
						},
						name = "Bunker 917",
						uuid = "bd960ede-3a1e-5180-bd7e-da3e86826b9d",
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
						name = "Cast IDs",
						spellIDList = 
						{
							20486,
							20481,
							20483,
							20461,
							20462,
							20475,
							20460,
						},
						uuid = "636ddc98-ec15-c8e0-9be7-f983eeda7df6",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local a = eventArgs.spellID\nreturn eventArgs.entityContentID == 9650 and (a == 20486 or a == 20481 or a == 20483 or a == 20461 or a == 20462 or a == 20475 or a == 20460)",
						dequeueIfLuaFalse = true,
						name = "905P - Match event",
						uuid = "b1876309-fc98-b41c-841b-966210ea1c77",
						version = 5,
					},
				},
			},
			eventType = 3,
			name = "[Bunker] 905P - Tank lasers and Voltage",
			uuid = "980d7f65-572c-f079-a30d-932ac0b08cc9",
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
						actionLua = "self.used = true\nlocal s, p = data.pb3, TensorCore.mGetPlayer()\nif not p or p.localmapid ~= 917 or not s or not s.guide then return end\nif eventArgs.spellID == 20470 then\n    local u = s.turret\n    if not u or u.id ~= eventArgs.entityID or TimeSince(u.at) > 7000 then return end\n    u.hits = u.hits + 1\n    if u.hits == 6 then\n        s.guide(p.pos, u.x, u.y, u.z, 2400)\n        TensorCore.addAlertText(2100, \"Sidestep into the cleared lane\", 1.15, 1, false)\n    end\nelse\n    local j = s.jump\n    if not j or TimeSince(j.at) > 8200 then return end\n    j.hits = j.hits + 1\n    if j.hits == 3 then\n        s.entered = Now()\n        s.guide(p.pos, j.x, j.y, j.z, 4120)\n        TensorCore.addAlertText(3400, \"IN  /  Under the boss\", 1.2, 1, false)\n    end\nend",
						conditions = 
						{
							
							{
								"fc27d2bf-6b3f-f4ee-863b-a9e880de73d9",
								true,
							},
							
							{
								"a0be9aec-fa76-d473-a2e8-65c915021359",
								true,
							},
							
							{
								"73d30a0c-3e60-a4b2-830b-ec54790b2378",
								true,
							},
						},
						name = "Turret and jump steps",
						uuid = "30afa05c-0bc1-60ed-9db5-b3c727e2ca4e",
						version = 2.2,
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
							917,
						},
						name = "Bunker 917",
						uuid = "fc27d2bf-6b3f-f4ee-863b-a9e880de73d9",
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
						name = "Cast IDs",
						spellIDList = 
						{
							20470,
							20478,
						},
						uuid = "a0be9aec-fa76-d473-a2e8-65c915021359",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local a = eventArgs.spellID\nreturn eventArgs.entityContentID == 9650 and (a == 20470 or a == 20478)",
						dequeueIfLuaFalse = true,
						name = "905P - Match event",
						uuid = "73d30a0c-3e60-a4b2-830b-ec54790b2378",
						version = 5,
					},
				},
			},
			eventType = 2,
			name = "[Bunker] 905P - Turret and jump steps",
			uuid = "fe6acdab-d362-5dac-bf42-a83c6f88eb06",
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
						actionLua = "self.used = true\nlocal p = TensorCore.mGetPlayer()\nif not p or p.localmapid ~= 917 then return end\ndata.pb3 = data.pb3 or {}\nlocal s, e = data.pb3, eventArgs\nlocal a, x, y, z = e.aoeID, e.x, e.y, e.z\nlocal ms = math.floor(e.duration * 1000 + 300)\nif not s.guide then\n    -- Fixed ground waypoint, snapshotted from the player's position at the start of each step.\n    s.guide = function(pos, gx, gy, gz, ttl)\n        local d = TensorCore.getCachedDrawer(0x782CFF72, nil, 0xC452FF8A, 0xFF85FFA5, 2.5)\n        d:addTimedCircle(ttl, gx, gy, gz, 1.15, 0, false, true)\n        local dist = math.sqrt((gx-pos.x)^2 + (gz-pos.z)^2)\n        if dist <= 1.5 then return end\n        local h = TensorCore.getHeadingToTarget2(pos.x, pos.y, pos.z, gx, gy, gz)\n        local arrow = TensorCore.getCachedDrawer(0xE82825FF, nil, 0xFF312AFF, 0xF5FFFFFF, 1.5)\n        arrow:addTimedArrow(ttl, pos.x, gy, pos.z, h, dist-1.25, 0.39, 1.25, 1.17)\n    end\nend\nif a == 20476 or a == 20479 then\n    if a == 20479 then\n        local j = s.jump\n        if not j or TimeSince(j.at) > 6500 then\n            j = {at = Now(), hits = 0}\n            s.jump = j\n        end\n        j.x, j.y, j.z = x, y, z\n        ms = ms + 330\n    end\n    TensorCore.getMoogleDrawer():addTimedCircle(ms, x, y, z, e.aoeLength, 0, false, true)\nelseif a == 20480 then\n    if not s.entered or TimeSince(s.entered) > 2000 then\n        s.guide(p.pos, x, y, z, ms)\n        TensorCore.addAlertText(ms, \"IN  /  Under the boss\", 1.2, 1, false)\n    end\nelseif a == 20614 or a == 20617 then\n    -- Use the six actual cannon axes. Only route across a shared high/low border.\n    local u = s.turret\n    if not u or TimeSince(u.at) > 1500 then\n        u = {at = Now(), high = {}, low = {}}\n        s.turret = u\n    end\n    local group = a == 20617 and u.high or u.low\n    group[#group+1] = {h = e.heading, id = e.entityID}\n    if #u.high ~= 3 or #u.low ~= 3 then return end\n    local best, bx, bz\n    for _, hi in ipairs(u.high) do\n        for _, lo in ipairs(u.low) do\n            local dot = math.cos(hi.h-lo.h)\n            if dot > 0.49 and dot < 0.51 then\n                local sign = math.sin(lo.h-hi.h) > 0 and 1 or -1\n                local h1 = hi.h + sign * math.pi/8\n                local h2 = lo.h - sign * math.pi/8\n                local gx, gz = x + 26.4*math.sin(h1), z + 26.4*math.cos(h1)\n                local d = (gx-p.pos.x)^2 + (gz-p.pos.z)^2\n                if not best or d < best then\n                    best, bx, bz = d, gx, gz\n                    u.id, u.hits = lo.id, 0\n                    u.x, u.y, u.z = x + 26.4*math.sin(h2), y, z + 26.4*math.cos(h2)\n                end\n            end\n        end\n    end\n    if best then\n        s.guide(p.pos, bx, y, bz, 5300)\n        TensorCore.addAlertText(4000, \"Outer edge  /  Wait for the low laser to clear\", 1, 2, false)\n    end\nelse\n    -- Pod attacks are locked to their recorded cast positions, including mixed or crossed tethers.\n    local w = s.pods\n    if not w or TimeSince(w.at) > 1500 then\n        w = {at = Now(), beams = {}, bombs = {}}\n        s.pods = w\n    end\n    if a == 20465 then\n        w.bombs[#w.bombs+1] = {x=x, z=z, radius=e.aoeLength}\n        TensorCore.getMoogleDrawer():addTimedCircle(ms, x, y, z, e.aoeLength, 0, false, true)\n    else\n        local dx, dz = math.sin(e.heading), math.cos(e.heading)\n        local same = false\n        for _, b in ipairs(w.beams) do\n            if (b.x + b.dx*b.len - x)^2 + (b.z + b.dz*b.len - z)^2 < 0.25 and b.dx*dx + b.dz*dz < -0.999 then\n                same = true\n            end\n        end\n        w.beams[#w.beams+1] = {x=x, z=z, dx=dx, dz=dz, len=e.aoeLength, half=e.aoeWidth/2}\n        if not same then\n            local d = TensorCore.getCachedDrawer(0x232231FF, nil, 0x502231FF, 0xCE4D52FF, 1.5)\n            d:addTimedRect(ms, x, y, z, e.aoeLength, e.aoeWidth, e.heading, 0, false, true)\n        end\n    end\n    -- Four evenly spaced hammers leave center open. Otherwise wait for the full eight-pod pack.\n    if #w.bombs == 4 and #w.beams == 0 then\n        for i, b in ipairs(w.bombs) do\n            if (b.x-200)^2 + (b.z+100)^2 < (b.radius+2)^2 then return end\n            for j=1,i-1 do\n                local prev = w.bombs[j]\n                if (b.x-prev.x)^2 + (b.z-prev.z)^2 < 900 then return end\n            end\n        end\n        s.guide(p.pos, 200, y, -100, ms)\n    elseif #w.beams + #w.bombs == 8 then\n        local best, bx, bz\n        for i=0,7 do\n            local h = (i+0.5)*math.pi/4\n            local gx, gz = 200 + 26*math.sin(h), -100 + 26*math.cos(h)\n            local safe = true\n            for _, b in ipairs(w.beams) do\n                local vx, vz = gx-b.x, gz-b.z\n                local f = vx*b.dx + vz*b.dz\n                if f > -2 and f < b.len+2 and math.abs(vx*b.dz-vz*b.dx) < b.half+2 then safe = false end\n            end\n            for _, b in ipairs(w.bombs) do\n                if (gx-b.x)^2 + (gz-b.z)^2 < (b.radius+2)^2 then safe = false end\n            end\n            local d = (gx-p.pos.x)^2 + (gz-p.pos.z)^2\n            if safe and (not best or d < best) then best, bx, bz = d, gx, gz end\n        end\n        if best then s.guide(p.pos, bx, y, bz, ms) end\n    end\nend",
						conditions = 
						{
							
							{
								"67a10d79-1ed5-f5ec-beeb-8cfaab3fc8d6",
								true,
							},
							
							{
								"257dad03-d5f4-02e0-afc8-2f5afd27ccd6",
								true,
							},
						},
						name = "Turrets, jumps and pods",
						uuid = "6bce22d6-35e5-2162-bae4-02dffc45f672",
						version = 2.2,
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
							917,
						},
						name = "Bunker 917",
						uuid = "67a10d79-1ed5-f5ec-beeb-8cfaab3fc8d6",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local a = eventArgs.aoeID\nreturn (eventArgs.contentID == 9650 and (a == 20476 or a == 20479 or a == 20480 or a == 20614 or a == 20617))\n    or (eventArgs.contentID == 9651 and (a == 20464 or a == 20465))",
						dequeueIfLuaFalse = true,
						name = "905P - Match event",
						uuid = "257dad03-d5f4-02e0-afc8-2f5afd27ccd6",
						version = 5,
					},
				},
			},
			eventType = 18,
			name = "[Bunker] 905P - Turrets, jumps and pods",
			uuid = "20188db3-ff19-c715-b0d5-b49f7c95fd55",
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
						actionLua = "self.used = true\nlocal p = TensorCore.mGetPlayer()\nif not p or p.localmapid ~= 917 then return end\ndata.pb3 = data.pb3 or {}\nlocal s = data.pb3\nlocal m, id = eventArgs.markerID, eventArgs.entityID\nif s.mark == m and s.started and TimeSince(s.started) < 4000 then\n    s.aim(s.boss, id, m == 230, m == 230 and 5660 or 6860, p.id)\nelse\n    s.early = s.early or {}\n    s.early[id] = {mark = m, at = Now()}\nend",
						conditions = 
						{
							
							{
								"f0a23c7f-978c-d4e7-9a2c-016d7425607e",
								true,
							},
							
							{
								"8013e482-a45a-6ea3-a403-7d3cc44181e4",
								true,
							},
							
							{
								"1daa924d-b445-935b-909e-d78ecf035c06",
								true,
							},
						},
						name = "Marked players",
						uuid = "3d125b18-36da-449e-a66e-f1eba0deb7d1",
						version = 2.2,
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
							917,
						},
						name = "Bunker 917",
						uuid = "f0a23c7f-978c-d4e7-9a2c-016d7425607e",
						version = 5,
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
							172,
							230,
						},
						name = "Marker IDs",
						uuid = "8013e482-a45a-6ea3-a403-7d3cc44181e4",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local m = eventArgs.markerID\nreturn eventArgs.entityContentID == 0 and (m == 230 or m == 172)",
						dequeueIfLuaFalse = true,
						name = "905P - Match event",
						uuid = "1daa924d-b445-935b-909e-d78ecf035c06",
						version = 5,
					},
				},
			},
			eventType = 4,
			name = "[Bunker] 905P - Marked players",
			uuid = "a76b199c-3c1a-9656-8ae1-ae3c8cf49680",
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
						actionLua = "self.used = true\nlocal p = TensorCore.mGetPlayer()\nif not p or p.localmapid ~= 917 then return end\ndata.pb3 = data.pb3 or {}\nlocal s = data.pb3\ns.orbs = s.orbs or {}\nlocal id = eventArgs.entityID\nlocal old = s.orbs[id]\nif old and old ~= \"\" then\n    Argus.deleteTimedShape(old)\n    s.orbs[id] = nil\nend\nif eventArgs.isVisible then\n    -- Location highlight only. An orb disappears immediately on collision and can respawn.\n    local d = TensorCore.getCachedDrawer(0x664C23FF, nil, 0xA05726FF, 0xEE9858FF, 1.7)\n    s.orbs[id] = d:addTimedCircleOnEnt(7750, id, 1.0, 0, false, true)\nend",
						conditions = 
						{
							
							{
								"00d29fcd-6971-de51-9445-1f1f7db8b470",
								true,
							},
							
							{
								"ced1005c-b90c-6f05-9642-5b36f3128cfd",
								true,
							},
						},
						name = "Moving orbs",
						uuid = "5d629720-b830-674b-af0c-92d04d6f03b7",
						version = 2.2,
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
							917,
						},
						name = "Bunker 917",
						uuid = "00d29fcd-6971-de51-9445-1f1f7db8b470",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.entityContentID == 9664 and eventArgs.wasVisible ~= eventArgs.isVisible",
						dequeueIfLuaFalse = true,
						name = "905P - Match event",
						uuid = "ced1005c-b90c-6f05-9642-5b36f3128cfd",
						version = 5,
					},
				},
			},
			eventType = 22,
			name = "[Bunker] 905P - Moving orbs",
			uuid = "e99d5b8b-7c76-fbe5-b8b4-77664650939c",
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
						actionLua = "self.used = true\nlocal p = TensorCore.mGetPlayer()\nif not p or p.localmapid ~= 917 then return end\n-- Each tether endpoint is an immobile Chemical Burn helper. Screens supply the count.\nlocal d = TensorCore.getCachedDrawer(0x442CFF72, nil, 0x842CFF72, 0xDE63FF89, 2.5)\nd:addTimedCircleOnEnt(15050, eventArgs.newTargetID, 3, 0, false, true)",
						conditions = 
						{
							
							{
								"47477f4b-1aa9-113c-b005-1ce6c11fe737",
								true,
							},
							
							{
								"1b9deaeb-e11c-b076-b036-4f85296510ee",
								true,
							},
						},
						name = "Soak pads",
						uuid = "1dd3d852-d6af-84bb-b2f7-42bd2707699e",
						version = 2.2,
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
							917,
						},
						name = "Bunker 917",
						uuid = "47477f4b-1aa9-113c-b005-1ce6c11fe737",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.sourceEntityContentID == 9650 and eventArgs.newTetherID == 123 and eventArgs.newTargetContentID == 9650",
						dequeueIfLuaFalse = true,
						name = "905P - Match event",
						uuid = "1b9deaeb-e11c-b076-b036-4f85296510ee",
						version = 5,
					},
				},
			},
			eventType = 15,
			name = "[Bunker] 905P - Soak pads",
			uuid = "8ceb8e0e-c6ca-cf83-b16f-3abb00d93b78",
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
						actionLua = "self.used=true\nlocal me,e=TensorCore.mGetPlayer(),eventArgs\nif not me or me.localmapid~=917 then return end\nlocal id,now=e.spellID,Now()\nlocal ms=math.floor(e.channelTimeMax*1000+400)\ndata.pb4=data.pb4 or {}\nlocal s=data.pb4\nif id==20920 or id==20912 then\n    TensorCore.addAlertText(ms,\"Raidwide\",0.6,2,false)\nelseif id==20897 then\n    TensorCore.addAlertText(ms,\"Clones repeat the next blade\",0.6,2,false)\nelseif id==20902 then\n    s.compression=now\n    s.pads={}\n    TensorCore.addAlertText(4000,\"Cover empty towers\",0.6,1,false)\nelseif id==20894 then\n    s.four={at=now,boss=e.entityID,marks={},hits=0,beams={},circles={}}\nelseif id==20901 or id==20913 then\n    local actor=TensorCore.mGetEntity(e.entityID)\n    local q=actor and actor.pos\n    if not q then return end\n    if id==20901 then\n        if not s.grid or now-s.grid.at>2000 then s.grid={at=now,lanes={},life=ms} end\n        s.grid.lanes[e.entityID]={x=q.x,z=q.z}\n        return\n    end\n    -- Each split opens a four-yalm gap on either side of its travel axis.\n    if not s.spin or now-s.spin.at>2800 then s.spin={at=now} end\n    local a=s.spin\n    if math.abs(q.x-200)>33 then a.z=q.z elseif math.abs(q.z+700)>33 then a.x=q.x end\n    if a.x and a.z and not a.done and me.pos then\n        a.done=true\n        local x,z=a.x,a.z\n        local h=TensorCore.getHeadingToTarget2(me.pos.x,me.pos.y,me.pos.z,x,-480,z)\n        TensorCore.getCachedDrawer(0x5000FF00,0x5000FF00,0x5000FF00,0xFF00FF00,2)\n            :addTimedCircle(ms,x,-480,z,1.8,0,false,true)\n        TensorCore.getCachedDrawer(0xFF0000FF,0xFF0000FF,0xFF0000FF,0xFFFFFFFF,2)\n            :addTimedArrow(ms,x-7*math.sin(h),-480,z-7*math.cos(h),h,4,1,3,3,0,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\n    end\nelse\n    local t=e.targetID\n    if not t or e.targetContentID~=0 then return end\n    local stack,tank=id==20891,id==20909\n    local d=stack and TensorCore.getCachedDrawer(0x4038EE55,nil,0x7038EE55,0xFF55FF55,2)\n        or tank and TensorCore.getCachedDrawer(0x50FF0080,nil,0x70D520FF,0xFFFF80EF,2)\n        or TensorCore.getCachedDrawer(0x230000FF,nil,0x380000FF,0xCC3030FF,1)\n    if stack then\n        ms=ms+2600\n        TensorCore.addAlertText(ms,\"Stack for all 3 hits\",0.65,1,false)\n    elseif me.id==t then\n        TensorCore.addAlertText(ms,tank and \"Tankbuster  /  Separate\" or \"Spread\",0.65,3,false)\n    end\n    d:addTimedCircleOnEnt(ms,t,6,0,false,true)\nend",
						conditions = 
						{
							
							{
								"9f92bf79-4e39-3e0f-b24f-1b1bae0185f6",
								true,
							},
							
							{
								"e0f4efd3-c187-2e0b-b9f6-3e9dd1b63d04",
								true,
							},
							
							{
								"429d9f4a-eeec-fca9-8e84-aa8808459190",
								true,
							},
						},
						name = "Split, pods and marked hits",
						uuid = "12708ecd-2b80-33fb-b280-f3e00ef9bb83",
						version = 2.2,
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
							917,
						},
						name = "Bunker 917",
						uuid = "9f92bf79-4e39-3e0f-b24f-1b1bae0185f6",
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
						name = "Cast IDs",
						spellIDList = 
						{
							20913,
							20918,
							20920,
							20891,
							20894,
							20902,
							20909,
							20910,
							20912,
							20897,
							20901,
						},
						uuid = "e0f4efd3-c187-2e0b-b9f6-3e9dd1b63d04",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local c,id=eventArgs.entityContentID,eventArgs.spellID\nreturn (c==9647 and id==20913) or (c==9646 and (id==20918 or id==20920))\n    or (c==9644 and (id==20891 or id==20894 or id==20902 or id==20909 or id==20910 or id==20912 or id==20897))\n    or (c==9648 and id==20901)",
						dequeueIfLuaFalse = true,
						name = "2P - Match event",
						uuid = "429d9f4a-eeec-fca9-8e84-aa8808459190",
						version = 5,
					},
				},
			},
			eventType = 3,
			name = "[Bunker] 2P - Split, pods and marked hits",
			uuid = "ef63128f-7f51-695b-aaa9-14dfaeff1f26",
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
						actionLua = "self.used=true\nlocal e,p=eventArgs,TensorCore.mGetPlayer()\nif not p or p.localmapid~=917 or not p.pos or not e.x or not e.z then return end\nlocal x,z,id,now=e.x,e.z,e.aoeID,Now()\nlocal ms=math.floor(e.duration*1000+400)\nlocal danger=TensorCore.getCachedDrawer(0x240000FF,nil,0x390000FF,0xBE3131FF,1.2)\nlocal ok=TensorCore.getCachedDrawer(0x3C20FF40,nil,0x5420FF40,0xFF65FF82,2)\ndata.pb4=data.pb4 or {}\nlocal s=data.pb4\nif id==20906 or id==20911 or id==20919 or id==20939 then\n    if id==20939 and s.fake and now-s.fake<8400 then return end\n    danger:addTimedCircle(ms,x,-480,z,(id==20911 or id==20919) and 6 or 8,0,false,true)\nelseif id==20914 then\n    -- Only outline the inner edge. The two fills would obscure the second split.\n    local u,v=math.sin(e.heading),math.cos(e.heading)\n    danger:addTimedRect(ms,x-70*v,-480,z+70*u,140,0.42,e.heading+math.pi/2,0,false,true)\nelseif id==20915 or id==21536 then\n    -- Use the recorded AOE origin and facing. The channel event still has the old facing.\n    danger:addTimedRect(ms,x,-480,z,85,id==20915 and 11 or 20,e.heading,0,false,true)\nelseif id==21535 then\n    danger:addTimedCircle(ms,x,-480,z,20,0,false,true)\nelseif id>=20888 and id<=20890 then\n    -- A Forced Transfer is still pending. Never send anyone to the starting position.\n    if not s.blade or now-s.blade.at>1500 then s.blade={at=now,kind=id,life=ms,centers={}} end\n    local a=s.blade\n    a.centers[#a.centers+1]={x=x,z=z}\nelseif id==20916 or id==21537 then\n    -- Small stand-in indicator, not an estimate of the full inner safe radius.\n    ok:addTimedCircle(ms,x,-480,z,2.4,0,false,true)\n    if not s.inside or now-s.inside.at>1200 then s.inside={at=now,spots={},life=ms} end\n    local a=s.inside\n    a.spots[#a.spots+1]={x=x,z=z}\nend",
						conditions = 
						{
							
							{
								"9f7c8e5b-1e2e-f56f-b186-673238239406",
								true,
							},
							
							{
								"6d2dcc89-2ef6-67e8-b283-d298560009be",
								true,
							},
						},
						name = "Blades and ground circles",
						uuid = "6c850c66-c7eb-4ad3-9323-39d48c393dd4",
						version = 2.2,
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
							917,
						},
						name = "Bunker 917",
						uuid = "9f7c8e5b-1e2e-f56f-b186-673238239406",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local c,id=eventArgs.contentID,eventArgs.aoeID\nreturn (c==9646 and (id==20914 or id==20915 or id==20916 or id==20919))\n    or ((c==9644 or c==9645) and (id==20906 or id==20911 or id==20939\n        or (id>=21535 and id<=21537) or (id>=20888 and id<=20890)))",
						dequeueIfLuaFalse = true,
						name = "2P - Match event",
						uuid = "6d2dcc89-2ef6-67e8-b283-d298560009be",
						version = 5,
					},
				},
			},
			eventType = 18,
			name = "[Bunker] 2P - Blades and ground circles",
			uuid = "c7571d5d-9cad-cd68-aaca-6336bf46bbc3",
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
						actionLua = "self.used=true\nlocal s=data.pb4\nlocal a=s and s.four\nlocal p=TensorCore.mGetPlayer()\nif not a or not p or p.localmapid~=917 or TimeSince(a.at)>6000 then return end\nlocal n,t=eventArgs.markerID-78,eventArgs.entityID\nif a.marks[n] then return end\na.marks[n]=t\nlocal jump=n==1 or n==3\nlocal life=({8500,10900,15300,17750})[n]-TimeSince(a.at)\nif p.id==t then\n    TensorCore.addAlertText(life,\"#\"..n..(jump and \"  /  Circle out\" or \"  /  Aim line away\"),0.7,3,false)\nend\nif jump then\n    local ring=TensorCore.getCachedDrawer(0x310000FF,nil,0x500000FF,0xED3030FF,2)\n    a.circles[n]=ring:addTimedCircleOnEnt(life,t,6,0,false,true)\nelse\n    TensorCore.getCachedDrawer(0x5000ABFF,nil,0x7700ABFF,0xFF00DFFF,2)\n        :addTimedCircleOnEnt(life,t,1.35,0,false,true)\nend",
						conditions = 
						{
							
							{
								"f13c08ee-978e-f720-a848-2b2daf7e8c49",
								true,
							},
							
							{
								"60f23e9b-0f2e-df50-90d0-67ac9b1e004f",
								true,
							},
							
							{
								"a2b2e8e4-f2f5-563f-ba41-c7abad7cdab3",
								true,
							},
						},
						name = "Four Parts numbers",
						uuid = "49f45827-da17-b14a-8f78-6d8335bf41a7",
						version = 2.2,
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
							917,
						},
						name = "Bunker 917",
						uuid = "f13c08ee-978e-f720-a848-2b2daf7e8c49",
						version = 5,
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
							79,
							80,
							81,
							82,
						},
						name = "Marker IDs",
						uuid = "60f23e9b-0f2e-df50-90d0-67ac9b1e004f",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local e=eventArgs\nreturn e.entityContentID==0 and e.markerID>=79 and e.markerID<=82",
						dequeueIfLuaFalse = true,
						name = "2P - Match event",
						uuid = "a2b2e8e4-f2f5-563f-ba41-c7abad7cdab3",
						version = 5,
					},
				},
			},
			eventType = 4,
			name = "[Bunker] 2P - Four Parts numbers",
			uuid = "1494134f-38ce-baa2-888e-ebffdfe2ad06",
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
						actionLua = "self.used=true\nlocal me,e=TensorCore.mGetPlayer(),eventArgs\nif not me or me.localmapid~=917 then return end\nlocal src=TensorCore.mGetEntity(e.sourceEntityID)\nlocal dest=TensorCore.mGetEntity(e.newTargetID)\nlocal q=src and src.pos\nif not q then return end\ndata.pb4=data.pb4 or {}\nlocal s,now=data.pb4,Now()\nif e.newTetherID==117 then\n    TensorCore.getCachedDrawer(0x270000FF,nil,0x420000FF,0xCC3030FF,1.5)\n        :addTimedCircle(8520,q.x,-480,q.z,8,0,false,true)\n    s.fake=now\n    return\nend\n-- The spark travels from the target to the SOURCE. The other tether detonates instead.\nlocal b=dest and dest.pos\nif not b then return end\nif not s.moves or now-s.moves.at>1500 then s.moves={at=now,list={}} end\nlocal a=s.moves.list\na[#a+1]={ox=b.x,oz=b.z,x=q.x,z=q.z}\nlocal glow=TensorCore.getCachedDrawer(0x5500CFFF,nil,0x8000CFFF,0xFF55EFFF,2)\nglow:addTimedDonut(6650,q.x,-480,q.z,2.7,3.35,0,false,true)\nglow:addTimedLine(6200,b.x,-479.8,b.z,q.x,-479.8,q.z,2,2,0)\nif s.pads then\n    for _,v in pairs(s.pads) do\n        if (v.x-b.x)^2+(v.z-b.z)^2<1 and now-v.at<13000 then\n            if v.mark and v.mark~=\"\" then Argus.deleteTimedShape(v.mark) v.mark=nil end\n            TensorCore.getCachedDrawer(0x3320FF60,nil,0x4420FF60,0xFF66FF88,2)\n                :addTimedCircle(7040,q.x,-480,q.z,2,0,false,true)\n            break\n        end\n    end\nend",
						conditions = 
						{
							
							{
								"aa59d600-fb41-4943-93fa-580710c039a3",
								true,
							},
							
							{
								"7ff83968-d81c-e753-b162-70dbf4f081af",
								true,
							},
						},
						name = "Transfer and decoys",
						uuid = "838ceb3f-7e76-714b-9b1c-b5b27c805c21",
						version = 2.2,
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
							917,
						},
						name = "Bunker 917",
						uuid = "aa59d600-fb41-4943-93fa-580710c039a3",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local e=eventArgs\nreturn e.sourceEntityContentID==9644 and e.newTargetContentID==9644 and (e.newTetherID==116 or e.newTetherID==117)",
						dequeueIfLuaFalse = true,
						name = "2P - Match event",
						uuid = "7ff83968-d81c-e753-b162-70dbf4f081af",
						version = 5,
					},
				},
			},
			eventType = 15,
			name = "[Bunker] 2P - Transfer and decoys",
			uuid = "f64db269-7ce2-af85-9588-b9b778979202",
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
						actionLua = "self.used=true\nlocal s,e=data.pb4,eventArgs\nif not s then return end\nif e.spellID==20903 or e.spellID==20904 then\n    s.pads=nil\n    return\nend\nlocal a=s.four\nif not a or TimeSince(a.at)>19500 or (a.last and TimeSince(a.last)<450) then return end\nlocal n=a.hits+1\nif (e.spellID==20895)~=(n%2==1) then return end\na.last=Now()\na.hits=n\nlocal old=a.circles[n] or a.beams[n]\nif old and old~=\"\" then Argus.deleteTimedShape(old) end\nif a.beams[n+1] and a.beams[n+1]~=\"\" then\n    Argus.deleteTimedShape(a.beams[n+1])\n    a.beams[n+1]=nil\nend\nif n==4 then s.four=nil end",
						conditions = 
						{
							
							{
								"fb75e9b5-95cc-57c8-b31b-f4549e89bed0",
								true,
							},
							
							{
								"5b302bdc-e4e3-95d1-bbcf-c50ec1526b6d",
								true,
							},
							
							{
								"da487087-dd4f-3bc4-bff7-32adccf6c0fb",
								true,
							},
						},
						name = "Resolve hits",
						uuid = "75427a9c-e831-4bb0-ba88-cea6947a5d1f",
						version = 2.2,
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
							917,
						},
						name = "Bunker 917",
						uuid = "fb75e9b5-95cc-57c8-b31b-f4549e89bed0",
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
						name = "Cast IDs",
						spellIDList = 
						{
							20895,
							20896,
							20903,
							20904,
						},
						uuid = "5b302bdc-e4e3-95d1-bbcf-c50ec1526b6d",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local e=eventArgs\nreturn e.entityContentID==9644 and (e.spellID==20895 or e.spellID==20896 or e.spellID==20903 or e.spellID==20904)",
						dequeueIfLuaFalse = true,
						name = "2P - Match event",
						uuid = "da487087-dd4f-3bc4-bff7-32adccf6c0fb",
						version = 5,
					},
				},
			},
			eventType = 2,
			name = "[Bunker] 2P - Resolve hits",
			uuid = "2d60335a-9102-ec85-9fb3-8245e8bec8b4",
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
						actionLua = "self.used=true\nlocal p,e=TensorCore.mGetPlayer(),eventArgs\nif not p or p.localmapid~=917 or math.abs(e.y+480)>2 then return end\ndata.pb4=data.pb4 or {}\nlocal s,now=data.pb4,Now()\ns.pads=s.pads or {}\nlocal ms=10030\nif s.compression and now-s.compression>14000 and now-s.compression<29000 then ms=14200 end\nif s.moves and now-s.moves.at>6000 and now-s.moves.at<8700 then ms=3050 end\nlocal d=TensorCore.getCachedDrawer(0x3220FF60,nil,0x4520FF60,0xFF66FF88,2)\ns.pads[e.entityID]={x=e.x,z=e.z,at=now,mark=d:addTimedCircle(ms,e.x,-480,e.z,2,0,false,true)}",
						conditions = 
						{
							
							{
								"a02c155c-7794-e899-a41c-389d730f75cf",
								true,
							},
							
							{
								"4a49c135-38b4-17d6-9376-e248e1a5e407",
								true,
							},
						},
						name = "Compression towers",
						uuid = "0eff19eb-e2a6-4886-ba88-59a8a4427b39",
						version = 2.2,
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
							917,
						},
						name = "Bunker 917",
						uuid = "a02c155c-7794-e899-a41c-389d730f75cf",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.keyID==2011246 and eventArgs.state==2 and eventArgs.type==7",
						dequeueIfLuaFalse = true,
						name = "2P - Match event",
						uuid = "4a49c135-38b4-17d6-9376-e248e1a5e407",
						version = 5,
					},
				},
			},
			eventType = 29,
			name = "[Bunker] 2P - Compression towers",
			uuid = "f9712cda-2a16-c8aa-8992-6ec70c856e18",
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
						actionLua = "self.used=true\nlocal me,s=TensorCore.mGetPlayer(),data.pb4\nif not me or me.localmapid~=917 or not me.pos or not s then return end\nlocal now,p=Now(),me.pos\nlocal function track(list,id)\n    if list and id and id~=\"\" then list[#list+1]=id end\nend\nlocal function pin(x,z,ms,list)\n    if ms<150 or math.abs(x-200)>29 or math.abs(z+700)>29 then return end\n    track(list,TensorCore.getCachedDrawer(0x4020FF50,nil,0x6020FF50,0xFF66FF88,2)\n        :addTimedCircle(ms,x,-480,z,1.3,0,false,true))\n    local h=TensorCore.getHeadingToTarget2(p.x,p.y,p.z,x,-480,z)\n    if math.abs(x-200-7*math.sin(h))>29 or math.abs(z+700-7*math.cos(h))>29 then\n        h=TensorCore.getHeadingToTarget2(200,-480,-700,x,-480,z)\n    end\n    track(list,TensorCore.getCachedDrawer(0xFF0000FF,0xFF0000FF,0xFF0000FF,0xFFFFFFFF,2)\n        :addTimedArrow(ms,x-7*math.sin(h),-480,z-7*math.cos(h),h,4,1,3,3,0,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY))\nend\nlocal function nearest(spots,life)\n    local best,d\n    for _,q in ipairs(spots) do\n        local r=(q.x-p.x)^2+(q.z-p.z)^2\n        if not d or r<d then best,d=q,r end\n    end\n    if best then pin(best.x,best.z,life) end\nend\nlocal a=s.inside\nif a and now-a.at>=180 then\n    nearest(a.spots,a.life-(now-a.at))\n    s.inside=nil\nend\na=s.blade\nif a and now-a.at>=300 then\n    local left=a.life-(now-a.at)\n    if left<=0 then s.blade=nil\n    elseif s.moves and math.abs(s.moves.at-a.at)<2500 then\n        local land={}\n        for _,q in ipairs(a.centers) do\n            for _,b in ipairs(s.moves.list) do\n                if (b.ox-q.x)^2+(b.oz-q.z)^2<2.25 then land[#land+1]=b break end\n            end\n        end\n        if #land>0 then\n            if a.kind==20890 then\n                nearest(land,left)\n            elseif a.kind==20888 then\n                local hot=TensorCore.getCachedDrawer(0x240000FF,nil,0x390000FF,0xBE3131FF,1.2)\n                for _,b in ipairs(land) do hot:addTimedCircle(left,b.x,-480,b.z,20,0,false,true) end\n            else\n                TensorCore.addAlertText(3200,\"Watch the blade at the gold ring\",0.6,2,false)\n            end\n            s.blade=nil\n        end\n    end\nend\na=s.four\nif a then\n    local age=now-a.at\n    if age>18100 or age<0 then s.four=nil\n    else\n        local n=(a.hits>=2 or age>10900) and 4 or 2\n        local t=a.marks[n]\n        -- Predict from the jump target, then anchor the line on 2P after the actual jump.\n        local b=a.hits==n-1 and a.boss or a.marks[n-1]\n        local life=(n==2 and 10900 or 17750)-age\n        if t and b and not a.beams[n] and life>0 and TensorCore.mGetEntity(b) and TensorCore.mGetEntity(t) then\n            a.beams[n]=TensorCore.getCachedDrawer(0x210000FF,nil,0x350000FF,0xDC3060FF,1.3)\n                :addTimedRectOnEnt(life,b,85,12,t,0,true,false,true)\n        end\n    end\nend\na=s.grid\nif a and now-a.at>550 then\n    local ms=a.life-(now-a.at)\n    s.grid=nil\n    if ms<=0 then return end\n    local xx,zz={},{}\n    local function band(u)\n        local k=math.floor((u+30)/15)\n        if k>=0 and k<=3 and math.abs(u-15*k+22.5)<1 then return k+1 end\n    end\n    for _,q in pairs(a.lanes) do\n        local x,z=q.x,q.z\n        if s.moves and math.abs(s.moves.at-a.at)<2000 then\n            for _,b in ipairs(s.moves.list) do\n                if (b.ox-x)^2+(b.oz-z)^2<1 then x,z=b.x,b.z break end\n            end\n        end\n        local i,j=band(x-200),band(z+700)\n        if i and math.abs(z+700)>32 then xx[i]=true\n        elseif j and math.abs(x-200)>32 then zz[j]=true end\n    end\n    local lane=TensorCore.getCachedDrawer(0x320000FF,nil,0x450000FF,0xBD5050FF,1)\n    s.gridMarks={}\n    local bx,bz,nx,nz=nil,nil,0,0\n    for i=1,4 do\n        local off=(i-2.5)*15\n        if xx[i] then track(s.gridMarks,lane:addTimedRect(ms,200+off,-480,-730,60,0.65,0,0,false,true))\n        else bx=200+off nx=nx+1 end\n        if zz[i] then track(s.gridMarks,lane:addTimedRect(ms,170,-480,-700+off,60,0.65,math.pi/2,0,false,true))\n        else bz=-700+off nz=nz+1 end\n    end\n    if nx==1 and nz==1 then pin(bx,bz,ms,s.gridMarks) end\nend",
						conditions = 
						{
							
							{
								"f4ff09f2-96a3-b469-8ea3-ce99345635d3",
								true,
							},
							
							{
								"660f01d1-9fb2-1074-b387-b23637ee38ae",
								true,
							},
						},
						name = "Landing and lane arrows",
						uuid = "c24f5d7b-a216-64ce-844f-c3f4b15b106b",
						version = 2.2,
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
							917,
						},
						name = "Bunker 917",
						uuid = "f4ff09f2-96a3-b469-8ea3-ce99345635d3",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local s=data.pb4\nreturn s~=nil and (s.inside~=nil or s.grid~=nil or s.blade~=nil or s.four~=nil)",
						dequeueIfLuaFalse = true,
						name = "2P - Pending draws",
						uuid = "660f01d1-9fb2-1074-b387-b23637ee38ae",
						version = 5,
					},
				},
			},
			name = "[Bunker] 2P - Landing and lane arrows",
			throttleTime = 100,
			uuid = "1cb8792f-ed1e-8f2e-9901-5c9cf19c213e",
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
						actionLua = "self.used=true\nif data.pb4 and data.pb4.gridMarks then\n    for _,id in ipairs(data.pb4.gridMarks) do Argus.deleteTimedShape(id) end\nend\nif data.pb3 and data.pb3.orbs then\n    for _,id in pairs(data.pb3.orbs) do\n        if id and id~=\"\" then Argus.deleteTimedShape(id) end\n    end\nend\ndata.pb1,data.pb2,data.pb3,data.pb4=nil,nil,nil,nil",
						conditions = 
						{
							
							{
								"cff47d55-e58c-051b-998d-fc5434912a7d",
								true,
							},
							
							{
								"bfd85e7b-692c-f7b4-ae69-9916b506f675",
								true,
							},
						},
						name = "Combat end cleanup",
						uuid = "7b673b6b-fd17-3ccf-9e01-98d9b31d925e",
						version = 2.2,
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
							917,
						},
						name = "Bunker 917",
						uuid = "cff47d55-e58c-051b-998d-fc5434912a7d",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return not eventArgs.inCombat and (data.pb1 or data.pb2 or data.pb3 or data.pb4)~=nil",
						dequeueIfLuaFalse = true,
						name = "Match event",
						uuid = "bfd85e7b-692c-f7b4-ae69-9916b506f675",
						version = 5,
					},
				},
			},
			eventType = 30,
			name = "[Bunker] Combat end cleanup",
			uuid = "fd2fa5ff-3b17-771d-9b6f-d8ea0e135746",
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
						actionLua = "self.used=true\nif data.pb4 and data.pb4.gridMarks then\n    for _,id in ipairs(data.pb4.gridMarks) do Argus.deleteTimedShape(id) end\nend\nif data.pb3 and data.pb3.orbs then\n    for _,id in pairs(data.pb3.orbs) do\n        if id and id~=\"\" then Argus.deleteTimedShape(id) end\n    end\nend\ndata.pb1,data.pb2,data.pb3,data.pb4=nil,nil,nil,nil",
						conditions = 
						{
							
							{
								"e601fed2-5b8c-ba87-974b-8a167bfc8e86",
								true,
							},
						},
						name = "Wipe cleanup",
						uuid = "05ac6182-775d-7762-b94b-e13ddb38f4c4",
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
						conditionLua = "return (data.pb1 or data.pb2 or data.pb3 or data.pb4)~=nil",
						dequeueIfLuaFalse = true,
						name = "Match event",
						uuid = "e601fed2-5b8c-ba87-974b-8a167bfc8e86",
						version = 5,
					},
				},
			},
			eventType = 9,
			name = "[Bunker] Wipe cleanup",
			uuid = "94a9e3d1-597a-9565-90da-a7e3b81bb652",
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
						actionLua = "self.used=true\nif data.pb4 and data.pb4.gridMarks then\n    for _,id in ipairs(data.pb4.gridMarks) do Argus.deleteTimedShape(id) end\nend\nif data.pb3 and data.pb3.orbs then\n    for _,id in pairs(data.pb3.orbs) do\n        if id and id~=\"\" then Argus.deleteTimedShape(id) end\n    end\nend\ndata.pb1,data.pb2,data.pb3,data.pb4=nil,nil,nil,nil",
						conditions = 
						{
							
							{
								"779eeac2-bc38-c51b-9dfe-f0f6914180dc",
								true,
							},
						},
						name = "Zone change cleanup",
						uuid = "c972896b-2941-5429-a732-f367db73af9b",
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
						conditionLua = "return (data.pb1 or data.pb2 or data.pb3 or data.pb4)~=nil",
						dequeueIfLuaFalse = true,
						name = "Match event",
						uuid = "779eeac2-bc38-c51b-9dfe-f0f6914180dc",
						version = 5,
					},
				},
			},
			eventType = 11,
			name = "[Bunker] Zone change cleanup",
			uuid = "c94a196d-d86e-2203-a02d-8d2d3e4f4ae6",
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
						actionLua = "self.used=true\nlocal a=eventArgs\nif a.entityContentID~=9985 or (a.spellID~=24973 and a.spellID~=24974) then return end\nif Argus.getEntityModel(a.entityID)~=13033 then return end\nlocal ch=a.channelTimeMax\nif not ch or ch<1 or ch>12 then return end\ndata.nierProgramWave={id=a.entityID,color=a.spellID==24973 and 2632 or 2633,hit=Now()+ch*1000}",
						conditions = 
						{
							
							{
								"0f6959c9-07dd-e8f2-9e6c-23291f9a6ff4",
								true,
							},
							
							{
								"5341c43c-8b09-62af-97e6-179be932b037",
								true,
							},
						},
						name = "Track wave snapshot",
						uuid = "0dfbb360-9130-7878-a859-b3520bfc6326",
						version = 2.2,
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
						uuid = "0f6959c9-07dd-e8f2-9e6c-23291f9a6ff4",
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
						name = "White or black wave",
						spellIDList = 
						{
							24973,
							24974,
						},
						uuid = "5341c43c-8b09-62af-97e6-179be932b037",
						version = 5,
					},
				},
			},
			eventType = 3,
			name = "[NieR] Red Girl - Program Waves",
			uuid = "f104dde0-3165-518c-ad45-948de740a96f",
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
						actionLua = "self.used=true\nlocal p=TensorCore.mGetPlayer()\nif not p or p.localmapid~=966 or not p.alive or not p.pos then return end\nlocal white=TensorCore.hasBuff(p,2632)\nlocal black=TensorCore.hasBuff(p,2633)\nif (not white and not black) or (white and black) then return end\nlocal color=white and 2632 or 2633\nlocal now=Now()\nlocal pos=p.pos\nlocal s=data.nierProgram\n-- Use only the targetable sphere in this player's room. Ignore the duplicate model.\nlocal units=TensorCore.entityList(\"contentid=9983;9984;9985;9986;9987\")\nlocal core,r2\nfor id,e in pairs(units) do\n    if e.contentid==9985 and e.targetable and e.alive and e.pos and\n       math.abs(e.pos.y-pos.y)<2 and Argus.getEntityModel(id)==13033 then\n        local d=(e.pos.x-pos.x)^2+(e.pos.z-pos.z)^2\n        if d<44^2 and (not r2 or d<r2) then core,r2=e,d end\n    end\nend\nif not core then\n    if s and s.moving and now>=s.last and now-s.last<750 then Player:Stop() end\n    data.nierProgram=nil\n    return\nend\nif not s or s.id~=core.id or now<s.last or now-s.last>3000 then\n    s={id=core.id,clear=now+650,move=0,fire=0,switch=0,lock=0}\n    data.nierProgram=s\nend\ns.last=now\nlocal c=core.pos\nlocal px,pz=pos.x-c.x,pos.z-c.z\nlocal wave=data.nierProgramWave\n-- If enabled partway through a cast, reconstruct its deadline from the live channel.\nlocal ci=core.castinginfo\nif ci and type(ci.channeltime)==\"number\" and (ci.channelingid==24973 or ci.channelingid==24974) and\n   (not wave or wave.id~=core.id or wave.hit<now-650) and ci.channeltime>=0 and ci.channeltime<7.7 then\n    wave={id=core.id,color=ci.channelingid==24973 and 2632 or 2633,hit=now+7700-ci.channeltime*1000}\n    data.nierProgramWave=wave\nend\nlocal guard\nif wave and wave.id==core.id and wave.hit-now<=3100 and wave.hit-now>=-600 then guard=wave.color end\nlocal wall,wd,rod,rd,rank\nfor id,e in pairs(units) do\n    local k=e.contentid\n    if k~=9985 and e.targetable and e.alive and e.attackable and e.pos and math.abs(e.pos.y-c.y)<2 then\n        local x,z=e.pos.x-c.x,e.pos.z-c.z\n        local d=(x-px)^2+(z-pz)^2\n        local radius=x*x+z*z\n        if (k==9986 or k==9987) and r2>20^2 and radius>=22^2 and radius<=30^2 and\n           x*px+z*pz>0 and d<20^2 and (not wd or d<wd) then\n            wall,wd=e,d\n        elseif (k==9983 or k==9984) and radius<14^2 and r2<=20^2 then\n            local need=k==9983 and 2632 or 2633\n            if not guard or guard==need then\n                local score=math.sqrt(d)+(color==need and 0 or 2)\n                if e.castinginfo and e.castinginfo.channelingid==24615 then score=score-6 end\n                if not rank or score<rank then rod,rd,rank=e,d,score end\n            end\n        end\n    end\nend\n-- A wall can vanish one pulse before its successor becomes targetable.\nif wall then s.clear=now+650 end\nlocal waiting=not wall and r2>20^2 and now<s.clear\nlocal target=wall or rod or core\nlocal dist=math.sqrt(wd or rd or r2)\nlocal k=target.contentid\nlocal need\nif k==9986 or k==9984 then need=2633\nelseif k==9987 or k==9983 then need=2632 end\n-- Wave is a 22y circle. Work through the outer walls in the attacking color.\nif guard and (not wall or r2<=24^2) then need=guard end\nlocal hold=waiting or (guard and need==guard and color~=guard and r2>22^2 and not wall)\nlocal t=target.pos\nlocal stop=wall and 3.2 or (rod and 6 or 4)\n-- Each movement request has its own nearby endpoint, even if the profile is disabled.\nif not hold and dist>stop+1.3 then\n    if now>=s.move or s.goal~=target.id then\n        local step=math.min(3.8,dist-stop)/dist\n        s.moving=Player:MoveToStraight(pos.x+(t.x-pos.x)*step,pos.y,pos.z+(t.z-pos.z)*step,0.3)\n        s.move=now+500\n        s.goal=target.id\n    end\nelseif s.moving then\n    Player:Stop()\n    s.moving=false\n    s.move=0\nend\nif waiting or now<s.lock or ActionList:IsCasting() then return end\nif s.pending then\n    if color~=s.pending and now<s.confirm then return end\n    s.pending=nil\nend\n-- A switch is a toggle. Wait for the Program buff before issuing another command.\nif need and need~=color then\n    if now<s.switch then return end\n    local swap=ActionList:Get(1,white and 24621 or 24622)\n    if swap and swap:IsReady(p.id) and swap:Cast(p.id) then\n        s.pending=need\n        s.confirm=now+1250\n        s.switch=now+1500\n        s.lock=now+550\n    else s.switch=now+240 end\n    return\nend\nif not target.attackable or dist>9.6 then return end\nif ((k==9986 or k==9984) and white) or ((k==9987 or k==9983) and black) then return end\nif now<s.fire then return end\nlocal fire=ActionList:Get(1,white and 24619 or 24620)\nif not fire or not fire:IsReady(target.id) then return end\n-- Address the entity directly. Don't depend on the user's selected target.\nif dist>0.15 and not fire:IsFacing(target.id) then Player:SetFacing(t.x,t.y,t.z) end\nif fire:Cast(target.id) then\n    s.fire=now+1250\n    s.lock=now+550\nelse s.fire=now+280 end",
						conditions = 
						{
							
							{
								"58d3b05d-bc85-b8e1-8bde-9591d9b347a5",
								true,
							},
							
							{
								"6351ba8a-e68e-fda4-a453-e72280a387d8",
								true,
							},
						},
						name = "Advance, switch and fire",
						uuid = "1b5573dd-cf61-2856-894f-ea3e0052701d",
						version = 2.2,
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
						uuid = "58d3b05d-bc85-b8e1-8bde-9591d9b347a5",
						version = 5,
					},
				},
				
				{
					data = 
					{
						buffCheckType = 5,
						buffIDList = 
						{
							2632,
							2633,
						},
						category = "Self",
						dequeueIfLuaFalse = true,
						matchAnyBuff = true,
						name = "In hacking program",
						uuid = "6351ba8a-e68e-fda4-a453-e72280a387d8",
						version = 5,
					},
				},
			},
			name = "[NieR] Red Girl - Auto Hacking",
			throttleTime = 120,
			uuid = "11e49d28-a93f-1224-a5aa-ad800f3dafc7",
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
						actionLua = "self.used=true\nlocal s=data.nierFloor\nif not s then return end\nlocal e=TensorCore.mGetEntity(eventArgs.entityID)\nlocal p=e and e.pos\nif not p or e.contentid~=9983 or Argus.getEntityModel(e.id)~=13029 or\n   math.abs(p.y+786.5)>1 or math.abs(p.x-845)>19 or math.abs(p.z+851)>19 then return end\nlocal now=Now()\nlocal b=s.newPylons\nif not b or now-b.t>2000 then\n    b={t=now,seen={},points={}}\n    s.newPylons=b\nend\nif b.seen[e.id] then return end\nb.seen[e.id]=true\nfor _,v in ipairs(b.points) do\n    if (v.x-p.x)^2+(v.z-p.z)^2<1 then b.invalid=true return end\nend\nb.points[#b.points+1]={x=p.x,z=p.z}",
						conditions = 
						{
							
							{
								"0d2b8e44-f2a4-7e3e-bda6-18e957d80eda",
								true,
							},
							
							{
								"9a043f75-4faa-4769-a30e-64d8029a5f4f",
								true,
							},
						},
						name = "Track first pylon positions",
						uuid = "8e4fb96f-d5e4-c334-b672-a8c663cb0ebb",
						version = 2.2,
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
						uuid = "0d2b8e44-f2a4-7e3e-bda6-18e957d80eda",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 2,
						eventEntityContentID = 9983,
						name = "Pylon 9983",
						uuid = "9a043f75-4faa-4769-a30e-64d8029a5f4f",
						version = 5,
					},
				},
			},
			eventType = 5,
			name = "[NieR] Red Girl - Early Pylons",
			uuid = "8970fb23-8885-fdff-99ff-70a9c7720d4c",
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
						actionLua = "self.used=true\nlocal K=TensorCore\nlocal s=data.kaptinWind1368\nif not s then\n    s={red=K.getCachedDrawer(0xFF0000FF,0xFF0000FF,0xFF0000FF,0xFFFFFFFF,2),\n       green=K.getCachedDrawer(0x6040FF40,0x8040FF40,0x9040FF40,0xFF40FF40,2),\n       danger=K.getMoogleDrawer()}\n    data.kaptinWind1368=s\n    local function clearArrow()\n        if s.arrow then Argus.deleteTimedShape(s.arrow) s.arrow=nil end\n    end\n    function s.hide()\n        clearArrow()\n        if s.dot then Argus.deleteTimedShape(s.dot) s.dot=nil end\n        s.tip=nil\n    end\n    -- Fixed destination. Leave just a dot for a player already on it.\n    function s.go(x,y,z,ms)\n        if ms<60 then return end\n        local me=K.mGetPlayer()\n        if not me or me.alive==false or not me.pos or math.abs(me.pos.y-y)>6 then s.hide() return end\n        local tip={x=x,y=y,z=z}\n        local u,v=x-me.pos.x,z-me.pos.z\n        local r=math.sqrt(u*u+v*v)\n        local f=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\n        ms=math.ceil(ms)\n        if r<0.92 then\n            clearArrow()\n        else\n            local length=math.min(7,r)\n            local base={x=x-u*length/r,y=y,z=z-v*length/r}\n            local h=K.getHeadingToTarget(base,tip)\n            local head=math.min(2.15,length*0.52)\n            local w=math.min(0.74,head*0.46)\n            -- Timeouts on updates are measured from each shape's creation.\n            if not s.arrow or not s.red:updateTimedArrow(s.arrow,ms+TimeSince(s.arrowAt),base.x,y,base.z,h,length-head,w,head,head*1.14,0,false,f) then\n                s.arrowAt=Now()\n                s.arrow=s.red:addTimedArrow(ms,base.x,y,base.z,h,length-head,w,head,head*1.14,0,false,f)\n            end\n        end\n        if not s.dot or not s.green:updateTimedCircle(s.dot,ms+TimeSince(s.dotAt),x,y,z,0.92,0,false,true,f) then\n            s.dotAt=Now()\n            s.dot=s.green:addTimedCircle(ms,x,y,z,0.92,0,false,true,f)\n        end\n        s.tip=tip\n    end\nend\nlocal id,now=eventArgs.spellID,Now()\nlocal me=K.mGetPlayer()\nif not me or not me.pos then return end\nlocal m=me.pos\nlocal aoe=s.danger\nlocal e=K.mGetEntity(eventArgs.entityID)\nlocal p=e and e.pos\nlocal ms=math.floor(eventArgs.channelTimeMax*1000+270)\n\nif eventArgs.entityContentID~=14778 and id~=50186 then return end\nif id==50214 or id==50204 or id==50185 or id==50211 then\n    local target=eventArgs.targetID\n    if target and target>0 and target~=eventArgs.entityID then\n        if id==50185 or id==50211 then\n            -- Final Exam continues with two more hits 1.4 seconds apart.\n            s.green:addTimedCircleOnEnt(ms+(id==50211 and 2890 or 0),target,6,0,false,true)\n        else\n            aoe:addTimedCircleOnEnt(ms,target,5)\n        end\n    end\n    return\nend\nif not p then return end\nlocal x,z,h=p.x,p.z,p.h\nif math.abs(x)>55 or math.abs(z+720)>55 then return end\nif id==50208 then\n    -- Empirical Research already has an Argus rectangle. Find the nearest\n    -- clear flank or step behind the origin if that is closer.\n    s.hide()\n    local ux,uz=math.sin(h),math.cos(h)\n    local side=(m.x-x)*uz-(m.z-z)*ux\n    local front=(m.x-x)*ux+(m.z-z)*uz\n    if math.abs(side)>=7.4 or front<=-1.6 then return end\n    local best,tx,tz=math.huge\n    local function try(lateral,along)\n        local a,b=x+along*ux+lateral*uz,z+along*uz-lateral*ux\n        local score=(a-m.x)^2+(b-m.z)^2\n        if score<best and math.abs(a)<22.5 and math.abs(b+720)<22.5 then\n            best,tx,tz=score,a,b\n        end\n    end\n    try(side,-3.0)\n    try(0,-3.0)\n    for i=0,26 do\n        local along=math.max(0,front-i*1.5)\n        try(-8.5,along)\n        try(8.5,along)\n        if along==0 then break end\n    end\n    if tx then s.go(tx,30,tz,ms) end\nelseif id==50194 or id==50196 then\n    -- Group all eight short-lived helpers by column, never by arrival order.\n    local v=s.stone\n    if not v or v.id~=id or now-v.at>1300 then\n        v={id=id,at=now,north={},south={},n=0} s.stone=v\n    end\n    local i=math.floor((x+24)/12)+1\n    if i<1 or i>4 or math.abs(x-(12*i-30))>0.5 then return end\n    local row=math.cos(h)>0 and v.south or v.north\n    if row[i] then return end\n    row[i]=math.abs(z+720)\n    if id==50196 then row[i]=(z+720)*(row==v.north and -1 or 1) end\n    v.n=v.n+1\n    if v.n==8 then\n        local gap=id==50196 and 9 or 38\n        for j=1,4 do\n            if v.south[j]+v.north[j]>gap then\n                local tx=12*j-30\n                if id==50194 then s.walls=v end\n                -- Short preview only on wall creation. Do not bait the wind into the open.\n                s.go(tx,30,-720,id==50196 and ms or 5300)\n                return\n            end\n        end\n    end\nelseif id==50198 then\n    local v=s.walls\n    s.hide()\n    if not v or now-v.at>12500 then return end\n    -- A recess flanked on BOTH sides stops either wind. Never guess its direction.\n    local score,tx,tz=math.huge\n    for side=-1,1,2 do\n        local r=side==-1 and v.north or v.south\n        for j=2,3 do\n            local edge=math.max(r[j-1],r[j+1])\n            if r[j]-edge>4 then\n                local a,b=12*j-30,-720+side*(r[j]+edge)/2\n                local cost=(a-m.x)^2+(b-m.z)^2\n                if cost<score then score,tx,tz=cost,a,b end\n            end\n        end\n    end\n    if tx then s.go(tx,30,tz,ms+10800) end\nelseif id==50200 then\n    s.hide()\n    if s.fire then s.fire.clear() end\n    local v={at=now,links={},blue=K.getCachedDrawer(0x10FFDD41,0x24FFDD41,0x44FFDD41,0xFFFFDD41,2)}\n    s.fire=v\n    local overlay=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\n    function v.clear()\n        if v.ring then Argus.deleteTimedShape(v.ring) v.ring=nil end\n    end\n    function v.link(a,b)\n        for i=1,#v.links do\n            local q=v.links[i]\n            if (q.x-a)^2+(q.z-b)^2<0.7 then return q end\n        end\n    end\n    function v.pad(a,b,life)\n        -- Green is the current donut safe center. Cyan is the *next* pad.\n        -- Never advance the green destination on a tether alone.\n        s.go(a,30,b,life)\n        local q=v.link(a,b)\n        if not q then v.clear() return end\n        if not v.ring or not v.blue:updateTimedCircle(v.ring,TimeSince(v.born)+life,q.nx,30,q.nz,1.5,0,false,true,overlay) then\n            v.born=Now()\n            v.ring=v.blue:addTimedCircle(life,q.nx,30,q.nz,1.5,0,false,true,overlay)\n        end\n    end\n    function v.out(a,b,life)\n        v.clear()\n        local u,w=-a,-720-b\n        local r=math.sqrt(u*u+w*w)\n        if r>0.5 then s.go(a+u*12.5/r,30,b+w*12.5/r,life) end\n    end\nelseif id==50201 or id==50202 then\n    -- Confirm the actual pad on channel. Works even with a missing tether.\n    local v=s.fire\n    if v and now-v.at<41000 then v.pad(x,z,ms+140)\n    else s.go(x,30,z,ms+140) end\nelseif id==50203 then\n    -- Argus already shows the Blizzard disk.\n    if s.fire then s.fire.out(x,z,ms) s.fire=nil\n    else\n        local a,b=-x,-720-z\n        local len=math.sqrt(a*a+b*b)\n        if len>0.5 then s.go(x+a*12.5/len,30,z+b*12.5/len,ms) end\n    end\nelseif id==50186 then\n    -- Proximity source only. Its full range is not a lethal radius.\n    aoe:addTimedCircle(ms,x,30,z,1.25,0,false,true)\nelseif id>=50188 and id<=50191 then\n    local v=s.rubble\n    if not v or now-v.at>10000 then v={at=now,hits={},n=0} s.rubble=v end\n    local w=({[50188]=8,[50189]=12,[50190]=3,[50191]=5})[id]\n    local l=id==50190 and 25 or id==50191 and 35 or 0\n    v.n=v.n+1\n    v.hits[v.n]={x=x,z=z,w=w,l=l,u=math.sin(h),v=math.cos(h),ends=now+ms}\nend\n\nif id>=50188 and id<=50191 then\n    local v=s.rubble\n    -- Recheck only as each staggered helper appears. Keep a safe spot locked.\n    local function clear(a,b,pad)\n        for j=v.n,1,-1 do\n            local q=v.hits[j]\n            if now>=q.ends then break end\n            local dx,dz=a-q.x,b-q.z\n            if q.l==0 then\n                if dx*dx+dz*dz<(q.w+pad)^2 then return false end\n            else\n                local d=dx*q.u+dz*q.v\n                if d>=-pad and d<=q.l+pad and math.abs(dx*q.v-dz*q.u)<q.w+pad then return false end\n            end\n        end\n        return true\n    end\n    if v.tx and clear(v.tx,v.tz,1.15) then s.go(v.tx,30,v.tz,ms) return end\n    for _,pad in ipairs({1.6,0.9}) do\n        for r=0,30,1 do\n            for j=0,31 do\n                local a,b=m.x+r*math.sin(j*math.pi/16),m.z+r*math.cos(j*math.pi/16)\n                if math.abs(a)<22 and math.abs(b+720)<22 and clear(a,b,pad) then\n                    v.tx,v.tz=a,b\n                    s.go(a,30,b,ms)\n                    return\n                end\n                if r==0 then break end\n            end\n        end\n    end\n    s.hide()\nend",
						conditions = 
						{
							
							{
								"fe5f35f8-69c5-d4d3-9ae2-5a8512770e85",
								true,
							},
							
							{
								"36265ad7-284e-c507-8568-8d284fc3a334",
								true,
							},
						},
						name = "Mark the open column and sheltered pocket",
						uuid = "90ad421c-eff6-aad2-934b-9283a4e95d42",
						version = 2.2,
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
							1368,
						},
						name = "Windurst",
						uuid = "fe5f35f8-69c5-d4d3-9ae2-5a8512770e85",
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
						name = "Mechanic IDs",
						spellIDList = 
						{
							50214,
							50204,
							50185,
							50208,
							50194,
							50196,
							50198,
							50200,
							50201,
							50202,
							50203,
							50186,
							50188,
							50189,
							50190,
							50191,
							50211,
						},
						uuid = "36265ad7-284e-c507-8568-8d284fc3a334",
						version = 5,
					},
				},
			},
			eventType = 3,
			name = "[Windurst] Shantotto - Quake, wind, blizzard and rubble",
			uuid = "dc84fc94-29bb-4dca-b880-879eb1f45600",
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
						actionLua = "self.used=true\nlocal K=TensorCore\nlocal s=data.kaptinWind1368\nlocal id=eventArgs.newTetherID\nif not s or eventArgs.sourceEntityContentID~=108 or eventArgs.newTargetContentID~=108 then return end\nlocal src=K.mGetEntity(eventArgs.sourceEntityID)\nlocal a=src and src.pos\nif not a or math.abs(a.y-30)>2 or math.abs(a.x)>27 or math.abs(a.z+720)>31 then return end\nif id==382 then\n    -- Early warning only. The 50184 Argus disk takes over after a second.\n    s.danger:addTimedCircle(870,a.x,30,a.z,6)\n    return\nend\nif id~=383 and id~=384 then return end\nlocal v=s.fire\nif not v or Now()-v.at>16500 then return end\nlocal dest=K.mGetEntity(eventArgs.newTargetID)\nlocal b=dest and dest.pos\nif not b or math.abs(b.x)>24 or math.abs(b.z+720)>29 then return end\nlocal dx,dz=a.x-b.x,a.z-b.z\nif math.abs(dx*dx+dz*dz-156.25)>3 then return end\nif v.link(a.x,a.z) then return end\nv.links[#v.links+1]={x=a.x,z=a.z,nx=b.x,nz=b.z,last=id==383}\n-- The first pad is confirmed by the long cast later. Both real chains\n-- begin with 384. A lone terminal tether cannot identify the first pad.\nif #v.links==1 and id==384 and TimeSince(v.at)<8450 then v.pad(a.x,a.z,6400) end",
						conditions = 
						{
							
							{
								"a50f03f1-f830-1703-ad74-4b62381a828f",
								true,
							},
							
							{
								"12688fa1-b781-c685-bf87-e148bb256e83",
								true,
							},
							
							{
								"33c56250-5545-2ea1-b05f-9f215d32b504",
								true,
							},
						},
						name = "Map linked fire pads and meteor drops",
						uuid = "5c32c729-db04-e9f8-ad68-a30ba59e2056",
						version = 2.2,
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
							1368,
						},
						name = "Windurst",
						uuid = "a50f03f1-f830-1703-ad74-4b62381a828f",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgType = 5,
						eventIntValue = 382,
						name = "Event 382",
						uuid = "12688fa1-b781-c685-bf87-e148bb256e83",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						comparator = 2,
						dequeueIfLuaFalse = true,
						eventArgType = 5,
						eventIntValue = 384,
						name = "Event 384",
						uuid = "33c56250-5545-2ea1-b05f-9f215d32b504",
						version = 5,
					},
				},
			},
			eventType = 15,
			name = "[Windurst] Shantotto - Doorway order and meteors",
			uuid = "1f30b52f-6343-154a-ae5d-659e069391c3",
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
						actionLua = "self.used=true\nlocal s=data.kaptinWind1368\nlocal v=s and s.fire\nif not v or Now()-v.at>40000 then return end\nlocal e=TensorCore.mGetEntity(eventArgs.entityID)\nlocal p=e and e.pos\nif not p then return end\n-- Each helper stays on the current pad until after its cast resolves.\nlocal q=v.link(p.x,p.z)\nif q then\n    v.pad(q.nx,q.nz,3340)\n    return\nend\nfor i=1,#v.links do\n    local edge=v.links[i]\n    if edge.last and (edge.nx-p.x)^2+(edge.nz-p.z)^2<0.7 then\n        v.out(p.x,p.z,3400)\n        return\n    end\nend\n-- Missing intermediate link. Wait for 50202 instead of sending the player out.\nv.clear()\ns.hide()",
						conditions = 
						{
							
							{
								"a13215ee-a8a5-d92c-896e-c8c8c8e87f53",
								true,
							},
							
							{
								"0a20416c-1d78-5777-b74f-090997abd9b8",
								true,
							},
						},
						name = "Step to next pad after impact",
						uuid = "785c9a40-6eb0-7fc0-a78a-1433d5e6aa76",
						version = 2.2,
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
							1368,
						},
						name = "Windurst",
						uuid = "a13215ee-a8a5-d92c-896e-c8c8c8e87f53",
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
						name = "Mechanic IDs",
						spellIDList = 
						{
							50201,
							50202,
						},
						uuid = "0a20416c-1d78-5777-b74f-090997abd9b8",
						version = 5,
					},
				},
			},
			eventType = 2,
			name = "[Windurst] Shantotto - Follow the fire jumps",
			uuid = "5da04433-25f9-50de-8fe1-f62baef9ae1b",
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
						actionLua = "self.used=true\nlocal K=TensorCore\nlocal s=data.kaptinWind1368\nif not s then\n    s={red=K.getCachedDrawer(0xFF0000FF,0xFF0000FF,0xFF0000FF,0xFFFFFFFF,2),\n       green=K.getCachedDrawer(0x6040FF40,0x8040FF40,0x9040FF40,0xFF40FF40,2),\n       danger=K.getMoogleDrawer()}\n    data.kaptinWind1368=s\n    local function clearArrow()\n        if s.arrow then Argus.deleteTimedShape(s.arrow) s.arrow=nil end\n    end\n    function s.hide()\n        clearArrow()\n        if s.dot then Argus.deleteTimedShape(s.dot) s.dot=nil end\n        s.tip=nil\n    end\n    -- Fixed destination. Leave just a dot for a player already on it.\n    function s.go(x,y,z,ms)\n        if ms<60 then return end\n        local me=K.mGetPlayer()\n        if not me or me.alive==false or not me.pos or math.abs(me.pos.y-y)>6 then s.hide() return end\n        local tip={x=x,y=y,z=z}\n        local u,v=x-me.pos.x,z-me.pos.z\n        local r=math.sqrt(u*u+v*v)\n        local f=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\n        ms=math.ceil(ms)\n        if r<0.92 then\n            clearArrow()\n        else\n            local length=math.min(7,r)\n            local base={x=x-u*length/r,y=y,z=z-v*length/r}\n            local h=K.getHeadingToTarget(base,tip)\n            local head=math.min(2.15,length*0.52)\n            local w=math.min(0.74,head*0.46)\n            -- Timeouts on updates are measured from each shape's creation.\n            if not s.arrow or not s.red:updateTimedArrow(s.arrow,ms+TimeSince(s.arrowAt),base.x,y,base.z,h,length-head,w,head,head*1.14,0,false,f) then\n                s.arrowAt=Now()\n                s.arrow=s.red:addTimedArrow(ms,base.x,y,base.z,h,length-head,w,head,head*1.14,0,false,f)\n            end\n        end\n        if not s.dot or not s.green:updateTimedCircle(s.dot,ms+TimeSince(s.dotAt),x,y,z,0.92,0,false,true,f) then\n            s.dotAt=Now()\n            s.dot=s.green:addTimedCircle(ms,x,y,z,0.92,0,false,true,f)\n        end\n        s.tip=tip\n    end\nend\nlocal id,now=eventArgs.spellID,Now()\nlocal me=K.mGetPlayer()\nif not me or not me.pos then return end\nlocal m=me.pos\nlocal aoe=s.danger\nif not s.preview then s.preview=K.getCachedDrawer(0,0,0,0xBB38CBFF,1.6) end\nlocal e=K.mGetEntity(eventArgs.entityID)\nlocal p=e and e.pos\nlocal ms=math.floor(eventArgs.channelTimeMax*1000+270)\nif eventArgs.entityContentID~=14529 and eventArgs.entityContentID~=14530 then return end\n-- Replace only the Alexander omens this pack draws. Never overwrite user entries.\n-- Normal combat end, wipe, zone change and boss death release the owned entries.\nif not s.alexOmen and MoogleTelegraphs and MoogleTelegraphs.Settings then\n    local block=MoogleTelegraphs.Settings.aoeIDUserBlacklist\n    if block then\n        s.alexOmen=true\n        for _,n in ipairs({50130,50131,50132,50133,50134,50135,50136,50137,50138,50143,50146,50147,50150,50152,50156,50158,50160,50163,50165,50169,50219,50478,50849}) do\n            if block[n]==nil then block[n]={label=\"Windurst • Alexander \"..n,source=\"KaptinCasual1368\"} end\n        end\n    end\nend\nif not s.openRuling then\n    function s.openRuling(t)\n        local a=s.ruling\n        if not a or a.open or t>=a.ends then return end\n        local q=s.electric\n        if q and not q.done and t-q.at<12400 then return end\n        local g=s.grid\n        if g and g.n==25 and (g.count or 0)<25 and t-g.at<16900 then return end\n        a.open=true\n        if a.mark then Argus.deleteTimedShape(a.mark) end\n        a.mark=s.danger:addTimedCone(a.ends-t,0,-450,360,50,math.pi,a.h1,0,false,true)\n        s.go(a.firstX,-450,a.firstZ,a.ends-t+90)\n    end\n    function s.drawBoard(b,w,t)\n        local ms=(w==1 and b.first or b.second)-t\n        if ms<=0 then return end\n        local a=b[w]\n        b.marks={}\n        for col in pairs(a.x) do\n            local tag=s.danger:addTimedRect(ms,col*10,-450,330,60,10,0,0,false,true)\n            if tag then b.marks[#b.marks+1]=tag end\n        end\n        for row in pairs(a.z) do\n            local tag=s.danger:addTimedRect(ms,-30,-450,360+row*10,60,10,math.pi/2,0,false,true)\n            if tag then b.marks[#b.marks+1]=tag end\n        end\n    end\nend\nif id==50158 then\n    local t=eventArgs.targetID\n    if t and t>0 and t~=eventArgs.entityID then\n        s.green:addTimedCircleOnEnt(ms+3250,t,6,0,false,true)\n    end\n    return\nelseif id==50163 then\n    local t=eventArgs.targetID\n    if t and t>0 and t~=eventArgs.entityID and eventArgs.targetContentID==0 then\n        local paint=t==me.id and K.getCachedDrawer(0x2030CBFF,0x3530CBFF,0x7530CBFF,0xFF30CBFF,3) or aoe\n        paint:addTimedCircleOnEnt(ms,t,6,0,false,true)\n    end\n    return\nelseif id==50160 then\n    local t=eventArgs.targetID\n    if t and t>0 and t~=eventArgs.entityID then\n        s.beamTarget=t\n        s.bolt=aoe:addTimedRectOnEnt(ms+110,eventArgs.entityID,60,6,t,0,true,false,true)\n    end\n    return\nend\nif not p or math.abs(p.x)>32 or math.abs(p.z-360)>32 then return end\nlocal x,z,h=p.x,p.z,p.h\nif id==50124 or id==50125 then\n    s.spin=nil s.tiles=nil s.ringAt=nil s.hide()\nelseif id==50130 then\n    if s.firstFan then Argus.deleteTimedShape(s.firstFan) s.firstFan=nil end\n    if data.kapAlexFan then Argus.deleteTimedShape(data.kapAlexFan) data.kapAlexFan=nil end\n    aoe:addTimedCone(ms,0,-450,360,45,math.pi/2,K.convertHeading(h),0,false,true)\nelseif id==50131 or id==50136 then\n    s.innerFirst=id==50131\n    s.ringAt=now\n    s.preview:addTimedDonut(ms,0,-450,360,10,23,0,false,true)\n    if id==50131 then\n        aoe:addTimedCircle(ms,0,-450,360,10,0,false,true)\n        s.preview:addTimedDonut(ms,0,-450,360,23,36,0,false,true)\n    else\n        aoe:addTimedDonut(ms,0,-450,360,23,36,0,false,true)\n        s.preview:addTimedCircle(ms,0,-450,360,10,0,false,true)\n    end\nelseif id==50137 or id==50138 then\n    -- Alternating checkerboards are formed by full rows AND columns.\n    local b=s.tiles\n    if not b or now-b.at>1800 then\n        b={at=now,n=0,wave=1,first=now+3500,second=now+5500,\n           [1]={x={},z={}},[2]={x={},z={}}} s.tiles=b\n    end\n    local r=b[id-50136]\n    local row=math.abs(math.sin(h))>0.9\n    local list=row and r.z or r.x\n    local q=math.floor((row and z-360 or x)/10+0.5)\n    if math.abs(q)>2 or list[q] then return end\n    list[q]=true b.n=b.n+1\n    if b.n==10 then\n        s.drawBoard(b,1,now)\n        for col in pairs(b[2].x) do s.preview:addTimedRect(3430,col*10,-450,330,60,10,0,0,false,true) end\n        for row in pairs(b[2].z) do s.preview:addTimedRect(3430,-30,-450,360+row*10,60,10,math.pi/2,0,false,true) end\n        if s.spin and s.spin.grid then s.pickTile(now) end\n    end\nelseif id==50146 then\n    local u,v=math.sin(h),math.cos(h)\n    -- Stay 4y from the dividing line and cross on the actual first hit.\n    local side=math.max(-12,math.min(12,m.x*v-(m.z-360)*u))\n    local bx,bz=side*v,360-side*u\n    s.ruling={at=now,ends=now+ms,firstX=bx-4*u,firstZ=bz-4*v,x=bx+4*u,z=bz+4*v,\n              h1=K.convertHeading(h),h=K.convertHeading(h+math.pi)}\n    s.openRuling(now)\n    local edge=K.getCachedDrawer(0,0,0,0xBB38CBFF,1.6)\n    edge:addTimedCone(ms,0,-450,360,50,math.pi,s.ruling.h,0,false,true)\n    if not s.ruling.open then\n        s.ruling.mark=s.preview:addTimedCone(ms,0,-450,360,50,math.pi,s.ruling.h1,0,false,true)\n    end\nelseif id==50140 then\n    s.grid={at=now,tiles={},n=0}\nelseif id==50143 then\n    local q=s.spear\n    if not q or now-q.at>1200 then q={at=now,n=0} s.spear=q end\n    if q[eventArgs.entityID] or q.n>=4 then return end\n    local dx,dz=math.sin(h),math.cos(h)\n    if math.abs(math.abs(dx)-0.707)>0.04 or math.abs(math.abs(dz)-0.707)>0.04 then return end\n    local ax,az=dx>0 and 1 or -1,dz>0 and 1 or -1\n    q[eventArgs.entityID]=true q.n=q.n+1\n    q[q.n]={x=x,z=z,ax=ax,az=az}\n    -- Right triangle with two 25y legs. Mark all three edges and shade the danger side.\n    local tx,tz=x+25*ax,z+25*az\n    local edge=K.getCachedDrawer(0xA00067FF,0xA00067FF,0xCB0067FF,0xFF0067FF,2)\n    edge:addTimedLine(ms,x,-450,z,tx,-450,z,2.5,2.5,0)\n    edge:addTimedLine(ms,x,-450,z,x,-450,tz,2.5,2.5,0)\n    edge:addTimedLine(ms,tx,-450,z,x,-450,tz,2.5,2.5,0)\n    -- A tapered tip spanning the hypotenuse, pointed at the origin.\n    aoe:addTimedArrow(ms,(tx+x)/2,-450,(tz+z)/2,K.convertHeading(h+math.pi),0.01,0.01,25/math.sqrt(2),25*math.sqrt(2))\n    if q.n==4 then\n        local score,bx,bz=math.huge\n        for a=-21,21,3 do for b=339,381,3 do\n            local ok=true\n            for i=1,4 do\n                local v=q[i]\n                local u,w=(a-v.x)*v.ax,(b-v.z)*v.az\n                if u> -3 and w> -3 and u+w<29.25 then ok=false break end\n            end\n            local cost=(a-m.x)^2+(b-m.z)^2+0.12*(a*a+(b-360)^2)\n            if ok and cost<score then score,bx,bz=cost,a,b end\n        end end\n        if bx then s.go(bx,-450,bz,ms) end\n    end\nelseif id==50219 then\n    aoe:addTimedCircle(ms,x,-450,z,3,0,false,true)\nelseif id==50686 then\n    -- Do not switch to the other casting generator before its buff arrives.\n    s.shield=s.shield or {}\n    s.shield[eventArgs.entityID]=now+ms+1200\n    K.getCachedDrawer(0x202525FF,0x302525FF,0x602525FF,0xFF4040FF,2):addTimedCircleOnEnt(ms+1200,eventArgs.entityID,2,0,false,true)\nelseif id==50169 or id==50152 then\n    local q=s.shocks\n    if not q or now-q.at>1800 then q={at=now,ends=now+ms,items={}} s.shocks=q end\n    local v={x=x,z=z,ring=id==50169}\n    q.items[eventArgs.entityID]=v\n    if v.ring then\n        v.mark=aoe:addTimedDonut(ms,x,-450,z,7,18,0,false,true)\n        v.center=s.green:addTimedCircle(ms,x,-450,z,2.1,0,false,true)\n        local cost=(m.x-x)^2+(m.z-z)^2\n        if not q.cost or cost<q.cost then\n            q.cost=cost q.pick=eventArgs.entityID\n            s.go(x,-450,z,ms)\n        end\n    else v.mark=aoe:addTimedCircle(ms,x,-450,z,7,0,false,true) end\nelseif id==50156 then\n    local q=s.electric\n    if not q or now-q.at>13000 or not q.ids[eventArgs.entityID] or\n        (q.ids[eventArgs.entityID]==1 and not q.shapes) or\n        (q.ids[eventArgs.entityID]==2 and not q.swapped) then\n        aoe:addTimedCircle(ms,x,-450,z,18,0,false,true)\n    end\nend\nif not s.pickTile then\n    function s.pickTile(t)\n        local b,r=s.tiles,s.spin\n        if not b or b.n~=10 or not r or t-b.at>5600 or t-r.at>14200 then return end\n        local a=b[b.wave]\n        if not a then return end\n        local endAt=b.wave==1 and b.first or b.second\n        local life=endAt-t\n        if life<50 then return end\n        local player=K.mGetPlayer()\n        if not player or not player.pos then return end\n        local p0=player.pos\n        local score,tx,tz=math.huge\n        -- A 5y step crosses one row and one column. Reject any cell the\n        -- rotating cone sweeps before the next grid hit.\n        local start=r.firstHit or r.at+2040\n        local k0=math.max(0,math.floor((t-start)/670))\n        local k1=math.min(17,math.ceil((endAt-start)/660))\n        local function valid(wave,x,z,lo,hi)\n            if wave.x[math.floor(x/10+0.5)] or wave.z[math.floor(z/10+0.5)] then return false end\n            local rad=math.sqrt(x*x+z*z)\n            for k=lo,hi do\n                local h1=r.h+r.dir*k*math.pi/9\n                if x*math.sin(h1)+z*math.cos(h1)>0.57*rad then return false end\n            end\n            return true\n        end\n        -- Solve both boards together, including the 5y x 5y diagonal cross.\n        -- Reserve a reachable return tile. Never choose a different side mid-cross.\n        if b.wave==2 then\n            if b.nextX then s.go(b.nextX,-450,b.nextZ,life+120) else s.hide() end\n            return\n        end\n        local bx,bz\n        local k2=math.min(17,math.ceil((b.second-start)/660))\n        for x=-17.5,17.5,5 do\n            for z=-17.5,17.5,5 do\n                if valid(a,x,z,k0,k1) then\n                    for u=-5,5,10 do\n                        for v=-5,5,10 do\n                            local xx,zz=x+u,z+v\n                            if valid(b[2],xx,zz,math.max(0,k1-1),k2) then\n                                local cross=true\n                                for j=0,4 do\n                                    local h=r.h+r.dir*(k1-0.7+j*0.52)*math.pi/9\n                                    local px,pz=x+u*j/4,z+v*j/4\n                                    if px*math.sin(h)+pz*math.cos(h)>0.57*math.sqrt(px*px+pz*pz) then cross=false break end\n                                end\n                                local cost=(x-p0.x)^2+(360+z-p0.z)^2+0.15*(x*x+z*z+xx*xx+zz*zz)\n                                if cross and cost<score then score,tx,tz,bx,bz=cost,x,360+z,xx,360+zz end\n                            end\n                        end\n                    end\n                end\n            end\n        end\n        if tx then\n            b.tx,b.tz,b.nextX,b.nextZ=tx,tz,bx,bz\n            s.go(tx,-450,tz,life+120)\n        else s.hide() end\n    end\nend",
						conditions = 
						{
							
							{
								"0b1d7e60-f868-7ce0-b076-18c70c645a65",
								true,
							},
							
							{
								"4533d918-e231-91e6-a9d9-c65ed765f47e",
								true,
							},
						},
						name = "Track attack geometry and stage the dodges",
						uuid = "2ef2f4ec-3c02-fcff-b871-b4a5dad2b9c5",
						version = 2.2,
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
							1368,
						},
						name = "Windurst",
						uuid = "0b1d7e60-f868-7ce0-b076-18c70c645a65",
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
						name = "Mechanic IDs",
						spellIDList = 
						{
							50124,
							50125,
							50131,
							50136,
							50137,
							50138,
							50140,
							50143,
							50146,
							50158,
							50169,
							50686,
							50130,
							50152,
							50156,
							50160,
							50163,
							50219,
							50161,
						},
						uuid = "4533d918-e231-91e6-a9d9-c65ed765f47e",
						version = 5,
					},
				},
			},
			eventType = 3,
			name = "[Windurst] Alexander - Divine Arrow, ruling, spear and adds",
			uuid = "96e26e3f-f308-b200-86a1-7d2290787ab4",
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
						actionLua = "self.used=true\nlocal K=TensorCore\nlocal s=data.kaptinWind1368\nif not s or eventArgs.entityContentID~=(eventArgs.spellID==50156 and 14530 or 14529) then return end\nlocal id,now=eventArgs.spellID,Now()\nif id==50160 then\n    if s.bolt then Argus.deleteTimedShape(s.bolt) s.bolt=nil end\n    local v=s.beamTarget and K.mGetEntity(s.beamTarget)\n    if v and v.pos then\n        s.danger:addTimedRect(620,0,-450,360,60,6,K.getHeadingToTarget({x=0,y=-450,z=360},v.pos),0,false,true)\n    end\nelseif id==50146 then\n    local q=s.ruling\n    if q and now-q.at<=8200 then\n        if q.mark then Argus.deleteTimedShape(q.mark) end\n        s.danger:addTimedCone(2980,0,-450,360,50,math.pi,q.h,0,false,true)\n        s.go(q.x,-450,q.z,2990) s.ruling=nil\n    end\nelseif id==50141 then\n    local g=s.grid\n    if not g or now-g.at>18500 then return end\n    local e=K.mGetEntity(eventArgs.entityID)\n    local me=K.mGetPlayer()\n    if not e or not e.pos or not me or not me.pos then return end\n    g.count=(g.count or 0)+1\n    if g.pulses then\n        local idx=20+5*math.floor((e.pos.x+25)/10)+math.floor((e.pos.z-335)/10)\n        local cell=g.pulses[idx]\n        if cell and cell.mark then Argus.deleteTimedShape(cell.mark) end\n        g.pulses[idx]=nil\n        for _,c in pairs(g.pulses) do\n            local left=c.at-now\n            if not c.mark and left>0 and left<=1630 then\n                if c.preview then Argus.deleteTimedShape(c.preview) end\n                c.mark=s.danger:addTimedRect(left,c.x,-450,c.z-5,10,10,0,0,false,true)\n            end\n        end\n    end\n    if g.count>=25 then s.grid=nil s.openRuling(now) return end\n    if not g.tx or g.crossed then return end\n    -- If someone has sidestepped down the safe strip, cross at their feet.\n    -- Only a resolved middle-row hit can open the corresponding lane.\n    local row=g.tx==0\n    local function coords(p)\n        if row then return p.x,p.z-360 end\n        return p.z-360,p.x\n    end\n    local hit,depth=coords(e.pos)\n    if math.abs(depth)<=1 and math.abs(hit)<21 then\n        g.cleared=g.cleared or {}\n        g.cleared[math.floor(hit/10+0.5)*10]=true\n    end\n    local along,side=coords(me.pos)\n    local lane=math.floor(along/10+0.5)*10\n    if not g.cleared or not g.cleared[lane] then return end\n    local cross=side<0 and -2.5 or 2.5\n    local aim=lane+math.max(-2.5,math.min(2.5,along-lane))\n    aim=math.max(-17.5,math.min(17.5,aim))\n    s.go(row and aim or cross,-450,360+(row and cross or aim),2800)\n    g.crossed=true\nelseif id>=50126 and id<=50129 then\n    local dir=(id==50126 or id==50128) and -1 or 1\n    local h=eventArgs.heading\n    local r={h=h,at=now,dir=dir,grid=id>=50128,step=0}\n    s.spin=r\n    if r.grid then s.pickTile(now)\n    else\n        local a=h-dir*math.rad(68)\n        s.go(6*math.sin(a),-450,360+6*math.cos(a),6200)\n    end\nelseif id==50130 or id==50478 then\n    local r=s.spin\n    if not r or now-r.at>14000 then return end\n    local h=eventArgs.heading\n    if id==50130 then r.firstHit=now r.h=h end\n    local d=(r.dir*(h-r.h)+0.04)%(math.pi*2)\n    local step=math.floor(d*9/math.pi+0.5)\n    if step>17 or step<r.step then return end\n    r.step=step\n    if step<17 then\n        local nextH=K.convertHeading(h+r.dir*math.pi/9)\n        if r.mark then Argus.deleteTimedShape(r.mark) end\n        r.mark=s.danger:addTimedCone(690,0,-450,360,45,math.pi/2,nextH,0,false,true)\n    end\n    if r.grid then return end\n    if not s.ringAt or math.abs(s.ringAt-r.at)>850 then return end\n    if step>=6 and not r.across then\n        r.across=true\n        local a=r.h+r.dir*math.rad(41)\n        local range=s.innerFirst and 12 or 6\n        s.go(range*math.sin(a),-450,360+range*math.cos(a),s.innerFirst and 4200 or 5900)\n    end\nelseif id>=50131 and id<=50136 then\n    if id==50131 or id==50136 then\n        s.danger:addTimedDonut(1970,0,-450,360,10,23,0,false,true)\n    elseif id==50132 then\n        s.danger:addTimedDonut(1970,0,-450,360,23,36,0,false,true)\n    elseif id==50135 then\n        s.danger:addTimedCircle(1970,0,-450,360,10,0,false,true)\n    end\n    local r=s.spin\n    if not r or r.grid or now-r.at>14200 then return end\n    if id==50131 or id==50135 then\n        -- Inner first: move in after the point-blank. Outer first: move out after the middle ring.\n        local a=r.h+r.dir*math.rad(95)\n        local range=id==50131 and 6 or 12\n        s.go(range*math.sin(a),-450,360+range*math.cos(a),id==50131 and 4020 or 2020)\n    end\nelseif id==50137 or id==50138 then\n    local b=s.tiles\n    if not b or now-b.at>5900 then return end\n    if id==50137 and b.wave==1 then\n        for _,tag in ipairs(b.marks or {}) do Argus.deleteTimedShape(tag) end\n        b.wave=2 s.drawBoard(b,2,now) s.pickTile(now)\n    elseif id==50138 and b.wave==2 then\n        b.wave=3 s.hide()\n    end\nelseif id==50156 then\n    local q=s.electric\n    if not q or now-q.at>13800 or q.done then return end\n    local wave=q.ids[eventArgs.entityID]\n    if wave==1 and not q.swapped then\n        q.swapped=true\n        for _,tag in ipairs(q.shapes or {}) do Argus.deleteTimedShape(tag) end\n        for _,v in ipairs(q.later) do\n            if v.preview then Argus.deleteTimedShape(v.preview) end\n            s.danger:addTimedCircle(3110,v.x,-450,v.z,18,0,false,true)\n        end\n        if q.nextX then s.go(q.nextX,-450,q.nextZ,3190) else s.hide() end\n    elseif wave==2 and q.swapped then\n        q.done=true s.hide() s.openRuling(now)\n    end\nend",
						conditions = 
						{
							
							{
								"d5f27244-54fc-b51f-8520-917ee3637b26",
								true,
							},
							
							{
								"ceba84be-8b52-95c8-9f62-3b6dc4091a04",
								true,
							},
						},
						name = "Advance arrow on the resolved hit",
						uuid = "ba06a609-57ba-8f37-aff6-838c824ca405",
						version = 2.2,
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
							1368,
						},
						name = "Windurst",
						uuid = "d5f27244-54fc-b51f-8520-917ee3637b26",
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
						name = "Mechanic IDs",
						spellIDList = 
						{
							50126,
							50127,
							50128,
							50129,
							50130,
							50478,
							50131,
							50132,
							50133,
							50134,
							50135,
							50136,
							50137,
							50138,
							50141,
							50146,
							50156,
							50160,
						},
						uuid = "ceba84be-8b52-95c8-9f62-3b6dc4091a04",
						version = 5,
					},
				},
			},
			eventType = 2,
			name = "[Windurst] Alexander - Rotate and cross after impact",
			uuid = "5eab60f7-15cd-f08b-884c-f4f08a97be03",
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
						actionLua = "self.used=true\nlocal s=data.kaptinWind1368\nlocal g=s and s.grid\nlocal idx=eventArgs.a1\nif not g or Now()-g.at>11500 or idx<20 or idx>44 or eventArgs.a2~=1 or eventArgs.a3~=2 then return end\nif g.tiles[idx] then return end\ng.tiles[idx]=true g.n=g.n+1\nlocal x,z=-20+10*math.floor((idx-20)/5),340+10*((idx-20)%5)\n-- First three stripes, then draw the return one tile at a time after the\n-- corresponding middle hit. Never fill all 25 tiles simultaneously.\ng.pulses=g.pulses or {}\nlocal hit={x=x,z=z,at=Now()+8110}\ng.pulses[idx]=hit\nif g.n<=15 then\n    hit.mark=s.danger:addTimedRect(8110,x,-450,z-5,10,10,0,0,false,true)\nelse\n    hit.preview=s.preview:addTimedRect(8110,x,-450,z-5,10,10,0,0,false,true)\nend\nif g.n~=3 then return end\n-- Map 20 + 5*column + row, 0-based. The first three slabs always\n-- cover the outer and central lanes.\nlocal mask=0\nfor i in pairs(g.tiles) do\n    if i~=20 and i~=22 and i~=24 and i~=30 and i~=34 and i~=40 and i~=42 and i~=44 then return end\n    mask=mask+2^(i-20)\nend\nlocal sameZ=mask==1+2^10+2^20 or mask==2^4+2^14+2^24\nlocal sameX=mask==1+2^2+2^4 or mask==2^20+2^22+2^24\nif not sameX and not sameZ then return end\nlocal me=TensorCore.mGetPlayer()\nif not me or not me.pos then return end\nlocal x,z=me.pos.x,me.pos.z-360\nlocal sign=((sameZ and x or z)<0) and -1 or 1\n-- Avoid running along the strip just to reach its exact midpoint. Leave the\n-- last outer edge clear, where the return wave comes back almost immediately.\nlocal along=sameZ and z or x\nlocal lane=math.max(-10,math.min(10,math.floor(along/10+0.5)*10))\nlocal aim=lane+math.max(-2.5,math.min(2.5,along-lane))\ng.tx,g.tz=sameZ and 2.5*sign or 0,360+(sameZ and 0 or 2.5*sign)\nlocal a,b=sameZ and 7.5*sign or aim,360+(sameZ and aim or 7.5*sign)\ns.go(a,-450,b,9120)\n-- The nearest resolved 50141 slab triggers the cross.",
						conditions = 
						{
							
							{
								"2b62d1d1-48e4-b7ed-9d12-33bf843f86a5",
								true,
							},
							
							{
								"4e80e6b3-1ba5-8236-aaec-f963dd698c6d",
								true,
							},
							
							{
								"b741fb81-9c3b-4d67-9f6e-f302129fa14f",
								true,
							},
							
							{
								"e0c1c9cb-0a1f-0bef-b2c6-4ded67b28ed8",
								true,
							},
							
							{
								"12371099-f2e3-f096-a4c6-d82dd1623999",
								true,
							},
						},
						name = "Find the first open row or column",
						uuid = "993ffdda-5952-8a82-836d-4754693af901",
						version = 2.2,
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
							1368,
						},
						name = "Windurst",
						uuid = "2b62d1d1-48e4-b7ed-9d12-33bf843f86a5",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventIntValue = 20,
						name = "Event 20",
						uuid = "4e80e6b3-1ba5-8236-aaec-f963dd698c6d",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						comparator = 2,
						dequeueIfLuaFalse = true,
						eventIntValue = 44,
						name = "Event 44",
						uuid = "b741fb81-9c3b-4d67-9f6e-f302129fa14f",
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
						eventIntValue = 1,
						name = "Event 1",
						uuid = "e0c1c9cb-0a1f-0bef-b2c6-4ded67b28ed8",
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
						name = "Event 2",
						uuid = "12371099-f2e3-f096-a4c6-d82dd1623999",
						version = 5,
					},
				},
			},
			eventType = 14,
			name = "[Windurst] Alexander - Radiant Sacrament lanes",
			uuid = "c63acc4a-b26f-e93c-bbad-3f5ac0129f72",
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
						actionLua = "self.used=true\nlocal s=data.kaptinWind1368\nif not s or eventArgs.newTetherID~=428 or eventArgs.sourceEntityContentID~=14530 or eventArgs.newTargetContentID~=14529 then return end\nlocal e=TensorCore.mGetEntity(eventArgs.sourceEntityID)\nlocal me=TensorCore.mGetPlayer()\nif not e or not e.pos or not me or not me.pos then return end\nlocal now=Now()\nlocal x,z=e.pos.x,e.pos.z-360\nif math.abs(math.abs(x)-12.5)>1 or math.abs(math.abs(z)-12.5)>1 then return end\nlocal q=s.electric\nif not q or now-q.at>14000 then q={at=now,early={},later={},ids={}} s.electric=q end\nif q.ids[e.id] then return end\nlocal first=now-q.at<1600\nq.ids[e.id]=first and 1 or 2\nlocal list=first and q.early or q.later\nlist[#list+1]={x=x,z=360+z}\nif #list~=2 then return end\nlocal dx,dz=list[1].x+x,list[1].z-360+z\nlocal tx,tz\nif math.abs(dx)<1 and math.abs(dz)<1 then\n    tx,tz=5.75,-5.75*(x*z>0 and 1 or -1)\n    if me.pos.x*tx+(me.pos.z-360)*tz<0 then tx,tz=-tx,-tz end\nelseif math.abs(dx)<1 or math.abs(dz)<1 then\n    tx,tz=-6*dx/25,-6*dz/25\nelse return end\nfor _,v in ipairs(list) do\n    if (v.x-tx)^2+(v.z-360-tz)^2<19^2 then return end\nend\nif first then\n    q.shapes={}\n    for _,v in ipairs(list) do\n        local mark=s.danger:addTimedCircle(9130,v.x,-450,v.z,18,0,false,true)\n        if mark then q.shapes[#q.shapes+1]=mark end\n    end\n    s.go(tx,-450,360+tz,9140)\nelse\n    for _,v in ipairs(list) do\n        v.preview=s.preview:addTimedCircle(math.max(1,q.at+9110-now),v.x,-450,v.z,18,0,false,true)\n    end\n    q.nextX,q.nextZ=tx,360+tz\nend",
						conditions = 
						{
							
							{
								"8049a177-14d8-bd60-8f55-8e1032451993",
								true,
							},
							
							{
								"624be0c9-0f6b-e70d-af39-f6fe8f4328ac",
								true,
							},
						},
						name = "Cross when the first two systems explode",
						uuid = "b6ba6999-5d45-8eb4-9937-25fc31b49c11",
						version = 2.2,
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
							1368,
						},
						name = "Windurst",
						uuid = "8049a177-14d8-bd60-8f55-8e1032451993",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						comparator = 3,
						dequeueIfLuaFalse = true,
						eventArgType = 5,
						eventIntValue = 428,
						name = "Event 428",
						uuid = "624be0c9-0f6b-e70d-af39-f6fe8f4328ac",
						version = 5,
					},
				},
			},
			eventType = 15,
			name = "[Windurst] Alexander - Electrify pairs",
			uuid = "851d178f-7820-6db3-ad6c-ad7e12919da8",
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
						actionLua = "self.used=true\nlocal a=eventArgs\nif a.contentID~=14529 or (a.aoeID~=50165 and a.aoeID~=50150) or a.duration<=0 then return end\nif math.abs(a.x)>27 or math.abs(a.z-360)>27 then return end\nTensorCore.getMoogleDrawer():addTimedCircle(math.floor(a.duration*1000+275),a.x,-450,a.z,a.aoeID==50165 and 6 or 5,0,false,true)",
						conditions = 
						{
							
							{
								"19323c3b-f349-ba24-b83a-9c41d50b3e4f",
								true,
							},
						},
						name = "Use the fixed impact position",
						uuid = "1f7a5291-2eec-1e19-8785-55f02aa25090",
						version = 2.2,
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
							1368,
						},
						name = "Windurst",
						uuid = "19323c3b-f349-ba24-b83a-9c41d50b3e4f",
						version = 5,
					},
				},
			},
			eventType = 18,
			name = "[Windurst] Alexander - Holy II and Holy Flame",
			uuid = "c3965ae2-30e1-ae7c-8a0f-83edc87e1635",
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
						actionLua = "self.used=true\nlocal e=TensorCore.mGetEntity(eventArgs.entityID)\nif not e or not e.pos or (e.pos.x+820)^2+(e.pos.z+820)^2>28^2 then return end\nlocal s=data.kWindProm\nif not s then s={} data.kWindProm=s end\nlocal m=eventArgs.markerID\nif m==689 or m==690 then\n    s.turnAt=Now()\n    s.turn=m==689 and -1 or 1\nelse\n    local p=TensorCore.mGetPlayer()\n    if not p or not p.pos then return end\n    if m==344 or e.id==p.id then\n        local ring=TensorCore.getCachedDrawer(0,0,0,0xFF0099FF,2.5)\n        ring:addTimedCircleOnEnt(5200,eventArgs.entityID,6,0,false,true)\n    end\nend",
						conditions = 
						{
							
							{
								"5b607b8d-1ac7-94a9-9e64-ed9bbed2a706",
								true,
							},
							
							{
								"95460b1e-cac7-fa8a-8b72-8aa2c1b18f19",
								true,
							},
						},
						name = "Mark players and track turns",
						uuid = "2ea6fe36-a9ad-f4e1-8b28-4ef9ba1eba8e",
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
						markerIDList = 
						{
							344,
							466,
							689,
							690,
						},
						name = "Promathia markers",
						uuid = "5b607b8d-1ac7-94a9-9e64-ed9bbed2a706",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1368,
						},
						name = "Windurst",
						uuid = "95460b1e-cac7-fa8a-8b72-8aa2c1b18f19",
						version = 5,
					},
				},
			},
			eventType = 4,
			name = "[Windurst] Promathia - Comet, Meteor and wind direction",
			uuid = "1dfff078-852c-6ee1-af2d-b270c1878941",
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
						actionLua = "self.used=true\nlocal entity=TensorCore.mGetEntity(eventArgs.entityID)\nif not entity or not entity.pos then return end\nlocal s=data.kWindProm\nif not s then s={} data.kWindProm=s end\nif not s.kapOmen and MoogleTelegraphs and MoogleTelegraphs.Settings then\n    local block=MoogleTelegraphs.Settings.aoeIDUserBlacklist\n    if block then\n        s.kapOmen=true\n        for _,n in ipairs({50320,50323,50351,50565}) do\n            if block[n]==nil then block[n]={label=\"Windurst • Promathia \"..n,source=\"KaptinCasual1368\"} end\n        end\n    end\nend\nif not s.refresh then\n    -- Warm filled disks resolve first. Amber outlines mark the following pair.\n    s.hot=TensorCore.getCachedDrawer(0x383242F7,0x483242F7,0x403242F7,0xFF355DFF,2.7)\n    s.next=TensorCore.getCachedDrawer(0x0716C5FF,0x1016C5FF,0x0716C5FF,0xF017C9FF,2.2)\n    s.aoe=TensorCore.getCachedDrawer(0,0,0,0xFF0099FF,2.5)\n    s.soaks=TensorCore.getCachedDrawer(0,0,0,0xFF55FF55,2)\n    s.lj=TensorCore.getCachedDrawer(0xFF0000FF,0xFF0000FF,0xFF0000FF,0xFFFFFFFF,2)\n    s.go=TensorCore.getCachedDrawer(0xAA00FF30,0xEE00FF30,0xFF00FF30,0xFFFFFFFF,1.5)\n    s.flag=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\n    s.shapes={}\n    s.wheel=0\n    s.bastion=0\n    -- Fixed arena origin. All solver coordinates are relative to its centre.\n    function s.hide()\n        if s.arrow then Argus.deleteTimedShape(s.arrow) s.arrow=nil end\n        if s.dot then Argus.deleteTimedShape(s.dot) s.dot=nil end\n    end\n    function s.show(x,z,ttl,reach)\n        local u,v=x-s.px,z-s.pz\n        local r=math.sqrt(u*u+v*v)\n        x,z=x-820,z-820\n        if r<0.65 then\n            if s.arrow then Argus.deleteTimedShape(s.arrow) s.arrow=nil end\n        else\n            local len=math.min(reach or 5,r)\n            local a,b=x-len*u/r,z-len*v/r\n            local h=TensorCore.getHeadingToTarget2(a,-900,b,x,-900,z)\n            local head=math.min(2,len*0.52)\n            if not s.arrow or not s.lj:updateTimedArrow(s.arrow,ttl+TimeSince(s.arrowAt),a,-900,b,h,len-head,head*0.42,head,head*1.14,0,false,s.flag) then\n                s.arrowAt=Now()\n                s.arrow=s.lj:addTimedArrow(ttl,a,-900,b,h,len-head,head*0.42,head,head*1.14,0,false,s.flag)\n            end\n        end\n        if not s.dot or not s.go:updateTimedCircle(s.dot,ttl+TimeSince(s.dotAt),x,-900,z,0.65,0,false,true,s.flag) then\n            s.dotAt=Now()\n            s.dot=s.go:addTimedCircle(ttl,x,-900,z,0.65,0,false,true,s.flag)\n        end\n    end\n    -- Only the chosen alliance gets a destination. The floor is intact until 50344.\n    function s.showPlatform(now)\n        local a=s.split\n        if not a or not a.started or a.drawn or not a.letter or a.stop-now<200 then return end\n        local p=TensorCore.mGetPlayer()\n        if not p or not p.alive or not p.pos or math.abs(p.pos.y+900)>3 then return end\n        s.px,s.pz=p.pos.x+820,p.pos.z+820\n        if s.px*s.px+s.pz*s.pz>29*29 then return end\n        local x,z,label\n        if a.letter==\"A\" then x,z,label=-11.258,-6.5,\"A  -  NORTHWEST\"\n        elseif a.letter==\"B\" then x,z,label=0,13,\"B  -  SOUTH\"\n        elseif a.letter==\"C\" then x,z,label=11.258,-6.5,\"C  -  NORTHEAST\"\n        else return end\n        a.drawn=true\n        s.show(x,z,a.stop-now,30)\n        TensorCore.showRaidWarning(label,1,math.min(4,(a.stop-now)/1000))\n    end\n    function s.insert(id,x,z,h,stop)\n        local j=1\n        while s.shapes[j] and s.shapes[j].stop>s.now do j=j+1 end\n        local o=s.shapes[j]\n        if not o then o={} s.shapes[j]=o end\n        o.id,o.x,o.z,o.h,o.stop,o.shown=id,x,z,h,stop,false\n        if o.disk then Argus.deleteTimedShape(o.disk) end\n        o.disk,o.later,o.preview=nil,nil,nil\n        o.predicted=false\n        o.dx,o.dz=math.sin(h),math.cos(h)\n        return o\n    end\n    function s.paint(now)\n        local main,add=1e12,1e12\n        for _,q in ipairs(s.shapes) do\n            if q.stop>now then\n                if q.id==50320 then main=math.min(main,q.stop)\n                elseif q.id==50351 then add=math.min(add,q.stop) end\n            end\n        end\n        for _,q in ipairs(s.shapes) do\n            local id=q.id\n            if q.stop>now and (id==50320 or id==50351 or id==50565) then\n                local later=(id==50320 and q.stop>main+500) or (id==50351 and q.stop>add+500)\n                if not q.disk or q.later~=later then\n                    if q.disk then Argus.deleteTimedShape(q.disk) end\n                    local d=later and s.next or s.hot\n                    local r=id==50320 and 16 or (id==50351 and 6 or 8)\n                    q.disk=d:addTimedCircle(q.stop-now,q.x-820,-900,q.z-820,r,0,false,true,s.flag)\n                    q.later=later\n                end\n            end\n        end\n    end\n    function s.island(x,z)\n        if z*1.5>=math.abs(x)*0.866 then return 0,13 end\n        return x<0 and -11.258 or 11.258,-6.5\n    end\n    function s.try(x,z,extra)\n        local v=(x-s.px)^2+(z-s.pz)^2+extra\n        if v<s.best then s.best,s.tx,s.tz=v,x,z end\n    end\n    function s.finish(stop)\n        if s.tx and stop>s.now then s.show(s.tx,s.tz,stop-s.now) else s.hide() end\n    end\n    function s.rect(o,x,z,len,width)\n        local u,v=x-o.x,z-o.z\n        local d=u*o.dx+v*o.dz\n        return d>=-0.7 and d<len+0.7 and math.abs(u*o.dz-v*o.dx)<width/2+0.7\n    end\n    function s.refresh(now)\n        s.now=now\n        s.paint(now)\n        local p=TensorCore.mGetPlayer()\n        if not p or not p.pos or not p.alive or math.abs(p.pos.y+900)>3 then s.hide() return end\n        s.px,s.pz=p.pos.x+820,p.pos.z+820\n        s.best,s.tx,s.tz=1e9,nil,nil\n        local wave,jump,wing,fan,links,soak,escape,add=1e12,nil,nil,nil,0,0,0,0\n        local ax,az=s.island(s.px,s.pz)\n        for _,o in ipairs(s.shapes) do\n            if o.stop>now then\n                local id=o.id\n                if id==50349 and (o.x-ax)^2+(o.z-az)^2<1 and (s.px-ax)^2+(s.pz-az)^2<100 then\n                    -- Empty Seed pushes radially. Aim directly into a walled\n                    -- corner of this square, never across a platform gap.\n                    for i=-1,1,2 do\n                        for j=-1,1,2 do\n                            s.try(ax+3.5*(i*az+j*ax)/13,az+3.5*(j*az-i*ax)/13,0)\n                        end\n                    end\n                    s.finish(o.stop) return\n                elseif id==50320 then wave=math.min(wave,o.stop)\n                elseif id==50331 then jump=o\n                elseif id==50332 then links=math.max(links,o.stop)\n                elseif id==50328 then fan=o\n                elseif id==50329 then wing=o\n                elseif id==50335 then soak=o.stop\n                elseif id==50565 then escape=o.stop\n                elseif id>=50351 and id<=50355 and (o.x-ax)^2+(o.z-az)^2<7^2 then\n                    add=math.max(add,o.stop)\n                end\n            end\n        end\n        -- The arrow responds to the imminent wave only. Later rings are already visible.\n        if wave<1e12 then\n            -- Stay close enough to rotate to the next opposite pair within\n            -- three seconds. Four-puddle patterns require the outer band.\n            local n=0\n            for _,o in ipairs(s.shapes) do\n                if o.id==50320 and o.stop>now and o.stop<wave+450 then n=n+1 end\n            end\n            -- When Wheel overlaps the Earthbound trio, take the same gap\n            -- beyond its 13y rim so the two guides cannot contradict.\n            local r0=(s.wheel>now and n>=3) and 15 or 9\n            for i=0,47 do\n                local h=i*math.pi/24\n                for r=r0,(n<=2 and 10.5 or 19.5),1.5 do\n                    local x,z=r*math.sin(h),r*math.cos(h)\n                    local safe=true\n                    for _,o in ipairs(s.shapes) do\n                        if o.id==50320 and o.stop>now and o.stop<wave+450 and\n                           (x-o.x)^2+(z-o.z)^2<17^2 then safe=false break end\n                    end\n                    if safe then s.try(x,z,0.1*r*r) end\n                end\n            end\n            s.finish(wave) return\n        end\n        -- Snap to the side of the boss facing away from the cleave. Each Link\n        -- defines its own 5y lane and can face either way in the second jump.\n        if jump or links>now then\n            local j=jump or s.lastJump\n            if not j or now-j.stop>3200 then s.hide() return end\n            if links>now then\n                for _,o in ipairs(s.shapes) do\n                    if o.id==50332 and o.stop>now and o.dx*j.dx+o.dz*j.dz>0.95 then\n                        local x,z=o.x-j.dx*4,o.z-j.dz*4\n                        local d2=(x-j.x)^2+(z-j.z)^2\n                        if x*x+z*z<21^2 and d2<7^2 then\n                            local safe=true\n                            for _,line in ipairs(s.shapes) do\n                                if line.id==50332 and line.stop>now and s.rect(line,x,z,50,5) then safe=false break end\n                            end\n                            if safe then s.try(x,z,d2) end\n                        end\n                    end\n                end\n                s.finish(links)\n            else\n                s.show(j.x-4*j.dx,j.z-4*j.dz,j.stop-now)\n            end\n            return\n        end\n        if wing or fan then\n            if not wing or not fan then s.hide() return end\n            local r=s.wheel>now and 16 or (s.bastion>now and 6 or 10)\n            for i=0,7 do\n                local h=fan.h+(i+0.5)*math.pi/4\n                local a,b=r*math.sin(h),r*math.cos(h)\n                if a*wing.dx+b*wing.dz < -1 then s.try(a+wing.x,b+wing.z,0) end\n            end\n            s.finish(wing.stop) return\n        end\n        if escape>now then\n            local r=math.sqrt(s.px*s.px+s.pz*s.pz)\n            if r>0.1 then s.show(s.px*5/r,s.pz*5/r,escape-now) else s.show(0,0,escape-now) end\n            return\n        end\n        if soak>now then\n            for _,o in ipairs(s.shapes) do\n                if o.id==50335 and o.stop>now then s.try(o.x*0.82,o.z*0.82,0) end\n            end\n            s.finish(soak) return\n        end\n        if add>now and (s.px-ax)^2+(s.pz-az)^2<10^2 then\n            -- Platform axes follow its direction from centre. Sample inside\n            -- the 14y square and test all live attacks on this platform.\n            local waveEnd=1e12\n            for _,o in ipairs(s.shapes) do\n                if o.id==50351 and o.stop>now and (o.x-ax)^2+(o.z-az)^2<7^2 then\n                    waveEnd=math.min(waveEnd,o.stop)\n                end\n            end\n            local count=0\n            for _,o in ipairs(s.shapes) do\n                if o.id==50355 and o.stop>now and (o.x-ax)^2+(o.z-az)^2<7^2 then count=count+1 end\n            end\n            if count>0 and count<3 then s.hide() return end\n            for i=-5,5 do\n                for j=-5,5 do\n                    local x,z=ax+(i*az+j*ax)/13,az+(j*az-i*ax)/13\n                    local safe=true\n                    for _,o in ipairs(s.shapes) do\n                        if o.stop>now and (o.x-ax)^2+(o.z-az)^2<7^2 then\n                            if o.id==50351 and o.stop<waveEnd+450 and (x-o.x)^2+(z-o.z)^2<6.75^2 then safe=false break end\n                            if o.id==50355 and s.rect(o,x,z,7,7) then safe=false break end\n                            if (o.id==50353 or o.id==50354) and s.rect(o,x,z,16,6) then safe=false break end\n                        end\n                    end\n                    if safe then s.try(x,z,0.2*(i*i+j*j)) end\n                end\n            end\n            s.finish(math.min(add,waveEnd)) return\n        end\n        if s.wheel>now+450 then\n            for i=0,23 do\n                local h=(i+0.5)*math.pi/12\n                s.try(16*math.sin(h),16*math.cos(h),0)\n            end\n            s.finish(s.wheel) return\n        end\n        s.hide()\n    end\nend\nlocal id,now=eventArgs.spellID,Now()\nlocal p=entity.pos\nlocal x,z,h=p.x+820,p.z+820,TensorCore.convertHeading(p.h)\nlocal ttl=math.floor(eventArgs.channelTimeMax*1000+360)\ns.now=now\nif id==50317 then return end\nif id==50337 or id==50343 then\n    if eventArgs.entityContentID~=14779 or math.abs(p.y+900)>3 then return end\n    if id==50337 then\n        -- Comet precedes False Genesis by twelve seconds. Picking early never\n        -- draws through the last explosion or the Comet stack.\n        if not s.split or now>=s.split.stop then s.split={stop=now+16500} end\n    else\n        local a=s.split\n        if not a or now>=a.stop then a={} s.split=a end\n        if a.started then return end\n        a.started=true\n        a.stop=now+10100\n        s.showPlatform(now)\n    end\n    return\nend\nif id==50321 or id==50322 then\n    -- Wheel damage comes 10.65s after the short cast ends. Attach to the\n    -- boss now, update its lifetime when the short cast resolves.\n    if id==50321 then\n        if s.ring then Argus.deleteTimedShape(s.ring) end\n        s.wheel=now+ttl+10650\n        s.ring=s.hot:addTimedCircleOnEnt(ttl+10650,eventArgs.entityID,13,0,false,true,s.flag)\n        s.refresh(now)\n    end\n    return\nend\nif id==50320 then\n    -- Replace the 2015384 forecast with the measured countdown, never stack both.\n    for _,q in ipairs(s.shapes) do\n        if q.id==id and q.stop>now and (q.x-x)^2+(q.z-z)^2<0.25 then\n            if not q.preview then return end\n            if q.disk then Argus.deleteTimedShape(q.disk) q.disk=nil end\n            q.stop=now+ttl\n            q.preview=nil\n            s.refresh(now)\n            return\n        end\n    end\nend\nlocal o=s.insert(id,x,z,h,now+ttl)\nif id==50331 then\n    s.lastJump={x=x,z=z,dx=o.dx,dz=o.dz,stop=o.stop}\nelseif id==50335 then\n    s.soaks:addTimedCircle(ttl,p.x,-900,p.z,4,0,false,true)\nelseif id==50353 or id==50354 then\n    if id==50353 and s.turnAt and now-s.turnAt<1200 then\n        for n=1,3 do\n            local f=s.insert(50354,x,z,h+s.turn*n*math.pi/6,now+ttl+n*1410)\n            f.predicted=true\n        end\n    end\nend\ns.refresh(now)",
						conditions = 
						{
							
							{
								"05cef6f7-8ac1-0a88-8441-6c8ff7ad45fe",
								true,
							},
							
							{
								"f9be5555-c8bc-e6ef-ae35-a2b0cf8cc0da",
								true,
							},
						},
						name = "Draw attacks and red LJ arrow",
						uuid = "2bc366eb-735a-b74c-a8b9-0594b2b8b1be",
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
						name = "Promathia casts",
						spellIDList = 
						{
							50320,
							50321,
							50322,
							50328,
							50329,
							50331,
							50332,
							50335,
							50565,
							50349,
							50351,
							50353,
							50354,
							50355,
							50337,
							50343,
							50317,
						},
						uuid = "05cef6f7-8ac1-0a88-8441-6c8ff7ad45fe",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1368,
						},
						name = "Windurst",
						uuid = "f9be5555-c8bc-e6ef-ae35-a2b0cf8cc0da",
						version = 5,
					},
				},
			},
			eventType = 3,
			name = "[Windurst] Promathia - Puddles, cleaves, towers and adds",
			uuid = "411aa643-036f-fb3e-a129-fc367b6a3e1a",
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
						actionLua = "self.used=true\nlocal s=data.kWindProm\nif not s or not s.refresh then return end\nlocal id,now=eventArgs.spellID,Now()\nif id==50344 then\n    if s.split and s.split.drawn then s.hide() end\n    s.split=nil\n    return\nend\nif id==50321 then\n    s.wheel=now+10750\n    if s.ring then Argus.deleteTimedShape(s.ring) end\n    s.ring=s.hot:addTimedCircleOnEnt(10750,eventArgs.entityID,13,0,false,true,s.flag)\nelseif id==50322 then\n    s.bastion=now+10650\nelseif id==50323 then\n    s.wheel=0\n    if s.ring then Argus.deleteTimedShape(s.ring) s.ring=nil end\nelseif id==50324 then\n    s.bastion=0\nelse\n    -- Several helpers can resolve a wave simultaneously. Retire only that\n    -- wave, so subsequent finish notifications cannot clear the next one.\n    for _,o in ipairs(s.shapes) do\n        if o.id==id and o.stop<=now+450 then\n            if o.disk then Argus.deleteTimedShape(o.disk) o.disk=nil end\n            o.stop=0\n        end\n    end\n    if (id==50353 or id==50354) and s.px then\n        local ax,az=s.island(s.px,s.pz)\n        for _,o in ipairs(s.shapes) do\n            if o.id==50354 and o.predicted and o.stop>now and o.stop<now+1800 and (o.x-ax)^2+(o.z-az)^2<49 then\n                s.aoe:addTimedRect(o.stop-now,o.x-820,-900,o.z-820,16,6,TensorCore.convertHeading(o.h),0,false,true)\n                s.forecast=o.stop\n                break\n            end\n        end\n    end\nend\ns.refresh(now)",
						conditions = 
						{
							
							{
								"7f76c317-a87e-fb58-a261-9c7db38a0b05",
								true,
							},
							
							{
								"0c0a6d8a-dd14-e793-81a1-07ba3b0d30d7",
								true,
							},
						},
						name = "Resolve wave and advance arrow",
						uuid = "703e0213-c0e5-96e4-b06c-e0c6ac69d1fb",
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
						name = "Promathia casts",
						spellIDList = 
						{
							50320,
							50321,
							50322,
							50323,
							50324,
							50328,
							50329,
							50331,
							50332,
							50335,
							50565,
							50349,
							50351,
							50353,
							50354,
							50355,
							50344,
						},
						uuid = "7f76c317-a87e-fb58-a261-9c7db38a0b05",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1368,
						},
						name = "Windurst",
						uuid = "0c0a6d8a-dd14-e793-81a1-07ba3b0d30d7",
						version = 5,
					},
				},
			},
			eventType = 2,
			name = "[Windurst] Promathia - Rings and wave changes",
			uuid = "2f2fdedf-2931-6986-b5fe-e56808f96b4e",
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
						aType = "Misc",
						conditions = 
						{
							
							{
								"a8d2e5b5-d810-50fd-9766-7a9cdd1cf07a",
								true,
							},
							
							{
								"6e0294f3-a149-cba1-b64a-e4eabf37e913",
								true,
							},
							
							{
								"e33684da-f492-4059-8c99-6e7f1a825554",
								true,
							},
							
							{
								"1b861818-986d-cf0b-a6bf-f08bf6ebf51c",
								true,
							},
						},
						name = "Target my floor's boss",
						setTarget = true,
						targetType = "Detection Target",
						uuid = "6e06ab4c-26de-bbb7-b46b-ffc6206c142a",
						version = 2.2,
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
							1368,
						},
						name = "Windurst 1368",
						uuid = "a8d2e5b5-d810-50fd-9766-7a9cdd1cf07a",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 7,
						dequeueIfLuaFalse = true,
						name = "In combat",
						uuid = "6e0294f3-a149-cba1-b64a-e4eabf37e913",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local K=TensorCore\nlocal p=K.mGetPlayer()\nif not p or not p.alive or not p.pos then return false end\nlocal v=p.pos\nif math.abs(v.x-820)>31 or math.abs(v.z+820)>21 then return false end\nif math.abs(v.y+879)>1.5 and math.abs(v.y+900)>1.5 then return false end\nlocal t=K.mGetTarget()\nif not t then return true end\n-- Leave allies, resurrection targets and other deliberate selections alone.\nif t.contentid~=14729 and t.contentid~=14730 then return false end\nif not t.alive or not t.targetable or not t.attackable then return true end\nif not t.pos or math.abs(v.y-t.pos.y)>2 then return true end\nif t.contentid==14730 then return v.y< -889 or Argus.getEntityModel(t.id)~=19862 end\nreturn Argus.getEntityModel(t.id)~=(v.y> -889 and 19858 or 19859)",
						dequeueIfLuaFalse = true,
						name = "Need a target on my floor",
						uuid = "e33684da-f492-4059-8c99-6e7f1a825554",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local id=eventArgs.detectionTargetID\nif not id then return false end\nlocal K=TensorCore\nlocal e=K.mGetEntity(id)\nif not e or (e.contentid~=14729 and e.contentid~=14730) then return false end\nif not e.alive or not e.targetable or not e.attackable or not e.pos then return false end\nlocal t=K.mGetTarget()\nif t and t.id==id then return false end\nlocal p=K.mGetPlayer()\nif not p or not p.pos or math.abs(e.pos.y-p.pos.y)>2 then return false end\nlocal top=p.pos.y> -889\nif e.contentid==14730 then return top and Argus.getEntityModel(id)==19862 end\nreturn Argus.getEntityModel(id)==(top and 19858 or 19859)",
						dequeueIfLuaFalse = true,
						name = "Live boss on my floor",
						uuid = "e0a6046e-a2c2-740d-bf3e-24a5004adc76",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Filter",
						conditions = 
						{
							
							{
								"e0a6046e-a2c2-740d-bf3e-24a5004adc76",
								true,
							},
						},
						dequeueIfLuaFalse = true,
						filterTargetType = "Enemy",
						name = "Live boss on my floor nearest",
						partyTargetContentID = 14729,
						uuid = "1b861818-986d-cf0b-a6bf-f08bf6ebf51c",
						version = 5,
					},
				},
			},
			name = "[Windurst] Shinryu - Head, tail and Hollow King",
			throttleTime = 400,
			timeout = 0.25,
			uuid = "21ff7d67-cfbb-925a-9460-b4d54725c91d",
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
						aType = "Alert",
						alertDuration = 5400,
						alertText = "BREATH  /  LOWER FLOOR  -  TAIL",
						conditions = 
						{
							
							{
								"a1ec6fde-df6b-6edf-b20c-20d930a0034e",
								true,
							},
							
							{
								"4d1a73cf-7a4f-67f8-8aa1-7ed428af986a",
								true,
							},
						},
						uuid = "840136ad-7a7a-8a71-8efc-10396908425f",
						version = 2.2,
					},
				},
				
				{
					data = 
					{
						aType = "Alert",
						alertDuration = 5400,
						alertText = "TAIL SWEEP  /  UPPER FLOOR  -  HEAD",
						conditions = 
						{
							
							{
								"a1ec6fde-df6b-6edf-b20c-20d930a0034e",
								true,
							},
							
							{
								"6fb342b5-53b8-20ae-895c-92597b60a6a2",
								true,
							},
						},
						uuid = "9ea6a23f-5f29-863c-83b0-37361471f77e",
						version = 2.2,
					},
				},
				
				{
					data = 
					{
						aType = "Alert",
						alertDuration = 5400,
						alertText = "LIGHT  /  UPPER FLOOR  -  HEAD",
						conditions = 
						{
							
							{
								"a1ec6fde-df6b-6edf-b20c-20d930a0034e",
								true,
							},
							
							{
								"9ddc7e72-5cc5-3147-b793-8e9da4946c67",
								true,
							},
							
							{
								"4d405f81-daa9-3225-b03d-8313e7148934",
								true,
							},
						},
						uuid = "6e38885e-b058-7391-98a0-2d9f47fc3b78",
						version = 2.2,
					},
				},
				
				{
					data = 
					{
						aType = "Alert",
						alertDuration = 5400,
						alertText = "DARK  /  LOWER FLOOR  -  TAIL",
						conditions = 
						{
							
							{
								"a1ec6fde-df6b-6edf-b20c-20d930a0034e",
								true,
							},
							
							{
								"9ddc7e72-5cc5-3147-b793-8e9da4946c67",
								true,
							},
							
							{
								"b579aadf-acac-f062-971c-d89f650b8e68",
								true,
							},
						},
						uuid = "ef58e927-bc36-a985-bbd9-44b7d65db319",
						version = 2.2,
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
							1368,
						},
						name = "Windurst 1368",
						uuid = "a1ec6fde-df6b-6edf-b20c-20d930a0034e",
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
						name = "Action IDs 49107",
						spellIDList = 
						{
							49107,
						},
						uuid = "4d1a73cf-7a4f-67f8-8aa1-7ed428af986a",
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
						name = "Action IDs 49110, 49130",
						spellIDList = 
						{
							49110,
							49130,
						},
						uuid = "6fb342b5-53b8-20ae-895c-92597b60a6a2",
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
						name = "Action IDs 49113",
						spellIDList = 
						{
							49113,
						},
						uuid = "9ddc7e72-5cc5-3147-b793-8e9da4946c67",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nreturn p~=nil and TensorCore.hasBuff(p,5352)",
						dequeueIfLuaFalse = true,
						name = "Light cloak",
						uuid = "4d405f81-daa9-3225-b03d-8313e7148934",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nreturn p~=nil and TensorCore.hasBuff(p,5353)",
						dequeueIfLuaFalse = true,
						name = "Dark cloak",
						uuid = "b579aadf-acac-f062-971c-d89f650b8e68",
						version = 5,
					},
				},
			},
			eventType = 3,
			name = "[Windurst] Shinryu - Floor calls",
			timeout = 0.35,
			uuid = "80aa4e94-db75-d518-a6b9-b7fe2bb9412a",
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
						actionLua = "self.used=true\nlocal K=TensorCore\nlocal id=eventArgs.spellID\n-- Starflare's two floors can have opposite patterns at the same time.\nif id==49124 or id==49174 then\n    local block=MoogleTelegraphs and MoogleTelegraphs.Settings and MoogleTelegraphs.Settings.aoeIDUserBlacklist\n    if block then\n        local first=id==49124 and 49126 or 49175\n        for n=first,first+1 do\n            if block[n]==nil then block[n]={label=\"Windurst Starflare \"..n,source=\"KaptinCasual1368\"} end\n        end\n    end\n    return\nend\nlocal e=K.mGetEntity(eventArgs.entityID)\nlocal v=e and e.pos\nlocal p=K.mGetPlayer()\nif not v or not p or not p.pos or math.abs(p.pos.y-v.y)>1.5 then return end\nlocal now=Now()\nlocal s=data.kapWindGrid\nif not s or now-s.t>8500 or now<s.t then\n    s={t=now,y=v.y,first=id,marks={}}\n    data.kapWindGrid=s\n    local hot=K.getCachedDrawer(0x2F1842FF,0x401842FF,0x341842FF,0xEF255BFF,2)\n    function s.lanes(second,ms)\n        for i,k in ipairs(s.marks) do Argus.deleteTimedShape(k) end\n        s.marks={}\n        local m=s.marks\n        local phase=second and 10 or 0\n        -- Each wave covers every other 10y strip of the 60x40 floor.\n        for x=795,845,10 do\n            if (x-s.col+phase)%20<1 then\n                m[#m+1]=hot:addTimedRect(ms,x,s.y+0.04,-840,40,10,0,0,false,true)\n            end\n        end\n        for z=-835,-805,10 do\n            if (z-s.row+phase)%20<1 then\n                m[#m+1]=hot:addTimedRect(ms,790,s.y+0.04,z,60,10,math.pi/2,0,false,true)\n            end\n        end\n    end\n    function s.guide(x,y,z,ms)\n        if s.arrow then Argus.deleteTimedShape(s.arrow) s.arrow=nil end\n        if s.dot then Argus.deleteTimedShape(s.dot) s.dot=nil end\n        local delayMs=0\n        local player=TensorCore.mGetPlayer()\n        if not player or not player.alive or not player.pos or math.abs(player.pos.y-y)>2 or ms<=0 then return end\n        local dx,dz=x-player.pos.x,z-player.pos.z\n        local dist=math.sqrt(dx*dx+dz*dz)\n        local f=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\n        if dist>0.68 then\n            local len=math.min(dist,5.5)\n            local a,b=x-len*dx/dist,z-len*dz/dist\n            local h=TensorCore.getHeadingToTarget2(a,y,b,x,y,z)\n            local head=math.min(2,len*0.49)\n            s.arrow=TensorCore.getCachedDrawer(0xFF0000FF,0xFF0000FF,0xFF0000FF,0xFFFFFFFF,2):addTimedArrow(ms,a,y,b,h,len-head,head*0.4,head,head*1.14,delayMs,false,f)\n        end\n        s.dot=TensorCore.getStaticFlatDrawer(0xD047F252):addTimedCircle(ms,x,y,z,0.70,delayMs,false,true,f)\n    end\nend\nif id~=s.first or s.ready or now-s.t>1100 or math.abs(v.y-s.y)>1.5 then return end\nif math.abs(v.x-790)<0.4 then s.row=math.floor(v.z+0.5)\nelseif math.abs(v.z+840)<0.4 then s.col=math.floor(v.x+0.5) end\nif not s.row or not s.col then return end\ns.ready=true\nlocal cx=p.pos.x<820 and 810 or 830\nlocal cz=p.pos.z< -820 and -830 or -810\n-- Stay 1.6y inside each boundary so a diagonal switch is 4.53y.\nlocal sx=(cx-s.col)%20<10 and 1.6 or -1.6\nlocal sz=(cz-s.row)%20<10 and 1.6 or -1.6\ns.x,s.z=cx-sx,cz-sz\nlocal ms=math.max(100,math.floor(eventArgs.channelTimeMax*1000+330-(now-s.t)))\ns.lanes(false,ms)\ns.guide(cx+sx,s.y+0.07,cz+sz,ms)",
						conditions = 
						{
							
							{
								"2f2c10d4-b7b7-97b2-8982-8b1d0b19200f",
								true,
							},
							
							{
								"2e5b3ec1-fbef-3078-8d9f-81a7c7091002",
								true,
							},
						},
						name = "First safe corner",
						uuid = "8ca3a9fb-bc5d-4c3e-9e66-0f71a8f0b04b",
						version = 2.2,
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
							1368,
						},
						name = "Windurst 1368",
						uuid = "2f2c10d4-b7b7-97b2-8982-8b1d0b19200f",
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
						name = "Starflare start and first lanes",
						spellIDList = 
						{
							49124,
							49174,
							49126,
							49175,
						},
						uuid = "2e5b3ec1-fbef-3078-8d9f-81a7c7091002",
						version = 5,
					},
				},
			},
			eventType = 3,
			name = "[Windurst] Shinryu - Starflare first tile",
			timeout = 0.35,
			uuid = "08df3085-fdf2-c323-96c2-040e208203b5",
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
						actionLua = "self.used=true\nlocal s=data.kapWindGrid\nif not s or not s.ready or s.switched or eventArgs.spellID~=s.first then return end\nlocal now=Now()\nif now-s.t<3500 or now-s.t>5900 then return end\nlocal e=TensorCore.mGetEntity(eventArgs.entityID)\nlocal p=TensorCore.mGetPlayer()\nif not e or not e.pos or math.abs(e.pos.y-s.y)>1.5 or not p or not p.pos or math.abs(p.pos.y-s.y)>1.5 then return end\ns.switched=true\nlocal ms=math.max(200,math.min(1950,s.t+6980-now))\ns.untilMs=now+ms\ns.lanes(true,ms)\ns.guide(s.x,s.y+0.07,s.z,ms)\nif p.alive then TensorCore.showRaidWarning(\"STARFLARE  -  STEP NOW\",1,1.15) end",
						conditions = 
						{
							
							{
								"222c3dde-61c4-7b1e-b142-91ae8387ab90",
								true,
							},
							
							{
								"88fea73c-4b58-c0d3-a209-493d68c4ae71",
								true,
							},
						},
						name = "Cross after first impact",
						uuid = "0f55f2c3-8dcb-f140-a8f7-76d96a99508f",
						version = 2.2,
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
							1368,
						},
						name = "Windurst 1368",
						uuid = "222c3dde-61c4-7b1e-b142-91ae8387ab90",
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
						name = "First Starflare hit",
						spellIDList = 
						{
							49126,
							49175,
						},
						uuid = "88fea73c-4b58-c0d3-a209-493d68c4ae71",
						version = 5,
					},
				},
			},
			eventType = 2,
			name = "[Windurst] Shinryu - Starflare step through",
			timeout = 0.35,
			uuid = "58c430b2-4014-8fd8-9132-7fa60cdb4af4",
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
						actionLua = "self.used=true\nTensorCore.getMoogleFlatDrawer():addTimedCircleOnEnt(6390,eventArgs.entityID,6,0,false,true)",
						conditions = 
						{
							
							{
								"cceaeb5d-f91e-2997-ad84-d8b91b827f5e",
								true,
							},
							
							{
								"b44108af-05a9-2704-b430-6bd45347cb5e",
								true,
							},
							
							{
								"3d2ced18-b932-16e0-a396-09fa8b8a46c8",
								true,
							},
						},
						name = "Track assigned player",
						uuid = "1529e5e3-cf5c-4590-bd96-2d188aa26867",
						version = 2.2,
					},
				},
				
				{
					data = 
					{
						aType = "Alert",
						alertDuration = 6000,
						alertPriority = 3,
						alertText = "DARK NOVA ON YOU - SPREAD + MIT",
						conditions = 
						{
							
							{
								"cceaeb5d-f91e-2997-ad84-d8b91b827f5e",
								true,
							},
							
							{
								"b44108af-05a9-2704-b430-6bd45347cb5e",
								true,
							},
							
							{
								"3d2ced18-b932-16e0-a396-09fa8b8a46c8",
								true,
							},
							
							{
								"8e1ec0e4-a6b7-3aa3-b031-1d57b240f78b",
								true,
							},
						},
						uuid = "9eaf939c-654a-709d-b8e2-3b79ddc704c1",
						version = 2.2,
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
							1368,
						},
						name = "Windurst 1368",
						uuid = "cceaeb5d-f91e-2997-ad84-d8b91b827f5e",
						version = 5,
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
							344,
						},
						name = "Marker 344",
						uuid = "b44108af-05a9-2704-b430-6bd45347cb5e",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nlocal e=TensorCore.mGetEntity(eventArgs.entityID)\nif not p or not p.pos or not e or not e.pos or not p.alive then return false end\nlocal v=e.pos\nreturn math.abs(v.x-820)<31 and math.abs(v.z+820)<21 and math.abs(v.y-p.pos.y)<2 and\n (math.abs(v.y+879)<2 or math.abs(v.y+900)<2)",
						dequeueIfLuaFalse = true,
						name = "Player in final arena",
						uuid = "3d2ced18-b932-16e0-a396-09fa8b8a46c8",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nreturn p~=nil and eventArgs.entityID==p.id",
						dequeueIfLuaFalse = true,
						name = "Dark Nova on me",
						uuid = "8e1ec0e4-a6b7-3aa3-b031-1d57b240f78b",
						version = 5,
					},
				},
			},
			eventType = 4,
			name = "[Windurst] Shinryu - Dark Nova busters",
			timeout = 0.35,
			uuid = "4f6b4861-701b-fcba-8e0a-5c7fc1f74c0f",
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
						actionLua = "self.used=true\nTensorCore.getStaticFlatDrawer(0x6647F252):addTimedCircleOnEnt(8460,eventArgs.entityID,6,0,false,true)",
						conditions = 
						{
							
							{
								"002655db-265d-7cab-b91f-08b2853b18d3",
								true,
							},
							
							{
								"9462c012-29cf-086b-9ecc-cf5ca04fba91",
								true,
							},
							
							{
								"97fce317-1a3d-e04f-b88f-3ddaf1ec4718",
								true,
							},
						},
						name = "Track assigned player",
						uuid = "74295867-2fad-ca33-b792-cc8988d12fe0",
						version = 2.2,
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
							1368,
						},
						name = "Windurst 1368",
						uuid = "002655db-265d-7cab-b91f-08b2853b18d3",
						version = 5,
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
						},
						name = "Marker 305",
						uuid = "9462c012-29cf-086b-9ecc-cf5ca04fba91",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nlocal e=TensorCore.mGetEntity(eventArgs.entityID)\nif not p or not p.pos or not e or not e.pos or not p.alive then return false end\nlocal v=e.pos\nreturn math.abs(v.x-820)<31 and math.abs(v.z+820)<21 and math.abs(v.y-p.pos.y)<2 and\n (math.abs(v.y+879)<2 or math.abs(v.y+900)<2)",
						dequeueIfLuaFalse = true,
						name = "Player in final arena",
						uuid = "97fce317-1a3d-e04f-b88f-3ddaf1ec4718",
						version = 5,
					},
				},
			},
			eventType = 4,
			name = "[Windurst] Hollow King - Super Nova stack",
			timeout = 0.35,
			uuid = "24687326-f4d6-d0cf-b364-41227f6234cd",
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
						actionLua = "self.used=true\nlocal e=TensorCore.mGetEntity(eventArgs.entityID)\nlocal v=e and e.pos\nif not v then return end\n\nlocal p=TensorCore.mGetPlayer()\nif not p or not p.alive then return end\nlocal color=TensorCore.hasBuff(p,2852) and 0xFF0000FF or 0xFF47F252\nTensorCore.getCachedDrawer(0,0,0,color,3):addTimedCircle(eventArgs.channelTimeMax*1000,v.x,v.y+0.08,v.z,2,0,false,true)",
						conditions = 
						{
							
							{
								"8cbb6197-bc8c-e3b0-b1d2-690dc7fbf2f7",
								true,
							},
							
							{
								"7f757d41-be4a-dac6-bc00-6e75ea848ec8",
								true,
							},
						},
						name = "Soak or avoid",
						uuid = "d0d93e8a-4705-6b52-9242-8a238aeaf0c1",
						version = 2.2,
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
							1368,
						},
						name = "Windurst 1368",
						uuid = "8cbb6197-bc8c-e3b0-b1d2-690dc7fbf2f7",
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
						name = "Action IDs 49140",
						spellIDList = 
						{
							49140,
						},
						uuid = "7f757d41-be4a-dac6-bc00-6e75ea848ec8",
						version = 5,
					},
				},
			},
			eventType = 3,
			name = "[Windurst] Hollow King - Celestial Trail towers",
			timeout = 0.35,
			uuid = "8ed306ac-89f0-909b-97e1-b83f1d199bd9",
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
						actionLua = "self.used=true\nlocal e=TensorCore.mGetEntity(eventArgs.entityID)\nlocal v=e and e.pos\nif not v then return end\n\nlocal x,y,z,ms=1640-v.x+(v.x<820 and 1 or -1),v.y+0.08,-834,eventArgs.channelTimeMax*1000\nif math.abs(math.abs(v.x-820)-15)>0.5 or math.abs(v.z+845)>0.5 then return end\n\nlocal g=data.kapWindGrid\nlocal delayMs=0\n-- Swordscross begins before the second lane snapshot. Finish the step first.\nif g and g.first==49175 and g.untilMs then\n    delayMs=math.max(0,math.min(1950,g.untilMs-Now()))\n    ms=ms-delayMs\nend\nlocal player=TensorCore.mGetPlayer()\nif not player or not player.alive or not player.pos or math.abs(player.pos.y-y)>2 or ms<=0 then return end\nlocal dx,dz=x-player.pos.x,z-player.pos.z\nlocal dist=math.sqrt(dx*dx+dz*dz)\nlocal f=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif dist>0.85 then\n    local len=math.min(dist,5.5)\n    local a,b=x-len*dx/dist,z-len*dz/dist\n    local h=TensorCore.getHeadingToTarget2(a,y,b,x,y,z)\n    local head=math.min(2,len*0.49)\n    TensorCore.getCachedDrawer(0xFF0000FF,0xFF0000FF,0xFF0000FF,0xFFFFFFFF,2):addTimedArrow(ms,a,y,b,h,len-head,head*0.4,head,head*1.14,delayMs,false,f)\nend\nTensorCore.getStaticFlatDrawer(0xD047F252):addTimedCircle(ms,x,y,z,0.82,delayMs,false,true,f)",
						conditions = 
						{
							
							{
								"1a6f0372-2bc4-ddbf-83e9-f028b7db7bfc",
								true,
							},
							
							{
								"f4aa6cd7-e099-b269-b517-7230a818a63d",
								true,
							},
						},
						name = "Diagonal and safe front corner",
						uuid = "edc3237f-78d4-71b0-930d-404a4d1df508",
						version = 2.2,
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
							1368,
						},
						name = "Windurst 1368",
						uuid = "1a6f0372-2bc4-ddbf-83e9-f028b7db7bfc",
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
						name = "Action IDs 49155, 49156",
						spellIDList = 
						{
							49155,
							49156,
						},
						uuid = "f4aa6cd7-e099-b269-b517-7230a818a63d",
						version = 5,
					},
				},
			},
			eventType = 3,
			name = "[Windurst] Hollow King - Swordscross",
			timeout = 0.35,
			uuid = "a0d53a0c-94b7-f6d4-ad56-7726f2dcd927",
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
						actionLua = "self.used=true\nlocal e=TensorCore.mGetEntity(eventArgs.entityID)\nlocal v=e and e.pos\nif not v then return end\n\nlocal h=TensorCore.restoreHeading(v.h)\nif math.abs(math.abs(h)-1.1781)>0.04 then return end\nlocal x,y,z,ms=820+(h>0 and 5 or -5),v.y+0.08,-833,eventArgs.channelTimeMax*1000\n\nlocal delayMs=math.max(0,math.min(1000,(data.kapWindRayEnd or 0)-Now()))\nms=ms-delayMs\nlocal player=TensorCore.mGetPlayer()\nif not player or not player.alive or not player.pos or math.abs(player.pos.y-y)>2 or ms<=0 then return end\nlocal dx,dz=x-player.pos.x,z-player.pos.z\nlocal dist=math.sqrt(dx*dx+dz*dz)\nlocal f=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif dist>0.85 then\n    local len=math.min(dist,5.5)\n    local a,b=x-len*dx/dist,z-len*dz/dist\n    local h=TensorCore.getHeadingToTarget2(a,y,b,x,y,z)\n    local head=math.min(2,len*0.49)\n    TensorCore.getCachedDrawer(0xFF0000FF,0xFF0000FF,0xFF0000FF,0xFFFFFFFF,2):addTimedArrow(ms,a,y,b,h,len-head,head*0.4,head,head*1.14,delayMs,false,f)\nend\nTensorCore.getStaticFlatDrawer(0xD047F252):addTimedCircle(ms,x,y,z,0.82,delayMs,false,true,f)",
						conditions = 
						{
							
							{
								"db23be0c-b9d6-c4d2-a2f9-57b26444e16c",
								true,
							},
							
							{
								"a1b68370-9234-1086-8c58-9e9a9abda2c2",
								true,
							},
						},
						name = "Inner gap between cleaves",
						uuid = "6e855757-eb1b-3409-936c-b7c496755f0a",
						version = 2.2,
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
							1368,
						},
						name = "Windurst 1368",
						uuid = "db23be0c-b9d6-c4d2-a2f9-57b26444e16c",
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
						name = "Action IDs 49162",
						spellIDList = 
						{
							49162,
						},
						uuid = "a1b68370-9234-1086-8c58-9e9a9abda2c2",
						version = 5,
					},
				},
			},
			eventType = 3,
			name = "[Windurst] Hollow King - Cataclysmic Blade",
			timeout = 0.35,
			uuid = "b51c5b8b-d000-7c0c-b23e-55aa9c5e37b7",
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
						actionLua = "self.used=true\nlocal e=TensorCore.mGetEntity(eventArgs.entityID)\nlocal v=e and e.pos\nlocal p=TensorCore.mGetPlayer()\nif not v or not p or not p.pos or not p.alive or math.abs(v.y+879)>1.5 then return end\n\n-- Argus covers the first disks. Choose one mirror once, then step across\n-- its rim into a pocket outside the opposite center's 30y final ring.\nlocal now=Now()\nlocal b=data.kapWindBurst\nif not b or now-b.at>1500 then b={at=now} data.kapWindBurst=b end\nif math.abs(math.abs(v.x-820)-15)>0.5 or math.abs(math.abs(v.z+820)-5)>0.5 then return end\nif v.z< -820 then b.north=v.x else b.south=v.x end\nif b.sign or not b.north or not b.south or math.abs(b.north+b.south-1640)>0.6 then return end\nlocal dx=b.north>820 and 1 or -1\nlocal x,z=820+11*dx,-836.7\nlocal sx,sz=820-16.5*dx,-826.8\nlocal a=(x-p.pos.x)^2+(z-p.pos.z)^2\nlocal c=(sx-p.pos.x)^2+(sz-p.pos.z)^2\nlocal north=a<=c\nif not north then x,z=sx,sz end\nb.sign=north and dx or -dx\nb.z=north and -825 or -815\nb.untilTime=now+eventArgs.channelTimeMax*1000+4310\nlocal y,ms,delayMs=v.y+0.07,eventArgs.channelTimeMax*1000+225,0\n\nlocal player=TensorCore.mGetPlayer()\nif not player or not player.alive or not player.pos or math.abs(player.pos.y-y)>2 or ms<=0 then return end\nlocal dx,dz=x-player.pos.x,z-player.pos.z\nlocal dist=math.sqrt(dx*dx+dz*dz)\nlocal f=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif dist>0.85 then\n    local len=math.min(dist,5.5)\n    local a,b=x-len*dx/dist,z-len*dz/dist\n    local h=TensorCore.getHeadingToTarget2(a,y,b,x,y,z)\n    local head=math.min(2,len*0.49)\n    TensorCore.getCachedDrawer(0xFF0000FF,0xFF0000FF,0xFF0000FF,0xFFFFFFFF,2):addTimedArrow(ms,a,y,b,h,len-head,head*0.4,head,head*1.14,delayMs,false,f)\nend\nTensorCore.getStaticFlatDrawer(0xD047F252):addTimedCircle(ms,x,y,z,0.82,delayMs,false,true,f)",
						conditions = 
						{
							
							{
								"d0134780-5239-f4cd-b965-f648bdecaac8",
								true,
							},
							
							{
								"400f1aac-d7ff-394d-9142-59c4410eec07",
								true,
							},
						},
						name = "Opening circles",
						uuid = "6e05d261-bf60-2149-aeb4-b2badb612f28",
						version = 2.2,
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
							1368,
						},
						name = "Windurst 1368",
						uuid = "d0134780-5239-f4cd-b965-f648bdecaac8",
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
						name = "Action IDs 49171",
						spellIDList = 
						{
							49171,
						},
						uuid = "400f1aac-d7ff-394d-9142-59c4410eec07",
						version = 5,
					},
				},
			},
			eventType = 3,
			name = "[Windurst] Hollow King - Burst first hits",
			timeout = 0.35,
			uuid = "ade252a5-4ed1-a331-a47a-4af979060914",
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
						actionLua = "self.used=true\nlocal e=TensorCore.mGetEntity(eventArgs.entityID)\nlocal v=e and e.pos\nlocal p=TensorCore.mGetPlayer()\nif not v or not p or not p.pos or not p.alive or math.abs(v.y+879)>1.5 then return end\n\nlocal b=data.kapWindBurst\nlocal now=Now()\nif not b or not b.sign or b.crossed or now-b.at>6100 or math.abs(v.z-b.z)>0.5 or (v.x-820)*b.sign<0 then return end\nb.crossed=true\nlocal north=b.z< -820\nlocal x,y,z=820+(north and 12.8 or 16.5)*b.sign,v.y+0.07,b.z-7.25\nlocal ms,delayMs=math.max(100,b.untilTime-now),0\n\nlocal player=TensorCore.mGetPlayer()\nif not player or not player.alive or not player.pos or math.abs(player.pos.y-y)>2 or ms<=0 then return end\nlocal dx,dz=x-player.pos.x,z-player.pos.z\nlocal dist=math.sqrt(dx*dx+dz*dz)\nlocal f=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif dist>0.85 then\n    local len=math.min(dist,5.5)\n    local a,b=x-len*dx/dist,z-len*dz/dist\n    local h=TensorCore.getHeadingToTarget2(a,y,b,x,y,z)\n    local head=math.min(2,len*0.49)\n    TensorCore.getCachedDrawer(0xFF0000FF,0xFF0000FF,0xFF0000FF,0xFFFFFFFF,2):addTimedArrow(ms,a,y,b,h,len-head,head*0.4,head,head*1.14,delayMs,false,f)\nend\nTensorCore.getStaticFlatDrawer(0xD047F252):addTimedCircle(ms,x,y,z,0.82,delayMs,false,true,f)",
						conditions = 
						{
							
							{
								"e527fc26-f668-9b23-a327-2c2991c5fa9f",
								true,
							},
							
							{
								"6f5d1288-50bf-bafd-bc59-78766104b0dc",
								true,
							},
						},
						name = "Enter the nearer cleared center",
						uuid = "2a312542-2ade-3809-af66-5bbb4f69b186",
						version = 2.2,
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
							1368,
						},
						name = "Windurst 1368",
						uuid = "e527fc26-f668-9b23-a327-2c2991c5fa9f",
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
						name = "Action IDs 49171",
						spellIDList = 
						{
							49171,
						},
						uuid = "6f5d1288-50bf-bafd-bc59-78766104b0dc",
						version = 5,
					},
				},
			},
			eventType = 2,
			name = "[Windurst] Hollow King - Burst move in",
			timeout = 0.35,
			uuid = "1c003525-5194-9d16-a7ff-8fd816f47de2",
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
						actionLua = "self.used=true\nlocal e=TensorCore.mGetEntity(eventArgs.entityID)\nlocal v=e and e.pos\nlocal p=TensorCore.mGetPlayer()\nif not v or not p or not p.pos or not p.alive or math.abs(v.y+879)>1.5 then return end\n\nlocal h=TensorCore.restoreHeading(v.h)\nif math.abs(math.abs(h)-0.7854)>0.04 then return end\nlocal b=data.kapWindBurst\nlocal wait=b and b.untilTime and b.untilTime-Now() or 0\nif wait<0 or wait>2300 then wait=0 end\n-- A nearby point inside the donut, clear of the opposite cone.\nlocal x,y,z=820+(h>0 and 3.2 or -3.2),v.y+0.07,-830\nlocal delayMs,ms=wait,eventArgs.channelTimeMax*1000-wait\n\nlocal player=TensorCore.mGetPlayer()\nif not player or not player.alive or not player.pos or math.abs(player.pos.y-y)>2 or ms<=0 then return end\nlocal dx,dz=x-player.pos.x,z-player.pos.z\nlocal dist=math.sqrt(dx*dx+dz*dz)\nlocal f=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif dist>0.85 then\n    local len=math.min(dist,5.5)\n    local a,b=x-len*dx/dist,z-len*dz/dist\n    local h=TensorCore.getHeadingToTarget2(a,y,b,x,y,z)\n    local head=math.min(2,len*0.49)\n    TensorCore.getCachedDrawer(0xFF0000FF,0xFF0000FF,0xFF0000FF,0xFFFFFFFF,2):addTimedArrow(ms,a,y,b,h,len-head,head*0.4,head,head*1.14,delayMs,false,f)\nend\nTensorCore.getStaticFlatDrawer(0xD047F252):addTimedCircle(ms,x,y,z,0.82,delayMs,false,true,f)",
						conditions = 
						{
							
							{
								"4d2a1568-9315-8f07-a610-68fbee0aa4f1",
								true,
							},
							
							{
								"3b1ddb87-9a9f-a00d-b28d-8287a3f079bb",
								true,
							},
						},
						name = "Front pocket on donut side",
						uuid = "75690f2b-ff05-12d5-be63-d1994a99d2ea",
						version = 2.2,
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
							1368,
						},
						name = "Windurst 1368",
						uuid = "4d2a1568-9315-8f07-a610-68fbee0aa4f1",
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
						name = "Action IDs 49159",
						spellIDList = 
						{
							49159,
						},
						uuid = "3b1ddb87-9a9f-a00d-b28d-8287a3f079bb",
						version = 5,
					},
				},
			},
			eventType = 3,
			name = "[Windurst] Hollow King - Twin Blaze",
			timeout = 0.35,
			uuid = "5a026f7a-a472-5df6-b05f-d887b5f1f922",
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
						actionLua = "self.used=true\nlocal e=TensorCore.mGetEntity(eventArgs.entityID)\nlocal v=e and e.pos\nif not v then return end\n\nTensorCore.getMoogleFlatDrawer():addTimedCircle(eventArgs.channelTimeMax*1000,v.x,v.y+0.08,v.z,6,0,false,true)",
						conditions = 
						{
							
							{
								"2e69c1d8-a059-9ca7-a4dc-08ff2118e3de",
								true,
							},
							
							{
								"60967e22-4e86-28c6-97ed-c5f8a63cbf5f",
								true,
							},
						},
						name = "Initial exaflare circles",
						uuid = "c9db5938-7abe-467c-b516-b2b7867149bb",
						version = 2.2,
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
							1368,
						},
						name = "Windurst 1368",
						uuid = "2e69c1d8-a059-9ca7-a4dc-08ff2118e3de",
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
						name = "Action IDs 49168",
						spellIDList = 
						{
							49168,
						},
						uuid = "60967e22-4e86-28c6-97ed-c5f8a63cbf5f",
						version = 5,
					},
				},
			},
			enabled = false,
			eventType = 3,
			name = "[Windurst] Hollow King - Cosmic Flame starts",
			timeout = 0.35,
			uuid = "a55d0b14-dc05-3280-961a-92dee30d8916",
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
						actionLua = "self.used=true\nlocal e=TensorCore.mGetEntity(eventArgs.entityID)\nlocal v=e and e.pos\nif not v then return end\n\nlocal h=math.sin(eventArgs.heading)\nif math.abs(h)<0.99 then return end\nlocal x=v.x+(h>0 and 8 or -8)\nif math.abs(x-820)>30 or math.abs(v.z+820)>18.2 then return end\nTensorCore.getMoogleFlatDrawer():addTimedCircle(2110,x,v.y+0.08,v.z,6,0,false,true)",
						conditions = 
						{
							
							{
								"93bffbdb-7cf2-c31d-b378-5fb752fe22a5",
								true,
							},
							
							{
								"0334f875-b028-eebb-899f-68988f31b624",
								true,
							},
						},
						name = "Next exaflare hit",
						uuid = "5a111825-168b-0bf8-916d-c28dc7996672",
						version = 2.2,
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
							1368,
						},
						name = "Windurst 1368",
						uuid = "93bffbdb-7cf2-c31d-b378-5fb752fe22a5",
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
						name = "Action IDs 49168, 49169",
						spellIDList = 
						{
							49168,
							49169,
						},
						uuid = "0334f875-b028-eebb-899f-68988f31b624",
						version = 5,
					},
				},
			},
			eventType = 2,
			name = "[Windurst] Hollow King - Cosmic Flame steps",
			timeout = 0.35,
			uuid = "3484f1e9-0556-37ad-883f-11e629f658a3",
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
						actionLua = "self.used=true\nlocal e=TensorCore.mGetEntity(eventArgs.entityID)\nlocal v=e and e.pos\nlocal p=TensorCore.mGetPlayer()\nif not v or not p or not p.pos or not p.alive or math.abs(v.y+879)>1.5 then return end\n\n-- Only show a correction if the player is in either locked 15y lane.\nlocal now=Now()\nlocal r=data.kapWindRay\nif not r or now-r.at>800 then r={at=now} data.kapWindRay=r end\nif math.abs(math.sin(v.h))>0.95 then r.row=v.z\nelseif math.abs(math.cos(v.h))>0.95 then r.col=v.x end\nif r.done or not r.row or not r.col then return end\nr.done=true\nlocal function adjust(a,center,min,max)\n    a=math.min(max,math.max(min,a))\n    if math.abs(a-center)>8.8 then return a end\n    local left,right=center-9.2,center+9.2\n    if left<min then return right end\n    if right>max then return left end\n    return a<center and left or right\nend\nlocal x,z=adjust(p.pos.x,r.col,792,848),adjust(p.pos.z,r.row,-838,-802)\nif math.abs(p.pos.x-r.col)>8.8 and math.abs(p.pos.z-r.row)>8.8 then return end\nlocal y,ms,delayMs=v.y+0.07,eventArgs.channelTimeMax*1000+245,0\ndata.kapWindRayEnd=now+ms\n\nlocal player=TensorCore.mGetPlayer()\nif not player or not player.alive or not player.pos or math.abs(player.pos.y-y)>2 or ms<=0 then return end\nlocal dx,dz=x-player.pos.x,z-player.pos.z\nlocal dist=math.sqrt(dx*dx+dz*dz)\nlocal f=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nif dist>0.85 then\n    local len=math.min(dist,5.5)\n    local a,b=x-len*dx/dist,z-len*dz/dist\n    local h=TensorCore.getHeadingToTarget2(a,y,b,x,y,z)\n    local head=math.min(2,len*0.49)\n    TensorCore.getCachedDrawer(0xFF0000FF,0xFF0000FF,0xFF0000FF,0xFFFFFFFF,2):addTimedArrow(ms,a,y,b,h,len-head,head*0.4,head,head*1.14,delayMs,false,f)\nend\nTensorCore.getStaticFlatDrawer(0xD047F252):addTimedCircle(ms,x,y,z,0.82,delayMs,false,true,f)",
						conditions = 
						{
							
							{
								"4d157d0a-1ccb-5cce-934f-e2c846ef33e6",
								true,
							},
							
							{
								"ad2ce09b-5043-3991-8f1e-3c2e6bd0d727",
								true,
							},
						},
						name = "Locked beam lanes",
						uuid = "4e033efe-3624-0242-bd48-e8d683a7bd1d",
						version = 2.2,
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
							1368,
						},
						name = "Windurst 1368",
						uuid = "4d157d0a-1ccb-5cce-934f-e2c846ef33e6",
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
						name = "Action IDs 49165",
						spellIDList = 
						{
							49165,
						},
						uuid = "ad2ce09b-5043-3991-8f1e-3c2e6bd0d727",
						version = 5,
					},
				},
			},
			eventType = 3,
			name = "[Windurst] Hollow King - Atomic Ray",
			timeout = 0.35,
			uuid = "4d91d1d1-11ea-7e12-af9f-9dd64a5b15a3",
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
						actionLua = "local statue=TensorCore.mGetEntity(eventArgs.sourceEntityID)\nlocal boss=TensorCore.mGetEntity(eventArgs.newTargetID)\nif not statue or not statue.pos or not boss or not boss.pos then\n self.used=true\n return\nend\nlocal p=statue.pos\nlocal left=p.x < -130\nlocal length=35\nif math.abs(p.z+486.5)<1 then\n length=left and 12 or 22\nelseif math.abs(p.z+471.5)<1 then\n length=left and 22 or 12\nend\nlocal red=GUI:ColorConvertFloat4ToU32(1.00,0.04,0.04,0.58)\nlocal outline=GUI:ColorConvertFloat4ToU32(1.00,0.10,0.10,0.98)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nlocal drawer=TensorCore.getCachedFlatDrawer(red,nil,red,outline,2,0,flags)\ndrawer:addTimedRect(\n 8700,p.x,boss.pos.y+0.03,p.z,length,8,\n TensorCore.convertHeading(p.h),\n 0,false,true,flags\n)\nself.used=true",
						conditions = 
						{
							
							{
								"42b83f6d-a73d-1f86-bd0d-9493ccd8f71f",
								true,
							},
							
							{
								"0b73370e-0f88-e31a-99cf-0b3a91201be0",
								true,
							},
							
							{
								"fa27f487-9a9b-0b5c-97f6-472ac8d7ae68",
								true,
							},
							
							{
								"e84dc4bd-1e64-68c2-a38a-684c5418f9c0",
								true,
							},
						},
						name = "Draw one pot lane through impact",
						uuid = "620f7dba-0c73-3ed0-b4dd-2c513f3cb774",
						version = 2.2,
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
							1203,
						},
						name = "Tender Valley",
						uuid = "42b83f6d-a73d-1f86-bd0d-9493ccd8f71f",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						comparator = 3,
						dequeueIfLuaFalse = true,
						eventArgType = 5,
						eventIntValue = 37,
						name = "Ancient Wrath tether",
						uuid = "0b73370e-0f88-e31a-99cf-0b3a91201be0",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 2,
						eventEntityContentID = 12802,
						name = "Blackened Statue",
						uuid = "fa27f487-9a9b-0b5c-97f6-472ac8d7ae68",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 2,
						eventArgType = 7,
						eventTargetContentID = 12801,
						name = "Yok Huy Attestant",
						uuid = "e84dc4bd-1e64-68c2-a38a-684c5418f9c0",
						version = 5,
					},
				},
			},
			eventType = 15,
			name = "[Tender Valley] Yok Huy Pot Lanes",
			uuid = "3f9cf0cb-b522-693c-812b-9014633bf004",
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
						actionLua = "local now=Now()\nlocal at=tonumber(eventArgs.startTime) or now\nif at<=0 or math.abs(now-at)>20000 then at=now end\nlocal finish=at+(tonumber(eventArgs.duration) or 3.3)*1000\nlocal life=math.max(100,math.floor(finish-now+150))\nlocal x=tonumber(eventArgs.x)\nlocal y=tonumber(eventArgs.y)\nlocal z=tonumber(eventArgs.z)\nlocal radius=tonumber(eventArgs.aoeLength)\nif not x or not y or not z or not radius then self.used=true return end\nlocal red=GUI:ColorConvertFloat4ToU32(1.00,0.04,0.04,0.58)\nlocal outline=GUI:ColorConvertFloat4ToU32(1.00,0.10,0.10,0.98)\nlocal flags=Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nlocal drawer=TensorCore.getCachedFlatDrawer(red,nil,red,outline,2,0,flags)\ndrawer:addTimedCircle(life,x,y+0.03,z,radius,0,false,true,flags)\nself.used=true",
						conditions = 
						{
							
							{
								"ac1f0edd-de7d-c342-8913-44c33a956dea",
								true,
							},
							
							{
								"70ce7603-a553-c2a6-88f9-b8c51d319d02",
								true,
							},
						},
						name = "Draw unsafe red circle",
						uuid = "4083ccde-7aa2-988e-b800-170db173754a",
						version = 2.2,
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
							1203,
						},
						name = "Tender Valley",
						uuid = "ac1f0edd-de7d-c342-8913-44c33a956dea",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.aoeID == 38539 or eventArgs.aoeID == 39221",
						dequeueIfLuaFalse = true,
						name = "Sun Toss or Tectonic Shift",
						uuid = "70ce7603-a553-c2a6-88f9-b8c51d319d02",
						version = 5,
					},
				},
			},
			enabled = false,
			eventType = 18,
			name = "[Tender Valley] Yok Huy Unsafe Circles",
			uuid = "67d6d262-11ff-5e65-b28c-7fb600e186a7",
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
						actionLua = "local state=data.tenderValleyLabyrinth\nif type(state)==\"table\" then\n for _,u in ipairs(state.drawUUIDs or {}) do if u then Argus.deleteTimedShape(u) end end\n for _,u in ipairs(state.textUUIDs or {}) do if u then AnyoneCore.removeTimedWorldText(u) end end\n state.drawUUIDs={}\n state.textUUIDs={}\n state.armedUntil=nil\n state.solved=false\n state.patternKey=nil\nend\nself.used=true",
						conditions = 
						{
							
							{
								"22cb8609-08bb-462c-9086-dd4e750db0f4",
								true,
							},
							
							{
								"589ec183-64e6-d478-99bb-fc63f87e219c",
								true,
							},
						},
						name = "Clear Labyrinth guides",
						uuid = "ff5ef6d0-92dd-f554-9814-4fb407dc78c2",
						version = 2.2,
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
						localMapIDList = 
						{
							1203,
						},
						name = "Tender Valley",
						uuid = "22cb8609-08bb-462c-9086-dd4e750db0f4",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nlocal s=data.tenderValleyLabyrinth\nreturn p~=nil and eventArgs.entityID==p.id and eventArgs.oldActiveAura1==746 and eventArgs.newActiveAura1~=746 and s~=nil and s.solved==true",
						dequeueIfLuaFalse = true,
						name = "Self lost Greatest Curse aura",
						uuid = "589ec183-64e6-d478-99bb-fc63f87e219c",
						version = 5,
					},
				},
			},
			eventType = 25,
			name = "[Tender Valley] Greatest Curse Cleanup",
			uuid = "386787ac-25ae-598c-abac-1daf505c23dc",
			version = 2.1,
		},
	},
	
	{
		data = 
		{
			displayPath = "",
			name = "Necron",
			uuid = "753d55a2-5bc7-62b0-baf8-f16358336b15",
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
						actionLua = "local id = tonumber(eventArgs.spellID)\nlocal hits = (id == 45167) and 2 or 4\ndata.necronMultiBlightCalls = {\n    remaining = hits,\n    armedAt = Now(),\n    sourceSpellID = id,\n}\nself.used = true",
						conditions = 
						{
							
							{
								"34238a05-d0b8-da81-83a9-4d146349cc7b",
								true,
							},
							
							{
								"f688b46c-3be6-7f56-af5c-8a481dcc21a4",
								true,
							},
						},
						name = "Arm call sequence",
						uuid = "d252e9e4-d0bf-c0ff-86a2-8ba29e2c8e31",
						version = 2.2,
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
							1295,
						},
						name = "Normal Necron",
						uuid = "34238a05-d0b8-da81-83a9-4d146349cc7b",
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
						name = "Multi-hit Season cast",
						spellIDList = 
						{
							45166,
							45167,
							45168,
						},
						uuid = "f688b46c-3be6-7f56-af5c-8a481dcc21a4",
						version = 5,
					},
				},
			},
			displayPath = "Necron",
			eventType = 3,
			name = "[Necron Normal] Arm Second / Fourth Season calls",
			timeout = 2,
			uuid = "82bc42e8-13c4-4b91-bb17-9a2a4ff6521b",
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
						aType = "Alert",
						alertDuration = 1800,
						alertPriority = 2,
						alertScale = 1,
						alertTTS = true,
						alertText = "FAR",
						conditions = 
						{
							
							{
								"8c4bffaa-1d82-1e0f-be37-4cc4771580dd",
								true,
							},
							
							{
								"0e554cc8-30f8-d9ec-a85a-dc4f1da9378d",
								true,
							},
							
							{
								"27a67f0c-e044-9383-b460-317506bbceb5",
								true,
							},
						},
						name = "FAR safe call",
						uuid = "30678fd6-e8c7-1085-bddc-518fc24ab1c8",
						version = 2.2,
					},
				},
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local state = data.necronMultiBlightCalls\nif state ~= nil and state.remaining ~= nil and state.remaining > 0 then\n    state.remaining = state.remaining - 1\n    if state.remaining <= 0 then\n        data.necronMultiBlightCalls = nil\n    end\nend\nself.used = true",
						conditions = 
						{
							
							{
								"8c4bffaa-1d82-1e0f-be37-4cc4771580dd",
								true,
							},
							
							{
								"0e554cc8-30f8-d9ec-a85a-dc4f1da9378d",
								true,
							},
							
							{
								"27a67f0c-e044-9383-b460-317506bbceb5",
								true,
							},
						},
						name = "Advance sequence",
						uuid = "1f2bb215-8a99-a957-a824-3cc06580e8df",
						version = 2.2,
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
							1295,
						},
						name = "Normal Necron",
						uuid = "8c4bffaa-1d82-1e0f-be37-4cc4771580dd",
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
						name = "Circle hit — FAR safe",
						spellIDList = 
						{
							45181,
						},
						uuid = "0e554cc8-30f8-d9ec-a85a-dc4f1da9378d",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local state = data.necronMultiBlightCalls\nif state == nil or state.remaining == nil or state.remaining <= 0 or state.armedAt == nil then\n    return false\nend\nif TimeSince(state.armedAt) > 30000 then\n    return false\nend\nreturn true",
						dequeueIfLuaFalse = true,
						name = "Multi-hit sequence armed",
						uuid = "27a67f0c-e044-9383-b460-317506bbceb5",
						version = 5,
					},
				},
			},
			displayPath = "Necron",
			eventType = 3,
			name = "[Necron Normal] Multi-hit safe FAR + TTS",
			throttleTime = 150,
			timeout = 2,
			uuid = "bf05297c-715b-d9e9-889d-f0a2bff2485a",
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
						aType = "Alert",
						alertDuration = 1800,
						alertPriority = 2,
						alertScale = 1,
						alertTTS = true,
						alertText = "IN",
						conditions = 
						{
							
							{
								"efcc6f41-a07f-7475-9a73-9cc2e32c7c1c",
								true,
							},
							
							{
								"2947b2a7-228e-e764-890f-c379e0342095",
								true,
							},
							
							{
								"63a8b418-1706-7b02-bec6-3d154a30d44a",
								true,
							},
						},
						name = "IN safe call",
						uuid = "050e4726-e710-5ef5-9370-f7b5f3b76172",
						version = 2.2,
					},
				},
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local state = data.necronMultiBlightCalls\nif state ~= nil and state.remaining ~= nil and state.remaining > 0 then\n    state.remaining = state.remaining - 1\n    if state.remaining <= 0 then\n        data.necronMultiBlightCalls = nil\n    end\nend\nself.used = true",
						conditions = 
						{
							
							{
								"efcc6f41-a07f-7475-9a73-9cc2e32c7c1c",
								true,
							},
							
							{
								"2947b2a7-228e-e764-890f-c379e0342095",
								true,
							},
							
							{
								"63a8b418-1706-7b02-bec6-3d154a30d44a",
								true,
							},
						},
						name = "Advance sequence",
						uuid = "5938ce1b-c31b-25dd-9695-9915b19d8314",
						version = 2.2,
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
							1295,
						},
						name = "Normal Necron",
						uuid = "efcc6f41-a07f-7475-9a73-9cc2e32c7c1c",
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
						name = "Donut hit — IN safe",
						spellIDList = 
						{
							45182,
						},
						uuid = "2947b2a7-228e-e764-890f-c379e0342095",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local state = data.necronMultiBlightCalls\nif state == nil or state.remaining == nil or state.remaining <= 0 or state.armedAt == nil then\n    return false\nend\nif TimeSince(state.armedAt) > 30000 then\n    return false\nend\nreturn true",
						dequeueIfLuaFalse = true,
						name = "Multi-hit sequence armed",
						uuid = "63a8b418-1706-7b02-bec6-3d154a30d44a",
						version = 5,
					},
				},
			},
			displayPath = "Necron",
			eventType = 3,
			name = "[Necron Normal] Multi-hit safe IN + TTS",
			throttleTime = 150,
			timeout = 2,
			uuid = "7f31db29-d6d3-d708-8074-fc0c3c2b7935",
			version = 2.1,
		},
	},
	
	{
		data = 
		{
			displayPath = "",
			name = "Mistwake",
			uuid = "6e0213d3-372c-94cf-9940-1a116ed1f069",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Mistwake",
			name = "Amdusias",
			uuid = "39c5fdd1-40cb-98bd-a286-2a5c30811f00",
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
						actionLua = "local s = data.mistwake_amdusias\nif not s then\n    s = {cleaves = {}, lanes = {}, overrides = {}, nextLane = 1}\n    data.mistwake_amdusias = s\nend\nif s.version ~= 2 then\n    s.version = 2\n\n    function s:suppress(id)\n        if not self.overrides[id] then\n            local entry = {label = \"Mistwake Amdusias replacement\", source = \"Casual content\"}\n            self.overrides[id] = {\n                previous = MoogleTelegraphs.Settings.aoeIDUserBlacklist[id],\n                installed = entry\n            }\n            MoogleTelegraphs.Settings.aoeIDUserBlacklist[id] = entry\n        end\n    end\n\n    function s:restore(id)\n        local entry = self.overrides[id]\n        if entry then\n            if MoogleTelegraphs.Settings.aoeIDUserBlacklist[id] == entry.installed then\n                MoogleTelegraphs.Settings.aoeIDUserBlacklist[id] = entry.previous\n            end\n            self.overrides[id] = nil\n        end\n    end\n\n\n    function s:hidePreview()\n        if not self.previewTypes then\n            local zero = Argus.getActionAOEType(45348, 0)\n            local one = Argus.getActionAOEType(45348, 1)\n            if zero ~= nil and one ~= nil then\n                self.previewTypes = {zero = zero, one = one}\n                Argus.setActionAOEType(45348, 0, 0)\n                Argus.setActionAOEType(45348, 1, 0)\n            end\n        end\n    end\n\n    function s:restorePreview()\n        local previous = self.previewTypes\n        if previous then\n            if Argus.getActionAOEType(45348, 0) == 0 then\n                Argus.setActionAOEType(45348, 0, previous.zero)\n            end\n            if Argus.getActionAOEType(45348, 1) == 0 then\n                Argus.setActionAOEType(45348, 1, previous.one)\n            end\n            self.previewTypes = nil\n        end\n    end\n\n    function s:clearLanes()\n        for i = #self.lanes, 1, -1 do\n            local lane = self.lanes[i]\n            if lane.draw then Argus.deleteTimedShape(lane.draw) end\n            if lane.label then Argus.deleteTimedShape(lane.label) end\n            if lane.arrow then Argus.deleteTimedShape(lane.arrow) end\n            self.lanes[i] = nil\n        end\n        self.pendingLane = nil\n        self.chargingEntity = nil\n        self.nextLane = 1\n        self.firstAt = nil\n        self.lastAt = nil\n        self:restore(45348)\n        self:restorePreview()\n    end\n\n    function s:cleanup()\n        self:clearLanes()\n        for entityID, cleave in pairs(self.cleaves) do\n            if cleave.draw then Argus.deleteTimedShape(cleave.draw) end\n            self.cleaves[entityID] = nil\n        end\n        for id in pairs(self.overrides) do self:restore(id) end\n    end\nend\n\nlocal now = Now()\nif eventArgs.aoeID == 45348 then\n    -- The preview AOE position is the destination, not the rectangle origin.\n    -- Keep the original preview order and fixed world endpoints.\n    s:hidePreview()\n    local order = #s.lanes + 1\n    local heading = TensorCore.convertHeading(eventArgs.heading)\n    local length, width = eventArgs.aoeLength, eventArgs.aoeWidth\n    local x = eventArgs.x - math.sin(heading) * length\n    local z = eventArgs.z - math.cos(heading) * length\n    -- Retain lanes until the charge animation finishes.\n    -- A long orphan expiry protects against a missing wipe/map cleanup only.\n    local lifetime = 600000\n    local alpha = order == s.nextLane and 0.42 or 0.16\n    local fill = GUI:ColorConvertFloat4ToU32(1, 0.03, 0.03, alpha)\n    local outline = GUI:ColorConvertFloat4ToU32(1, 0.08, 0.08, 0.9)\n    local drawer = TensorCore.getCachedDrawer(fill, nil, fill, outline, 2)\n    local lane = {\n        x = x, y = eventArgs.y, z = z, heading = heading,\n        length = length, width = width,\n        endX = eventArgs.x, endZ = eventArgs.z\n    }\n    lane.draw = drawer:addTimedRect(lifetime, x, lane.y, z,\n        length, width, heading, 0, false, true)\n    if not s.numberDrawer then\n        s.numberDrawer = TensorCore.getStaticDrawer(GUI:ColorConvertFloat4ToU32(1, 1, 1, 1))\n    end\n    lane.numberTexture = [[C:\\MINIONAPP\\Bots\\FFXIVMinion64\\LuaMods\\MadaoCore\\img\\]] .. order .. \".png\"\n    lane.numberExpires = now + lifetime\n    s.lanes[order] = lane\n    if lane.draw then s:suppress(45348) end\nelse\n    -- Both Thunderclap variants are 300-degree cones.\n    -- The AOE heading already includes the front/back reversal.\n    -- The fixed snapshot must not follow the helper's misleading live facing.\n    local previous = s.cleaves[eventArgs.entityID]\n    if previous and previous.draw then Argus.deleteTimedShape(previous.draw) end\n    local lifetime = math.max(1, math.floor(\n        eventArgs.startTime + eventArgs.duration * 1000 + 1000 - now))\n    local drawer = TensorCore.getMoogleDrawer()\n    local uuid = drawer:addTimedCone(lifetime,\n        eventArgs.x, eventArgs.y, eventArgs.z, eventArgs.aoeLength,\n        math.rad(300), TensorCore.convertHeading(eventArgs.heading),\n        0, false, true)\n    if uuid then\n        s.cleaves[eventArgs.entityID] = {draw = uuid, id = eventArgs.aoeID}\n        s:suppress(eventArgs.aoeID)\n    end\nend\nself.used = true",
						conditions = 
						{
							
							{
								"3ef36889-8912-2c61-a7ae-79a6178eb93b",
								true,
							},
							
							{
								"3398d180-9bd7-2712-befc-1e6f207eef36",
								true,
							},
						},
						name = "[Mistwake] Amdusias cleaves and numbered dashes",
						uuid = "23b223b4-41cc-e097-8ec3-1d3f17e1258c",
						version = 2.2,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1314,
						name = "Mistwake",
						uuid = "3ef36889-8912-2c61-a7ae-79a6178eb93b",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.aoeID == 45337 or eventArgs.aoeID == 45342 or eventArgs.aoeID == 45348",
						dequeueIfLuaFalse = true,
						name = "Thunderclap / dash preview",
						uuid = "3398d180-9bd7-2712-befc-1e6f207eef36",
						version = 5,
					},
				},
			},
			displayPath = "Mistwake/Amdusias",
			eventType = 18,
			name = "[Mistwake] Amdusias cleaves and numbered dashes",
			timeout = 1,
			uuid = "266299b4-0989-e1db-b8f6-e6647635214f",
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
						actionLua = "local s = data.mistwake_amdusias\nif not s then\n    s = {cleaves = {}, lanes = {}, overrides = {}, nextLane = 1}\n    data.mistwake_amdusias = s\nend\nif s.version ~= 2 then\n    s.version = 2\n\n    function s:suppress(id)\n        if not self.overrides[id] then\n            local entry = {label = \"Mistwake Amdusias replacement\", source = \"Casual content\"}\n            self.overrides[id] = {\n                previous = MoogleTelegraphs.Settings.aoeIDUserBlacklist[id],\n                installed = entry\n            }\n            MoogleTelegraphs.Settings.aoeIDUserBlacklist[id] = entry\n        end\n    end\n\n    function s:restore(id)\n        local entry = self.overrides[id]\n        if entry then\n            if MoogleTelegraphs.Settings.aoeIDUserBlacklist[id] == entry.installed then\n                MoogleTelegraphs.Settings.aoeIDUserBlacklist[id] = entry.previous\n            end\n            self.overrides[id] = nil\n        end\n    end\n\n\n    function s:hidePreview()\n        if not self.previewTypes then\n            local zero = Argus.getActionAOEType(45348, 0)\n            local one = Argus.getActionAOEType(45348, 1)\n            if zero ~= nil and one ~= nil then\n                self.previewTypes = {zero = zero, one = one}\n                Argus.setActionAOEType(45348, 0, 0)\n                Argus.setActionAOEType(45348, 1, 0)\n            end\n        end\n    end\n\n    function s:restorePreview()\n        local previous = self.previewTypes\n        if previous then\n            if Argus.getActionAOEType(45348, 0) == 0 then\n                Argus.setActionAOEType(45348, 0, previous.zero)\n            end\n            if Argus.getActionAOEType(45348, 1) == 0 then\n                Argus.setActionAOEType(45348, 1, previous.one)\n            end\n            self.previewTypes = nil\n        end\n    end\n\n    function s:clearLanes()\n        for i = #self.lanes, 1, -1 do\n            local lane = self.lanes[i]\n            if lane.draw then Argus.deleteTimedShape(lane.draw) end\n            if lane.label then Argus.deleteTimedShape(lane.label) end\n            if lane.arrow then Argus.deleteTimedShape(lane.arrow) end\n            self.lanes[i] = nil\n        end\n        self.pendingLane = nil\n        self.chargingEntity = nil\n        self.nextLane = 1\n        self.firstAt = nil\n        self.lastAt = nil\n        self:restore(45348)\n        self:restorePreview()\n    end\n\n    function s:cleanup()\n        self:clearLanes()\n        for entityID, cleave in pairs(self.cleaves) do\n            if cleave.draw then Argus.deleteTimedShape(cleave.draw) end\n            self.cleaves[entityID] = nil\n        end\n        for id in pairs(self.overrides) do self:restore(id) end\n    end\nend\n\n-- Bio II resolves well before the first preview: suppress the native\n-- full-length arrow omens early, and begin a fresh numbered sequence.\nif eventArgs.spellID == 45344 then\n    s:clearLanes()\n    s:hidePreview()\nelseif eventArgs.spellID == 45347 then\n    -- 45347 starts movement. Keep the lane until animation 3201 ends.\n    if s.lanes[s.nextLane] then\n        s.pendingLane = s.nextLane\n        s.chargingEntity = eventArgs.entityID\n    end\nelse\n    local cleave = s.cleaves[eventArgs.entityID]\n    if cleave and cleave.id == eventArgs.spellID then\n        if cleave.draw then Argus.deleteTimedShape(cleave.draw) end\n        s.cleaves[eventArgs.entityID] = nil\n        local remaining = false\n        for _, other in pairs(s.cleaves) do\n            if other.id == eventArgs.spellID then remaining = true break end\n        end\n        if not remaining then s:restore(eventArgs.spellID) end\n    end\nend\nself.used = true",
						conditions = 
						{
							
							{
								"08230b69-d413-7315-9218-c4726005104b",
								true,
							},
							
							{
								"81a63ea7-a02a-7c8a-8bb7-3ef985987e8e",
								true,
							},
						},
						name = "[Mistwake] Amdusias resolve draws",
						uuid = "7e23c44e-6a0c-6fab-8797-6985751e376e",
						version = 2.2,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1314,
						name = "Mistwake",
						uuid = "08230b69-d413-7315-9218-c4726005104b",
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
						name = "Thunderclap / Bio II / charge",
						spellIDList = 
						{
							45337,
							45342,
							45344,
							45347,
						},
						uuid = "81a63ea7-a02a-7c8a-8bb7-3ef985987e8e",
						version = 5,
					},
				},
			},
			displayPath = "Mistwake/Amdusias",
			eventType = 2,
			name = "[Mistwake] Amdusias resolve draws",
			timeout = 1,
			uuid = "7814e2e9-7c41-2c4c-8e97-2b0fddcab13a",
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
						actionLua = "local s = eventArgs.oldData.mistwake_amdusias\nif s then s:cleanup() end\nself.used = true",
						name = "[Mistwake] Amdusias wipe cleanup",
						uuid = "2d7b00c1-cfe5-f8ed-aa4a-59933bc9bc08",
						version = 2.2,
					},
				},
			},
			conditions = 
			{
			},
			displayPath = "Mistwake/Amdusias",
			eventType = 9,
			name = "[Mistwake] Amdusias wipe cleanup",
			timeout = 1,
			uuid = "4b7fcdf4-41ba-ffd0-ae05-d41fe33c565a",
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
						actionLua = "local s = data.mistwake_amdusias\nif s then s:cleanup() data.mistwake_amdusias = nil end\nself.used = true",
						name = "[Mistwake] Amdusias map cleanup",
						uuid = "6181d3af-bd06-9a91-af68-74e070274c5d",
						version = 2.2,
					},
				},
			},
			conditions = 
			{
			},
			displayPath = "Mistwake/Amdusias",
			eventType = 11,
			name = "[Mistwake] Amdusias map cleanup",
			timeout = 1,
			uuid = "8f776a25-01dc-bc64-a3e6-3b7612d78de5",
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
						actionLua = "local s = data.mistwake_amdusias\nlocal index = s.pendingLane\nlocal lane = s.lanes[index]\nif lane then\n    if lane.draw then Argus.deleteTimedShape(lane.draw) lane.draw = nil end\n    if lane.label then Argus.deleteTimedShape(lane.label) lane.label = nil end\n    if lane.arrow then Argus.deleteTimedShape(lane.arrow) lane.arrow = nil end\n    s.nextLane = index + 1\n    s.pendingLane = nil\n    s.chargingEntity = nil\n    local following = s.lanes[s.nextLane]\n    if following and following.draw then\n        local fill = GUI:ColorConvertFloat4ToU32(1, 0.03, 0.03, 0.42)\n        local outline = GUI:ColorConvertFloat4ToU32(1, 0.08, 0.08, 0.9)\n        TensorCore.getCachedDrawer(fill, nil, fill, outline, 2):updateTimedRect(\n            following.draw, 600000, following.x, following.y, following.z,\n            following.length, following.width, following.heading, 0, false, true)\n    elseif not following then\n        s:clearLanes()\n    end\nend\nself.used = true",
						conditions = 
						{
							
							{
								"62dc8463-1d33-9a1a-88eb-9f64ea30b0ce",
								true,
							},
							
							{
								"4031e4aa-f51b-533f-8a6d-e7c2d94174db",
								true,
							},
							
							{
								"54e008e1-4fab-52bf-99ec-6e072278d6ac",
								true,
							},
							
							{
								"2bcddc18-3086-ecb9-ac38-92436bca7927",
								true,
							},
						},
						name = "Remove completed charge lane",
						uuid = "a10cfbfe-8399-a56b-900a-454c984ad525",
						version = 2.2,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1314,
						name = "Mistwake",
						uuid = "62dc8463-1d33-9a1a-88eb-9f64ea30b0ce",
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
						eventIntValue = 1,
						name = "Movement slot",
						uuid = "4031e4aa-f51b-533f-8a6d-e7c2d94174db",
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
						eventIntValue = 3201,
						name = "Charge animation ended",
						uuid = "54e008e1-4fab-52bf-99ec-6e072278d6ac",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local s = data.mistwake_amdusias\nreturn s and s.pendingLane ~= nil and s.chargingEntity == eventArgs.entityID",
						name = "Matching pending charge",
						uuid = "2bcddc18-3086-ecb9-ac38-92436bca7927",
						version = 5,
					},
				},
			},
			displayPath = "Mistwake/Amdusias",
			eventType = 23,
			name = "[Mistwake] Amdusias charge completion",
			timeout = 1,
			uuid = "964427a5-ee16-9177-9db6-2d23414d951b",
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
						actionLua = "local s = data.mistwake_amdusias\nlocal now = Now()\n-- Screen-facing textures have no timed API. Draw only active charge labels.\nfor i = s.nextLane, #s.lanes do\n    local lane = s.lanes[i]\n    if lane.draw and lane.numberTexture and now < lane.numberExpires then\n        s.numberDrawer:addScreenFacingTexture(\n            lane.endX, lane.y + 1.5, lane.endZ, 0,\n            lane.numberTexture, 0, 0, 0.78, 1)\n    end\nend\nself.used = true",
						conditions = 
						{
							
							{
								"24e9b166-5b22-d78a-8b61-36e68f99dfad",
								true,
							},
							
							{
								"4f14e0a7-5eb4-40a8-adfa-caa1a5905876",
								true,
							},
						},
						name = "Small upright numbers",
						uuid = "6af966c9-804b-f369-94b1-d5c05dffa6e7",
						version = 2.2,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						localmapid = 1314,
						name = "Mistwake",
						uuid = "24e9b166-5b22-d78a-8b61-36e68f99dfad",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local s = data.mistwake_amdusias\nreturn s ~= nil and s.numberDrawer ~= nil and s.lanes[s.nextLane] ~= nil",
						name = "Active charge numbers",
						uuid = "4f14e0a7-5eb4-40a8-adfa-caa1a5905876",
						version = 5,
					},
				},
			},
			displayPath = "Mistwake/Amdusias",
			eventType = 12,
			name = "[Mistwake] Amdusias upright numbers",
			timeout = 1,
			uuid = "d4bdb6c2-7d3f-7d97-ba46-28089dff4a0b",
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
						aType = "Misc",
						conditions = 
						{
							
							{
								"36d72afc-9303-48db-9f14-d7ae2230cc5d",
								true,
							},
							
							{
								"78748562-a005-36c8-b921-b35660e496a7",
								true,
							},
							
							{
								"6b54162a-afe3-ad61-9ce1-f2021f2173da",
								true,
							},
							
							{
								"423603e8-1ab8-5059-aed8-e0632c3d6fdb",
								true,
							},
						},
						name = "Target Alexander or open generator",
						setTarget = true,
						targetType = "Detection Target",
						uuid = "0e2f2c44-0775-fa6b-b0bd-fb6939864538",
						version = 2.2,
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
							1368,
						},
						name = "Windurst 1368",
						uuid = "36d72afc-9303-48db-9f14-d7ae2230cc5d",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 7,
						dequeueIfLuaFalse = true,
						name = "In combat",
						uuid = "78748562-a005-36c8-b921-b35660e496a7",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local K=TensorCore\nlocal p=K.mGetPlayer()\nif not p or not p.alive or not p.pos then return false end\nlocal v=p.pos\nif math.abs(v.y+450)>3 or math.abs(v.x)>28 or math.abs(v.z-360)>28 then return false end\nlocal t=K.mGetTarget()\nif not t then return true end\n-- Leave allies, resurrection targets and other deliberate selections alone.\nif t.contentid~=14529 and t.contentid~=14530 then return false end\nif not t.alive or not t.targetable or not t.attackable then return true end\nif t.contentid==14529 then\n    return Argus.getEntityModel(t.id)~=19804 or K.hasBuff(t,5376)\nend\nif Argus.getEntityModel(t.id)~=19805 then return true end\nlocal s=data.kaptinWind1368\nlocal untilTime=s and s.shield and s.shield[t.id]\nreturn (untilTime and Now()<untilTime) or (t.castinginfo and t.castinginfo.channelingid==50686) or K.hasBuff(t,5377)",
						dequeueIfLuaFalse = true,
						name = "Need a vulnerable target",
						uuid = "6b54162a-afe3-ad61-9ce1-f2021f2173da",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local id=eventArgs.detectionTargetID\nif not id then return false end\nlocal K=TensorCore\nlocal e=K.mGetEntity(id)\nif not e or (e.contentid~=14529 and e.contentid~=14530) then return false end\nif not e.alive or not e.targetable or not e.attackable or not e.pos then return false end\nlocal t=K.mGetTarget()\nif t and t.id==id then return false end\nlocal q=e.pos\nif math.abs(q.y+450)>3 or math.abs(q.x)>28 or math.abs(q.z-360)>28 then return false end\nif e.contentid==14529 then\n    return Argus.getEntityModel(id)==19804 and not K.hasBuff(e,5376)\nend\nif Argus.getEntityModel(id)~=19805 or math.abs(q.x)>16 or math.abs(q.z-360)>16 then return false end\nlocal s=data.kaptinWind1368\nlocal untilTime=s and s.shield and s.shield[id]\nreturn not ((untilTime and Now()<untilTime) or (e.castinginfo and e.castinginfo.channelingid==50686) or K.hasBuff(e,5377))",
						dequeueIfLuaFalse = true,
						name = "Exposed boss or generator",
						uuid = "f405813f-6434-9ce3-91a8-9c78da89ff52",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Filter",
						conditions = 
						{
							
							{
								"f405813f-6434-9ce3-91a8-9c78da89ff52",
								true,
							},
						},
						dequeueIfLuaFalse = true,
						filterTargetType = "Enemy",
						name = "Exposed boss or generator nearest",
						partyTargetContentID = 14530,
						uuid = "423603e8-1ab8-5059-aed8-e0632c3d6fdb",
						version = 5,
					},
				},
			},
			name = "[Windurst] Alexander - Boss and unshielded generators",
			throttleTime = 300,
			timeout = 0.25,
			uuid = "4950f42b-23da-c380-a68c-990b5d25846d",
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
						actionLua = "self.used=true\nlocal s=data.kWindProm\nlocal a=s and s.split\nif not a or a.closed or not s.showPlatform then return end\nlocal now=Now()\nif now>=a.stop then s.split=nil return end\nlocal w,h=GUI:GetScreenSize()\nGUI:SetNextWindowPos(w*0.50,h*0.30,GUI.SetCond_Appearing,0.5,0.5)\nlocal visible,open=GUI:Begin(\"Promathia - your alliance##KaptinWindSplit\",true,GUI.WindowFlags_AlwaysAutoResize+GUI.WindowFlags_NoCollapse+GUI.WindowFlags_NoFocusOnAppearing)\nlocal letter\nif visible then\n    if GUI:Button(\"A   NW\",76,31) then letter=\"A\" end\n    GUI:SameLine()\n    if GUI:Button(\"B   S\",76,31) then letter=\"B\" end\n    GUI:SameLine()\n    if GUI:Button(\"C   NE\",76,31) then letter=\"C\" end\nend\nGUI:End()\nif not open then a.closed=true return end\nif letter then\n    a.letter=letter\n    a.closed=true\n    if a.started then s.showPlatform(now) end\nend",
						conditions = 
						{
							
							{
								"c8016b45-c208-0b03-bbcd-9e51d7e0478f",
								true,
							},
						},
						name = "Select A, B or C during Comet or False Genesis",
						uuid = "934ce78b-c671-3fbd-887c-10f9fe339c84",
						version = 2.2,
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
						localMapIDList = 
						{
							1368,
						},
						name = "Windurst",
						uuid = "c8016b45-c208-0b03-bbcd-9e51d7e0478f",
						version = 5,
					},
				},
			},
			eventType = 13,
			name = "[Windurst] Promathia - Choose alliance platform",
			uuid = "a2083883-1d00-ad55-a147-2166564b6b87",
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
						actionLua = "self.used=true\nlocal n=eventArgs.markerID\nif n<691 or n>698 or eventArgs.entityContentID~=14529 then return end\n-- The rotating fan's start and direction are known before the helpers spawn.\nlocal k=(n-691)%4\nlocal h=k==0 and math.pi or k==1 and 0 or k==2 and math.pi/2 or 3*math.pi/2\nlocal dir=n<695 and -1 or 1\nlocal s=data.kaptinWind1368\nif s and s.firstFan then Argus.deleteTimedShape(s.firstFan) end\nif data.kapAlexFan then Argus.deleteTimedShape(data.kapAlexFan) end\nlocal K=TensorCore\nlocal tag=K.getMoogleDrawer():addTimedCone(13200,0,-450,360,45,math.pi/2,h,0,false,true)\nif s then s.firstFan=tag else data.kapAlexFan=tag end\n-- Amber outline is the next step, not another simultaneous hit.\nK.getCachedDrawer(0,0,0,0xBB38CBFF,1.6):addTimedCone(13200,0,-450,360,45,math.pi/2,K.convertHeading(h+dir*math.pi/9),0,false,true)",
						conditions = 
						{
							
							{
								"b2a3ba77-2f29-7a09-af9d-668482a09184",
								true,
							},
							
							{
								"31eca77e-f9f0-b5d3-b0a2-cc6e46a2564d",
								true,
							},
						},
						name = "Show first fan and next turn",
						uuid = "73614541-9002-9c34-b082-1d0efd5fcc32",
						version = 2.2,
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
							1368,
						},
						name = "Windurst",
						uuid = "b2a3ba77-2f29-7a09-af9d-668482a09184",
						version = 5,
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
							691,
							692,
							693,
							694,
							695,
							696,
							697,
							698,
						},
						name = "Fan markers",
						uuid = "31eca77e-f9f0-b5d3-b0a2-cc6e46a2564d",
						version = 5,
					},
				},
			},
			eventType = 4,
			name = "[Windurst] Alexander - Opening fan and rotation",
			timeout = 0.35,
			uuid = "f704a241-f5a7-98a4-80be-596afbaa58ec",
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
						actionLua = "self.used=true\nif eventArgs.isTargetable or eventArgs.entityContentID~=14530 then return end\nlocal s=data.kaptinWind1368\nif not s then return end\nlocal id=eventArgs.entityID\nif s.shield then s.shield[id]=nil end\nlocal q=s.shocks\nif not q or not q.items[id] or q.ends<=Now() then return end\nlocal mark=q.items[id].mark\nif mark then Argus.deleteTimedShape(mark) end\nif q.items[id].center then Argus.deleteTimedShape(q.items[id].center) end\nq.items[id]=nil\nif q.pick~=id then return end\nq.pick=nil q.cost=nil\n-- Losing a casting generator cancels its donut. Do not send the player\n-- running across the arena when they are already clear of the surviving AOEs.\ns.hide()\nlocal p=TensorCore.mGetPlayer()\nif not p or not p.pos then return end\nlocal x,z=p.pos.x,p.pos.z\nlocal hit=false\nfor _,v in pairs(q.items) do\n    local d=(x-v.x)^2+(z-v.z)^2\n    if (v.ring and d>=6.5^2 and d<=18.5^2) or (not v.ring and d<=7.5^2) then hit=true end\nend\nif not hit then return end\nlocal score,tx,tz=math.huge\nfor a=-23,23,2 do for b=337,383,2 do\n    local distance=(x-a)^2+(z-b)^2\n    if distance<score then\n        local safe=true\n        for _,v in pairs(q.items) do\n            local d=(a-v.x)^2+(b-v.z)^2\n            if (v.ring and d>5.5^2 and d<19.5^2) or (not v.ring and d<8.5^2) then safe=false break end\n        end\n        if safe then score,tx,tz=distance,a,b end\n    end\nend end\nif tx then s.go(tx,-450,tz,q.ends-Now()) end",
						conditions = 
						{
							
							{
								"ba3f6869-d797-03a1-9e1d-7e3bf1424d3f",
								true,
							},
							
							{
								"3778b3ef-78bc-dec2-b47d-6aa32bcc60a1",
								true,
							},
						},
						name = "Retire interrupted casts",
						uuid = "302f01a9-ca6b-51a8-a3eb-d03448c030f6",
						version = 2.2,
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
							1368,
						},
						name = "Windurst",
						uuid = "ba3f6869-d797-03a1-9e1d-7e3bf1424d3f",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 2,
						eventEntityContentID = 14530,
						name = "Encounter entity",
						uuid = "3778b3ef-78bc-dec2-b47d-6aa32bcc60a1",
						version = 5,
					},
				},
			},
			eventType = 26,
			name = "[Windurst] Alexander - Cancel defeated generators",
			timeout = 0.35,
			uuid = "0593490e-72db-b32a-a25e-0392b9261ab1",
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
						aType = "Alert",
						alertDuration = 3400,
						alertText = "Alexander  •  Raidwide",
						conditions = 
						{
							
							{
								"927c5784-f70f-4b4b-8463-86f048ab84dd",
								true,
							},
							
							{
								"a622bc3d-d4ff-57db-a77f-c489ac2d13f4",
								true,
							},
						},
						name = "Raidwide damage",
						uuid = "2cec87cc-f0f8-1515-91a0-9063acd5a581",
						version = 2.2,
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
							1368,
						},
						name = "Windurst",
						uuid = "927c5784-f70f-4b4b-8463-86f048ab84dd",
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
						name = "Raidwide casts",
						spellIDList = 
						{
							50153,
							50161,
						},
						uuid = "a622bc3d-d4ff-57db-a77f-c489ac2d13f4",
						version = 5,
					},
				},
			},
			eventType = 3,
			name = "[Windurst] Alexander - Raidwide warning",
			timeout = 0.35,
			uuid = "6939cccb-d3d4-cfca-a120-40450194d6c8",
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
						actionLua = "self.used=true\nif eventArgs.inCombat then return end\nif not MoogleTelegraphs or not MoogleTelegraphs.Settings then return end\nlocal block=MoogleTelegraphs.Settings.aoeIDUserBlacklist\nif not block then return end\n-- A cleanup can run after pull data was reset. Leave all other entries alone.\nfor _,n in ipairs({50130,50131,50132,50133,50134,50135,50136,50137,50138,50143,50146,50147,50150,50152,50156,50158,50160,50163,50165,50169,50219,50478,50849}) do\n    local v=block[n]\n    if type(v)==\"table\" and v.source==\"KaptinCasual1368\" and v.label==\"Windurst • Alexander \"..n then block[n]=nil end\nend\nif data.kaptinWind1368 then data.kaptinWind1368.alexOmen=nil end\nfor _,n in ipairs({50320,50323,50351,50565}) do\n    local v=block[n]\n    if type(v)==\"table\" and v.source==\"KaptinCasual1368\" and v.label==\"Windurst • Promathia \"..n then block[n]=nil end\nend\nif data.kWindProm then data.kWindProm.kapOmen=nil end\nfor _,n in ipairs({49126,49127,49175,49176}) do\n    local v=block[n]\n    if type(v)==\"table\" and v.source==\"KaptinCasual1368\" and v.label==\"Windurst Starflare \"..n then block[n]=nil end\nend\ndata.kapWindGrid=nil",
						conditions = 
						{
							
							{
								"66cb460a-6f3d-a090-a852-4db884f7df0f",
								true,
							},
						},
						name = "Release Windurst overrides",
						uuid = "2a66c4bf-6531-9beb-97c1-53411484d837",
						version = 2.2,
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
							1368,
						},
						name = "Windurst",
						uuid = "66cb460a-6f3d-a090-a852-4db884f7df0f",
						version = 5,
					},
				},
			},
			eventType = 30,
			name = "[Windurst] Restore telegraphs on combat end",
			timeout = 0.35,
			uuid = "ab0e9e4e-0d02-a616-8ac1-37bfc00edfe4",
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
						actionLua = "self.used=true\nif not MoogleTelegraphs or not MoogleTelegraphs.Settings then return end\nlocal block=MoogleTelegraphs.Settings.aoeIDUserBlacklist\nif not block then return end\n-- A cleanup can run after pull data was reset. Leave all other entries alone.\nfor _,n in ipairs({50130,50131,50132,50133,50134,50135,50136,50137,50138,50143,50146,50147,50150,50152,50156,50158,50160,50163,50165,50169,50219,50478,50849}) do\n    local v=block[n]\n    if type(v)==\"table\" and v.source==\"KaptinCasual1368\" and v.label==\"Windurst • Alexander \"..n then block[n]=nil end\nend\nif data.kaptinWind1368 then data.kaptinWind1368.alexOmen=nil end\nfor _,n in ipairs({50320,50323,50351,50565}) do\n    local v=block[n]\n    if type(v)==\"table\" and v.source==\"KaptinCasual1368\" and v.label==\"Windurst • Promathia \"..n then block[n]=nil end\nend\nif data.kWindProm then data.kWindProm.kapOmen=nil end\nfor _,n in ipairs({49126,49127,49175,49176}) do\n    local v=block[n]\n    if type(v)==\"table\" and v.source==\"KaptinCasual1368\" and v.label==\"Windurst Starflare \"..n then block[n]=nil end\nend\ndata.kapWindGrid=nil",
						name = "Release Windurst overrides",
						uuid = "a1a80afe-456b-ee3f-be41-333c3d94c306",
						version = 2.2,
					},
				},
			},
			conditions = 
			{
			},
			eventType = 9,
			name = "[Windurst] Restore telegraphs on wipe",
			timeout = 0.35,
			uuid = "978e8dcb-b025-5a49-8efc-949e61c5c10b",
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
						actionLua = "self.used=true\nif eventArgs.oldMapID~=1368 and eventArgs.newMapID~=1368 then return end\nif not MoogleTelegraphs or not MoogleTelegraphs.Settings then return end\nlocal block=MoogleTelegraphs.Settings.aoeIDUserBlacklist\nif not block then return end\n-- A cleanup can run after pull data was reset. Leave all other entries alone.\nfor _,n in ipairs({50130,50131,50132,50133,50134,50135,50136,50137,50138,50143,50146,50147,50150,50152,50156,50158,50160,50163,50165,50169,50219,50478,50849}) do\n    local v=block[n]\n    if type(v)==\"table\" and v.source==\"KaptinCasual1368\" and v.label==\"Windurst • Alexander \"..n then block[n]=nil end\nend\nif data.kaptinWind1368 then data.kaptinWind1368.alexOmen=nil end\nfor _,n in ipairs({50320,50323,50351,50565}) do\n    local v=block[n]\n    if type(v)==\"table\" and v.source==\"KaptinCasual1368\" and v.label==\"Windurst • Promathia \"..n then block[n]=nil end\nend\nif data.kWindProm then data.kWindProm.kapOmen=nil end\nfor _,n in ipairs({49126,49127,49175,49176}) do\n    local v=block[n]\n    if type(v)==\"table\" and v.source==\"KaptinCasual1368\" and v.label==\"Windurst Starflare \"..n then block[n]=nil end\nend\ndata.kapWindGrid=nil",
						name = "Release Windurst overrides",
						uuid = "4a73a6b1-8caf-b3af-bcf2-68b19d00f1d7",
						version = 2.2,
					},
				},
			},
			conditions = 
			{
			},
			eventType = 11,
			name = "[Windurst] Restore telegraphs on zone change",
			timeout = 0.35,
			uuid = "8d2c2413-37d1-731f-8be0-e85b3219c38e",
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
						actionLua = "self.used=true\nlocal s=data.kWindProm\nif not s or not s.paint then return end\nif s.spawn and s.spawn[eventArgs.entityID] then\n    Argus.deleteTimedShape(s.spawn[eventArgs.entityID])\n    s.spawn[eventArgs.entityID]=nil\nend\nlocal e=TensorCore.mGetEntity(eventArgs.entityID)\nlocal p=e and e.pos\nif not p or math.abs(p.y+900)>2 then return end\nlocal x,z=p.x+820,p.z+820\nif math.abs(x*x+z*z-225)>6 then return end\nlocal now=Now()\nlocal n=0\nfor _,q in ipairs(s.shapes) do\n    if q.id==50320 and q.stop>now then\n        if (q.x-x)^2+(q.z-z)^2<0.25 then return end\n        if q.preview then n=n+1 end\n    end\nend\ns.now=now\nlocal o=s.insert(50320,x,z,0,now+13350)\no.preview=true\n-- Paint each circle immediately. Only guide after all three centers are known.\nif n==2 then s.refresh(now) else s.paint(now) end",
						conditions = 
						{
							
							{
								"2ca33d04-355f-2fc0-aa8f-7e1313cdd024",
								true,
							},
							
							{
								"e966643e-2971-cee2-bd5d-84c3a4fcf232",
								true,
							},
							
							{
								"78a69991-90ea-495a-89e5-dec5c96abc0f",
								true,
							},
							
							{
								"2fae398b-f630-6934-bce2-6c2ddcdeb5f5",
								true,
							},
						},
						name = "Mark Earthbound sites immediately",
						uuid = "08201cba-f539-37e5-a243-523d3a474821",
						version = 2.2,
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
							1368,
						},
						name = "Windurst",
						uuid = "2ca33d04-355f-2fc0-aa8f-7e1313cdd024",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 2,
						eventEntityContentID = 2015384,
						name = "Earthbound orb",
						uuid = "e966643e-2971-cee2-bd5d-84c3a4fcf232",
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
						eventIntValue = 1,
						name = "Spawn 1",
						uuid = "78a69991-90ea-495a-89e5-dec5c96abc0f",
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
						name = "Activate 2",
						uuid = "2fae398b-f630-6934-bce2-6c2ddcdeb5f5",
						version = 5,
					},
				},
			},
			eventType = 19,
			name = "[Windurst] Promathia - Earthbound explosion sites",
			timeout = 0.25,
			uuid = "287905d6-b14a-0d24-aa62-d5d1028d9dff",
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
						actionLua = "self.used=true\nlocal s=data.kWindProm\nif not s or not s.next or eventArgs.keyID~=2015384 then return end\nlocal e=TensorCore.mGetEntity(eventArgs.entityID)\nlocal p=e and e.pos\nif not p or math.abs(p.y+900)>2 then return end\nlocal x,z=p.x+820,p.z+820\nif math.abs(x*x+z*z-225)>6 then return end\ns.spawn=s.spawn or {}\nlocal id=eventArgs.entityID\nif s.spawn[id] then Argus.deleteTimedShape(s.spawn[id]) end\ns.spawn[id]=s.next:addTimedCircle(6100,p.x,-900,p.z,16,0,false,true,s.flag)",
						conditions = 
						{
							
							{
								"addb4ce8-3a9f-be85-a0f8-dcb86e5b3340",
								true,
							},
							
							{
								"e1be0066-e5b0-860b-add0-2710b7a59f81",
								true,
							},
						},
						name = "Outline the three early blast sites",
						uuid = "b2e91cc3-01a6-3375-b01d-559ca9ea0059",
						version = 2.2,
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
							1368,
						},
						name = "Windurst",
						uuid = "addb4ce8-3a9f-be85-a0f8-dcb86e5b3340",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 2,
						eventEntityContentID = 2015384,
						name = "Encounter entity",
						uuid = "e1be0066-e5b0-860b-add0-2710b7a59f81",
						version = 5,
					},
				},
			},
			eventType = 29,
			name = "[Windurst] Promathia - Earthbound preview",
			timeout = 0.35,
			uuid = "135a99a3-1a25-6277-bb27-28787d542c49",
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
						aType = "Misc",
						conditions = 
						{
							
							{
								"e23b8081-5b4d-e1b0-bfe1-8476d94802a4",
								true,
							},
							
							{
								"6bb01e53-10ec-4bd2-97bd-59c08e0d6690",
								true,
							},
							
							{
								"a1528f36-1463-854e-b905-b8934990e040",
								true,
							},
							
							{
								"3da9fb98-eff1-6bbb-a1f5-d98160816bc7",
								true,
							},
						},
						name = "Acquire local enemy",
						setTarget = true,
						targetType = "Detection Target",
						uuid = "303eb041-f387-3db9-b849-c84a9461639b",
						version = 2.2,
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
							1368,
						},
						name = "Windurst 1368",
						uuid = "e23b8081-5b4d-e1b0-bfe1-8476d94802a4",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 7,
						dequeueIfLuaFalse = true,
						name = "In combat",
						uuid = "6bb01e53-10ec-4bd2-97bd-59c08e0d6690",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local K=TensorCore\nlocal p=K.mGetPlayer()\nif not p or not p.alive or not p.pos then return false end\nlocal v=p.pos\nlocal shant=math.abs(v.y-30)<=3 and math.abs(v.x)<=26 and math.abs(v.z+720)<=26\nif not shant and (math.abs(v.y+900)>3 or (v.x+820)^2+(v.z+820)^2>29^2) then return false end\nlocal t=K.mGetTarget()\nif not t then return true end\n-- Leave allies, resurrection targets and other deliberate selections alone.\nif t.contentid~=14778 and t.contentid~=14779 and t.contentid~=14781 then return false end\nif not t.alive or not t.targetable or not t.attackable then return true end\nif shant then return t.contentid~=14778 or Argus.getEntityModel(t.id)~=19871 end\nif t.contentid==14779 then return Argus.getEntityModel(t.id)~=19950 end\nreturn t.contentid~=14781 or Argus.getEntityModel(t.id)~=19952",
						dequeueIfLuaFalse = true,
						name = "Need a raid target",
						uuid = "a1528f36-1463-854e-b905-b8934990e040",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local id=eventArgs.detectionTargetID\nif not id then return false end\nlocal K=TensorCore\nlocal e=K.mGetEntity(id)\nif not e or (e.contentid~=14778 and e.contentid~=14779 and e.contentid~=14781) then return false end\nif not e.alive or not e.targetable or not e.attackable or not e.pos then return false end\nlocal t=K.mGetTarget()\nif t and t.id==id then return false end\nlocal p=K.mGetPlayer()\nif not p or not p.pos or math.abs(p.pos.y-e.pos.y)>3 then return false end\nif e.contentid==14778 then return Argus.getEntityModel(id)==19871 end\nif e.contentid==14779 then return Argus.getEntityModel(id)==19950 end\n-- Do not acquire another alliance's platform. Do not steal a deliberate\n-- cross-platform target from a ranged player after their own add dies.\nlocal dx,dz=p.pos.x-e.pos.x,p.pos.z-e.pos.z\nreturn dx*dx+dz*dz<=126 and Argus.getEntityModel(id)==19952",
						dequeueIfLuaFalse = true,
						name = "Local boss or receptacle",
						uuid = "6f36d8f9-74ba-2363-b6f5-83a419ca6f1f",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Filter",
						conditions = 
						{
							
							{
								"6f36d8f9-74ba-2363-b6f5-83a419ca6f1f",
								true,
							},
						},
						dequeueIfLuaFalse = true,
						filterTargetType = "Enemy",
						name = "Local boss or receptacle nearest",
						uuid = "3da9fb98-eff1-6bbb-a1f5-d98160816bc7",
						version = 5,
					},
				},
			},
			name = "[Windurst] Shantotto and Promathia - Reacquire",
			throttleTime = 500,
			timeout = 0.25,
			uuid = "29317b1e-ba90-85a8-9374-141760d5b0e9",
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
						actionLua = "self.used=true\nlocal A=TensorCore.API.TensorACR\nlocal now=A.getAutoSimTime()\nif now<0 or now>840 then return end\nlocal id=eventArgs.spellID\nlocal s=data.kapWindNuke\nif not s or now<s.last then\n    s={phases={},seen={},last=now}\n    data.kapWindNuke=s\n    function s.plan(boss,base,at,adds)\n        local api=TensorCore.API.TensorACR\n        local function from(a) return base+a end\n        local function phase(kind,a,b)\n            if from(b)<=at then return end\n            local p=api.addAutoSimPhase(kind,math.max(at,from(a)),from(b),1)\n            if p then s.phases[#s.phases+1]=p end\n        end\n        local function move(a,b) phase(\"CasterDowntime\",a,b) end\n        local function vanish(a,b) phase(\"FullDowntime\",a,b) end\n        local function estimate(kt,slip,margin)\n            api.setAutoSimKillTime(math.max(at+8,from(kt)))\n            s.uncertain=api.addAutoSimUncertainty(math.max(at,from(slip)),margin)\n        end\n        -- Replace only this pull's inputs. Leave buffs, holds and saved settings alone.\n        for i=#s.phases,1,-1 do\n            api.removeAutoSimPhase(s.phases[i])\n            s.phases[i]=nil\n        end\n        if s.uncertain then api.removeAutoSimUncertainty(s.uncertain) s.uncertain=nil end\n        s.boss=boss s.base=base s.last=at\n        if boss==1 then\n            -- Meteoric Rhyme +45.5 to +56.6 is the actual disappearance.\n            estimate(314,268,22)\n            vanish(150.1,161.2)\n            -- Each fire pad resolves three seconds after the last. Allow a short\n            -- step on each hit, including the final exit to avoid Blizzard.\n            for i=0,3 do move(82.25+i*3.15,83.62+i*3.15) end\n            for i=0,5 do move(241.25+i*3.15,242.62+i*3.15) end\n        elseif boss==2 then\n            -- Zero = first Divine Arrow. The four generators remain valid uptime.\n            local j=155\n            estimate(j+145,j+109,24)\n            move(17.2,19.5)\n            move(44.4,45.85)\n            move(73.1,74.3)\n            -- Checkerboard diagonals, then both Electrify, slab and ruling swaps.\n            move(j+41.1,j+42.42)\n            move(j+47.15,j+48.52)\n            move(j+78.25,j+79.88)\n            move(j+116.85,j+118.05)\n            move(j+124.12,j+125.6)\n            move(j+152,j+153.58)\n            move(j+159.16,j+160.58)\n        elseif boss==3 then\n            -- Boss leaves at Comet +10. Receptacles stay attackable until killed.\n            local back=189\n            estimate(399,adds==\"return\" and 362 or 162,adds==\"return\" and 12 or 16)\n            move(97.55,99.15)\n            move(100.6,102.2)\n            if not adds then vanish(112,125.75) end\n            -- Do not force a predicted cutoff while a live receptacle remains.\n            if adds~=\"up\" then\n                vanish(back-6.17,back)\n                phase(\"Stun\",back+13.15,back+21.15)\n            end\n            move(back+77.8,back+79.1)\n            move(back+117.3,back+118.8)\n            move(back+120.3,back+121.8)\n            move(back+196.3,back+197.63)\n        else\n            -- Shinryu's two targets share X/Z but attacks reach only one's floor.\n            -- Guide Nuke's future target counts without changing its AOE switches.\n            estimate(at-base>420 and 482 or 452,385,33)\n            phase(\"TargetCircle5YdRange25Yd\",0,153.55)\n            phase(\"TargetCircle8YdRange25Yd\",0,153.55)\n            -- Move into position, then leave room for the instant before each diagonal.\n            move(56.7,58.15)\n            move(59.75,61.7)\n            move(115.7,117.15)\n            move(118.75,120.7)\n            vanish(153.55,207)\n            phase(\"Stun\",154.28,207)\n            move(344.55,345.65)\n            move(448.95,450.4)\n            move(452.0,453.95)\n        end\n    end\nend\n-- Cast IDs are restricted by the Event condition. Repeated casts only\n-- anchor once per section, so later raidwides cannot restart an opener.\nlocal boss,offset,key,mode\nif id==50215 then\n    if now>40 then return end\n    boss,offset,key=1,7.5,\"flare\"\nelseif id==50201 then\n    if now<155 then boss,offset,key=1,75.2,\"fire1\"\n    else boss,offset,key=1,234.2,\"fire2\" end\nelseif id==50182 then boss,offset,key=1,104.55,\"meteors\"\nelseif id==50161 then\n    if now>40 then return end\n    boss,offset,key=2,-17,\"banish\"\nelseif id==50124 then boss,offset,key=2,0,\"arrows\"\nelseif id==50153 then boss,offset,key=2,155,\"judgment\"\nelseif id==50125 then boss,offset,key=2,181.45,\"board\"\nelseif id==50317 then\n    if now>40 then return end\n    boss,offset,key=3,8.5,\"salvation\"\nelseif id==50337 then boss,offset,key=3,102,\"comet\"\nelseif id==50694 then boss,offset,key,mode=3,191.75,\"rebirth\",\"return\"\nelseif id==49105 or id==49108 then\n    if now>14 then return end\n    boss,offset,key=4,4.58,\"dragon\"\nelseif id==49124 then\n    if now<90 then boss,offset,key=4,52.2,\"tiles1\"\n    else boss,offset,key=4,111.2,\"tiles2\" end\nelseif id==49128 then boss,offset,key=4,141.14,\"tail\"\nelseif id==49179 then\n    if now>365 then return end\n    boss,offset,key=4,287.22,\"king\"\nelseif id==49170 then boss,offset,key=4,336.5,\"burst\"\nelseif id==49174 then boss,offset,key=4,444.485,\"tiles3\"\nelse return end\nif s.seen[key] then return end\ns.seen[key]=true\ns.plan(boss,now-offset,now,mode)",
						conditions = 
						{
							
							{
								"a4244ea6-43e9-bf7d-aec6-12c7d8098217",
								true,
							},
							
							{
								"2c21d9a8-cfba-a2a1-badc-44ab74e70d08",
								true,
							},
							
							{
								"944f0b98-c4cb-2acf-a7f0-f72e424fe7ab",
								true,
							},
							
							{
								"88da7bb0-7574-5f7a-935a-b3b058070cb1",
								true,
							},
							
							{
								"a3de28c9-4b25-81df-8310-b00455b3ca98",
								true,
							},
						},
						name = "Plan movement, downtime and kill time",
						uuid = "4ba0e8d8-eb97-0795-bea5-4e87a02b53c4",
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
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "Boss timing casts",
						spellIDList = 
						{
							50215,
							50201,
							50182,
							50161,
							50124,
							50153,
							50125,
							50317,
							50337,
							50694,
							49105,
							49108,
							49124,
							49128,
							49179,
							49170,
							49174,
						},
						uuid = "a4244ea6-43e9-bf7d-aec6-12c7d8098217",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 14,
						jobIDList = 
						{
							25,
						},
						name = "BLM",
						uuid = "2c21d9a8-cfba-a2a1-badc-44ab74e70d08",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						localMapIDList = 
						{
							1368,
						},
						name = "Windurst",
						uuid = "944f0b98-c4cb-2acf-a7f0-f72e424fe7ab",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 7,
						name = "In combat",
						uuid = "88da7bb0-7574-5f7a-935a-b3b058070cb1",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable() and A.isAutoSimReady()",
						name = "AutoSim ready",
						uuid = "a3de28c9-4b25-81df-8310-b00455b3ca98",
						version = 5,
					},
				},
			},
			eventType = 3,
			name = "[Windurst] BLM AutoSim - Boss phases",
			timeout = 0.45,
			uuid = "2f54abf5-d66f-89ba-8e52-afe9e93d2a08",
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
						actionLua = "self.used=true\nlocal s=data.kapWindNuke\nif not s or s.boss~=3 or s.seen.rebirth then return end\nlocal now=TensorCore.API.TensorACR.getAutoSimTime()\nif now<s.last then return end\nif not s.memory then s.memory={} s.up=0 end\nlocal k=eventArgs.entityID\nlocal live=eventArgs.isTargetable\nif s.memory[k]==live or (not live and s.memory[k]==nil) then return end\ns.memory[k]=live\nif live then\n    s.up=s.up+1\n    if s.up==1 then s.plan(3,s.base,now,\"up\") end\n    if s.up==3 then s.full=true end\nelse\n    s.up=s.up-1\n    if s.full and s.up==0 then\n        -- Last target drops 6.17 s before Promathia returns. If the set\n        -- flickers back into view, the first live target cancels this gap.\n        s.plan(3,now+6.17-189,now,\"return\")\n    end\nend",
						conditions = 
						{
							
							{
								"e9e52a0f-2afa-b2b1-9ae4-36a1173f58c0",
								true,
							},
							
							{
								"42cd1298-6794-d277-b4d2-febe5098dedd",
								true,
							},
							
							{
								"2a8758af-d2c3-6e6d-b74a-69c3febbd6ff",
								true,
							},
							
							{
								"5dd8fb6f-d3a8-fa33-ba35-403e5bc99c2b",
								true,
							},
							
							{
								"b7b0d216-0162-53fe-baba-aa1bed229976",
								true,
							},
						},
						name = "Sync on last receptacle",
						uuid = "bdeab94d-7a87-70ba-b377-3d51d32647ee",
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
						eventArgOptionType = 2,
						eventEntityContentID = 14781,
						name = "Memory Receptacles",
						uuid = "e9e52a0f-2afa-b2b1-9ae4-36a1173f58c0",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 14,
						jobIDList = 
						{
							25,
						},
						name = "BLM",
						uuid = "42cd1298-6794-d277-b4d2-febe5098dedd",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						localMapIDList = 
						{
							1368,
						},
						name = "Windurst",
						uuid = "2a8758af-d2c3-6e6d-b74a-69c3febbd6ff",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 7,
						name = "In combat",
						uuid = "5dd8fb6f-d3a8-fa33-ba35-403e5bc99c2b",
						version = 5,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable() and A.isAutoSimReady()",
						name = "AutoSim ready",
						uuid = "b7b0d216-0162-53fe-baba-aa1bed229976",
						version = 5,
					},
				},
			},
			eventType = 26,
			name = "[Windurst] BLM AutoSim - Promathia adds",
			timeout = 0.45,
			uuid = "0e1a32a7-5287-f578-bd1f-d03bd8a1984b",
			version = 2.1,
		},
	}, 
	inheritedProfiles = 
	{
	},
}



return tbl