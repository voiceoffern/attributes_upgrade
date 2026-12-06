
ITEM.name = "'Everything for the Seamstress' magazine"
ITEM.model = Model("models/props_lab/bindergreenlabel.mdl")
ITEM.description = "A pre-war magazine about embroidery."
ITEM.category = "Attribute upgrades"

ITEM.functions.Read = {
	name = "Read",
		
	OnRun = function(item)
			local character = item.player:GetCharacter()
			local inv = character:GetInventory()
			local ply = item.player
			
	    item.player:SetAction("You are reading...", 30, function()
		
			if character then
			character:UpdateAttrib("tailoring", 1)
		end
		ply:Notify("Your tailoring skills are upgraded!")
		inv:Add("used_book", 1)
	end)
end
}
