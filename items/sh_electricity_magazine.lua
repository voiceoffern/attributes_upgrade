
ITEM.name = "'Computer Age' Magazine"
ITEM.model = Model("models/props_lab/binderbluelabel.mdl")
ITEM.description = "An old computer magazine."
ITEM.category = "Attribute upgrades"

ITEM.functions.Read = {
	name = "Read",
		
	OnRun = function(item)
			local character = item.player:GetCharacter()
			local inv = character:GetInventory()
			local ply = item.player
			
	    item.player:SetAction("You are reading...", 30, function()
		
			if character then
			character:UpdateAttrib("electricity", 1)
		end
		ply:Notify("Your electricity skills are upgraded!")
		inv:Add("used_book", 1)
	end)
end
}
