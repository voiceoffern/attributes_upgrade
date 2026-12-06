
ITEM.name = "'Fascinating Chemistry' Magazine"
ITEM.model = Model("models/props_lab/binderredlabel.mdl")
ITEM.description = "A children's magazine about chemistry."
ITEM.category = "Attribute upgrades"

ITEM.functions.Read = {
	name = "Read",
		
	OnRun = function(item)
			local character = item.player:GetCharacter()
			local inv = character:GetInventory()
			local ply = item.player
			
	    item.player:SetAction("You are reading...", 30, function()
		
			if character then
			character:UpdateAttrib("chemistry", 1)
		end
		ply:Notify("Your chemistry skills are upgraded!")
		inv:Add("used_book", 1)
	end)
end
}
