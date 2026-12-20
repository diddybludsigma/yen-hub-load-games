--[[
	Yen hub: the games the hub supports.

	One line per game:
	    [game id] = { Name = "the game's name", File = "<where its features come from>" },

	File can be:
	  yen://<name>                fetched from the Yen auth server (authenticated, encrypted,
	                              watermarked) — the loader uses the player's key. <name> is the
	                              server payload name (private/auth-server/payloads/<name>.lua).
	  an https link / Luarmor id  downloaded directly (loadstring(game:HttpGet(...))), as before.

	A game with free / paid / VIP files lists Files = { free = ..., paid = ..., vip = ... } instead
	of File: the free hub loads free, the paid hub paid, the VIP hub vip (each falls back to the
	tier below it). The server gives a free key the _free file only.

	game id   the number in the game's link: roblox.com/games/THIS NUMBER/the-name
	          (a game made of several places can be listed once, under its universe id)
]]

return {
	[7529591378] = { Name = "Practical Basketball", Files = { free = "yen://pb_free", paid = "yen://pb_paid", vip = "yen://pb_vip" } },
	-- (STAND OUT's free file is not on the server yet: the free hub still takes File, the old Luarmor one)
	[8172250815] = { Name = "STAND OUT", Files = { paid = "yen://standout_paid", vip = "yen://standout_vip" }, File = "https://api.luarmor.net/files/v4/loaders/25eb6e31d5c9b821819a62fe0a3d319a.lua" },
	[10773025436] = { Name = "Link Start", Files = { free = "yen://linkstart_free", paid = "yen://linkstart_paid", vip = "yen://linkstart_vip" } },
	[127888232241302] = { Name = "Anime Pixel Legends", File = "yen://apl" },
	[2202352383] = { Name = "Super Power Training Simulator", File = "yen://spts" },
	[125149437999491] = { Name = "RoSiege [BETA]", File = "yen://rosiege" },
	[70803400418867] = { Name = "Wreck the Nexus", File = "yen://boba" },
	[99091426940506] = { Name = "Wreck the Nexus", File = "yen://boba" },
	[1537690962] = { Name = "Bee Swarm Simulator", File = "yen://bss" },
	[10779272649] = { Name = "Ninja Civilization", File = "yen://nciv" },
	[9936837729] = { Name = "Anímon", File = "yen://animon" },
	[5750914919] = { Name = "Fisch", File = "yen://fisch" },
	[10771959469] = { Name = "CALAMITY", Files = { free = "yen://calamity_free", paid = "yen://calamity_paid", vip = "yen://calamity_vip" } },
	[10112019404] = { Name = "KILLSTREAK", File = "yen://killstreak" },
	[8307114974] = { Name = "Operation One", File = "yen://operationone" },
	[578392296] = { Name = "ABA", File = "yen://aba" },
	[10773435967] = { Name = "Shinobi Origins", Files = { free = "yen://shinobi_free", paid = "yen://shinobi_paid", vip = "yen://shinobi_vip" } },
	[10776127191] = { Name = "the titan game", Files = { free = "yen://titan_free", paid = "yen://titan_paid", vip = "yen://titan_vip" } },
}
