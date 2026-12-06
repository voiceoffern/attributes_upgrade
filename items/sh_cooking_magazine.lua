
ITEM.name = "'Chef's Secret' Magazine"
ITEM.model = Model("models/props_c17/paper01.mdl")
ITEM.description = "A magazine dedicated to the culinary arts."
ITEM.category = "Attribute upgrades"

ITEM.functions.Read = {
	name = "Read",
		
	OnRun = function(item)
			local character = item.player:GetCharacter()
			local inv = character:GetInventory()
			local ply = item.player
			
	    item.player:SetAction("You are reading...", 30, function()
		
			if character then
			character:UpdateAttrib("cooking", 1)
		end
		ply:Notify("Your cooking skills are upgraded!")
		inv:Add("used_book", 1)
	end)
end
}
