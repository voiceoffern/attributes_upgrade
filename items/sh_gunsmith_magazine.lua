
ITEM.name = "'Chicks and Guns' magazine"
ITEM.model = Model("models/props_c17/paper01.mdl")
ITEM.description = "A magazine dedicated to firearms and mild erotica."
ITEM.category = "Attribute upgrades"

ITEM.functions.Read = {
	name = "Read",
		
	OnRun = function(item)
			local character = item.player:GetCharacter()
			local inv = character:GetInventory()
			local ply = item.player
			
	    item.player:SetAction("You are reading...", 30, function()
		
			if character then
			character:UpdateAttrib("gunsmith", 1)
		end
		ply:Notify("Your gunsmith skills are upgraded!")
		inv:Add("used_book", 1)
	end)
end
}
