--[[
  Ajouter un accessoire au Rig sélectionné
  Commande Studio : met un accessoire de la boutique Roblox (cheveux, chapeau, ceinture...) sur le Rig sélectionné et le soude au bon endroit. Il suffit de changer l'ID.

  Emplacement : Barre de commande de Studio (à coller, pas un script du jeu)
  Statut      : Terminé  |  Auteur : Claude Code  |  Date : 2026-11-26
  (Fichier généré depuis scripts.json - modifier scripts.json puis relancer tools/sync-scripts.ps1)
]]
-- Ajoute un accessoire (cheveux, chapeau, ceinture...) sur le Rig sélectionné
-- 1) Sélectionne un Rig (ou une de ses parties) dans la vue 3D ou l'Explorer
-- 2) Change le numéro ID ci-dessous (le nombre dans l'adresse de la boutique Roblox)
-- 3) Colle tout dans la barre de commande en bas de Studio et fais Ctrl+Entrée
local ID = 110306212461071

local s = game:GetService("Selection"):Get()[1]
local rig = s and (s:FindFirstChildOfClass("Humanoid") and s or s:FindFirstAncestorWhichIsA("Model"))
if not (rig and rig:FindFirstChildOfClass("Humanoid")) then
	warn("Selectionne un Rig d'abord !")
	return
end

local a = game:GetService("InsertService"):LoadAsset(ID):FindFirstChildWhichIsA("Accessory", true)
rig:FindFirstChildOfClass("Humanoid"):AddAccessory(a)

local h = a.Handle
h.CanCollide = false
h.Massless = true
-- AddAccessory attache normalement l'accessoire (AccessoryRigidConstraint).
-- Si ce n'est pas le cas, on le soude nous-mêmes pour qu'il ne tombe pas en jeu.
local at = h:FindFirstChildWhichIsA("Attachment")
local attache = h:FindFirstChild("AccessoryRigidConstraint") or h:FindFirstChild("AccessoryWeld")
for _, p in (attache and {} or rig:GetChildren()) do
	if p:IsA("BasePart") and p:FindFirstChild(at.Name) then
		local w = Instance.new("Weld")
		w.Name = "AccessoryWeld"
		w.Part0 = h
		w.Part1 = p
		w.C0 = at.CFrame
		w.C1 = p[at.Name].CFrame
		w.Parent = h
		break
	end
end
print("Ajoute sur " .. rig:GetFullName())
