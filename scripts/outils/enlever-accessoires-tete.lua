--[[
  Enlever les cheveux / chapeaux du Rig sélectionné
  Commande Studio : enlève tous les accessoires attachés à la tête du Rig sélectionné (cheveux, chapeaux, lunettes) et garde le reste.

  Emplacement : Barre de commande de Studio (à coller, pas un script du jeu)
  Statut      : Terminé  |  Auteur : Claude Code  |  Date : 2026-11-26
  (Fichier généré depuis scripts.json - modifier scripts.json puis relancer tools/sync-scripts.ps1)
]]
-- Enlève les accessoires de la tête (cheveux, chapeaux, lunettes...) du Rig sélectionné
-- Garde le reste (équipement à la taille, etc.). Ctrl+Z pour annuler.
-- Sélectionne le Rig, colle tout dans la barre de commande en bas de Studio et fais Ctrl+Entrée
local s = game:GetService("Selection"):Get()[1]
local rig = s and (s:FindFirstChildOfClass("Humanoid") and s or s:FindFirstAncestorWhichIsA("Model"))
if not rig then
	warn("Selectionne un Rig d'abord !")
	return
end

local n = 0
for _, a in rig:GetChildren() do
	if a:IsA("Accessory") and a:FindFirstChild("Handle") then
		local w = a.Handle:FindFirstChild("AccessoryWeld")
		if w and w.Part1 and w.Part1.Name == "Head" then
			a:Destroy()
			n += 1
		end
	end
end
print(n .. " accessoire(s) de tete enleve(s)")
