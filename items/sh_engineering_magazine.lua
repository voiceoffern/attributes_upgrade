
ITEM.name = "'Mechanic Joe' Magazine"
ITEM.model = Model("models/props_lab/binderbluelabel.mdl")
ITEM.description = "Старый довоенный журнал об устройстве тракторов."
ITEM.category = "An old, pre-war magazine about the design of tractors."

ITEM.functions.Read = {
	name = "Read",
		
	OnRun = function(item)
			local character = item.player:GetCharacter()
			local inv = character:GetInventory()
			local ply = item.player
			
	    item.player:SetAction("You are reading...", 30, function()
		
			if character then
			character:UpdateAttrib("engineering", 1)
		end
		ply:Notify("Your engineering skills are upgraded!")
		inv:Add("used_book", 1)
	end)
end
}
