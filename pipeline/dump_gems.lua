-- Dump PoB's Gems.lua metadata (Tier, naturalMaxLevel, attribute reqs) as JSON on stdout.
-- Run with cwd = <repo>/pob/PathOfBuilding-PoE2/src so dkjson resolves from ../runtime/lua.
-- These fields exist ONLY in PoB's data (RePoE lacks them); Tier is the minimum uncut gem
-- level that can cut the skill — the answer to "which uncut gem do I need for X?".
package.path = "./?.lua;./?/init.lua;../runtime/lua/?.lua;../runtime/lua/?/init.lua;" .. package.path
local json = require("dkjson")
local gems = dofile("Data/Gems.lua")
local out = {}
for id, g in pairs(gems) do
	out[#out + 1] = {
		id = id,
		name = g.name,
		tier = g.Tier,
		naturalMaxLevel = g.naturalMaxLevel,
		reqStr = g.reqStr,
		reqDex = g.reqDex,
		reqInt = g.reqInt,
	}
end
io.write(json.encode(out))
