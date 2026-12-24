local tbl = 
{
	[113] = 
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
							actionLua = "-- Kaptin | DMU P3. Load alongside LJ LPDU draws. LJ owns the assignment.\n-- No separate priority, no second arrow. A transfer can briefly leave a hole unlinked.\nself.used = true\nlocal wave = data.ljEarthquakeWave or 1\nlocal assigned = data.ljAssignedBlackHoleWave\nif not assigned or assigned > wave or wave > 10 then return end\nlocal one, many = data.ljAssignedBlackHole, data.ljAssignedBlackHoles\nif (not one and not many) or (one and many) then return end\nlocal count = many and #many or 1\nif count < 1 or count > 3 or (count > 1 and not data.ljAssignedBlackHoleDouble) then return end\nlocal me = TensorCore.mGetPlayer()\nif not me or not me.alive or not Argus or not Argus2 then return end\n\n-- Keep following an assigned source that stays tethered across successive hits.\n-- Query only assigned actors. A tether initially attached to me can belong to someone else.\nlocal px,pz = me.pos.x,me.pos.z\nlocal ax,az = 0,0\nlocal nextDist, source, holder, heldA, heldB, heldC\nfor i=1,count do\n    local id = one or many[i]\n    if not id then return end\n    local hole = TensorCore.mGetEntity(id)\n    if not hole or hole.contentid ~= 8343 or not hole.alive then return end\n    local links = Argus.getTethersOnEnt(id)\n    if not links then return end\n    local owner\n    for _,link in pairs(links) do\n        if link.type == 84 and (not link.sourceid or link.sourceid == id) then\n            if owner and owner ~= link.partnerid then return end\n            owner = link.partnerid\n        end\n    end\n    if not owner or owner == 0 then return end\n    local p = hole.pos\n    ax,az = ax+p.x,az+p.z\n    if owner == me.id then\n        if i==1 then heldA=p elseif i==2 then heldB=p else heldC=p end\n    else\n        local dx,dz = px-p.x,pz-p.z\n        local d = dx*dx+dz*dz\n        if not nextDist or d < nextDist then\n            nextDist,source,holder = d,p,owner\n        end\n    end\nend\n\nlocal x,z, endPos\nif source then\n    -- The next pickup follows the moving holder. Don't suggest the bait before pickup.\n    local carrier = TensorCore.mGetEntity(holder)\n    if not carrier or not carrier.alive then return end\n    endPos = carrier.pos\n    x,z = (source.x+endPos.x)*0.5,(source.z+endPos.z)*0.5\nelseif count > 1 then\n    x,z = ax/count,az/count\n    endPos = me.pos\nelse\n    -- Match LJ's solo endpoint: from the source move 14y inward and 6y clockwise.\n    local c = data.arenaCenter\n    local dx,dz = ax-(c and c.x or 100),az-(c and c.z or 100)\n    local radius = math.sqrt(dx*dx+dz*dz)\n    if radius < 1 then return end\n    x,z = ax-(14*dx+6*dz)/radius,az+(6*dx-14*dz)/radius\n    endPos = me.pos\nend\n\n-- Two slim green rails leave the beam visible. Short segments survive camera clipping.\nlocal flags = Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nlocal green = TensorCore.getStaticDrawer(0xFF28FF30,1,0,flags)\nif not green then return end\nlocal railCount = source and 1 or count\nfor i=1,railCount do\n    local a = source or (i==1 and heldA) or (i==2 and heldB) or heldC\n    local dx,dz = endPos.x-a.x,endPos.z-a.z\n    local len = math.sqrt(dx*dx+dz*dz)\n    if len > 0.6 then\n        local nx,nz = 0.32*dz/len,-0.32*dx/len\n        local y0,dy = a.y+1.35,endPos.y-a.y\n        local n = math.ceil(len/2.5)\n        local u,v,w = a.x,y0,a.z\n        for j=1,n do\n            local f = j/n\n            local xx,yy,zz = a.x+dx*f,y0+dy*f,a.z+dz*f\n            green:addLine(u+nx,v,w+nz,xx+nx,yy,zz+nz,5,0)\n            green:addLine(u-nx,v,w-nz,xx-nx,yy,zz-nz,5,0)\n            u,v,w = xx,yy,zz\n        end\n    end\nend\n-- Keep the marker visible at close range even after the direction arrow shortens away.\nlocal y = me.pos.y+0.045\nif source then\n    green:addDonut(x,y,z,0.66,0.84,false,flags)\nelse\n    green:addDonut(x,y,z,0.84,1.10,false,flags)\n    green:addCircle(x,y,z,0.34,false,flags)\nend",
							conditions = 
							{
								
								{
									"09614a04-cd92-3567-8a7f-4b45e0b5c1f4",
									true,
								},
							},
							name = "Highlight assigned tether and destination",
							uuid = "9dfd4ce9-dec9-b5bd-9c54-884497543853",
							version = 2.1,
						},
					},
				},
				conditions = 
				{
					
					{
						data = 
						{
							buffCheckType = 5,
							buffIDList = 
							{
								3004,
								3005,
								3006,
							},
							category = "Self",
							matchAnyBuff = true,
							name = "In Line",
							uuid = "09614a04-cd92-3567-8a7f-4b45e0b5c1f4",
							version = 3,
						},
					},
				},
				eventType = 12,
				mechanicTime = 578.27023501273,
				name = "P3 Black Hole - Green tether and stand spot (LJ)",
				timeRange = true,
				timelineIndex = 113,
				timerEndOffset = 115,
				timerStartOffset = -1,
				uuid = "80c42cfe-5b38-1633-90de-c4e04fd4d212",
				version = 2,
			},
		},
	},
	inheritedProfiles = 
	{
	},
	timelineName = "dmu",
	version = "1.5.5",
}



return tbl