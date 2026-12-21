--[[
  Animations des titans
  Anime tous les titans de Workspace.Titans sans animation à publier : respiration, marche automatique, et 5 actions (Attaque, Ecraser, Attraper, Cri, Regarder).

  Emplacement : StarterPlayer > StarterPlayerScripts > AnimationsTitans (LocalScript)
  Statut      : Terminé  |  Auteur : Claude Code  |  Date : 2026-12-21
  (Fichier généré depuis scripts.json - modifier scripts.json puis relancer tools/sync-scripts.ps1)
]]
-- ANIMATIONS DES TITANS (aucune animation a publier : tout est calcule ici)
-- Anime chaque titan de Workspace.Titans : respiration, marche (automatique quand il avance), actions.
-- Lancer une action depuis un script serveur :
--    titan:SetAttribute("Action", nil)
--    titan:SetAttribute("Action", "Attaque")   -- Attaque, Ecraser, Attraper, Cri, Regarder
-- Figer l'action pour une photo (0 = debut, 1 = fin) :  titan:SetAttribute("Figer", 0.5)
-- Empecher les actions au hasard :  titan:SetAttribute("Calme", true)
local RunService = game:GetService("RunService")
local DISTANCE_MAX = 700
local rad, sin, cos, abs = math.rad, math.sin, math.cos, math.abs

-- valeur a l'instant t (0 a 1) entre des etapes {temps, valeur, temps, valeur, ...}
local function etapes(t, e)
	for i = 1, #e - 3, 2 do
		if t <= e[i + 2] then
			local k = math.clamp((t - e[i]) / (e[i + 2] - e[i]), 0, 1)
			k = k * k * (3 - 2 * k)
			return e[i + 1] + (e[i + 3] - e[i + 1]) * k
		end
	end
	return e[#e]
end

-- une pose = articulation -> Vector3 (degres). "Bassin" = deplacement en longueurs de jambe
local function plier(p, a) -- flechit les deux jambes, pieds au sol
	p.LeftHip, p.RightHip = Vector3.new(a, 0, -4), Vector3.new(a, 0, 4)
	p.LeftKnee, p.RightKnee = Vector3.new(-2 * a, 0, 0), Vector3.new(-2 * a, 0, 0)
	p.LeftAnkle, p.RightAnkle = Vector3.new(a, 0, 4), Vector3.new(a, 0, -4)
	p.Bassin = Vector3.new(0, cos(rad(a)) - 1, 0)
end

local function repos(t, s)
	local r = sin(t * 1.3 * s.vitesse + s.graine)
	local l = sin(t * 0.55 * s.vitesse + s.graine * 2)
	local p = {}
	plier(p, 7 + r * 2)
	p.Waist = Vector3.new(-s.dos - 4 - r * 3, l * 5, l * 2)
	p.Neck = Vector3.new(s.dos * 0.6 + r * 2, l * 14, s.tete + l * 4)
	p.LeftShoulder = Vector3.new(6 + r * 3 + l * 3, 0, -9 - r * 2)
	p.RightShoulder = Vector3.new(6 + r * 3 - l * 3, 0, 9 + r * 2)
	p.LeftElbow = Vector3.new(14 + r * 4, 0, 0)
	p.RightElbow = Vector3.new(14 + r * 4, 0, 0)
	p.LeftWrist, p.RightWrist = Vector3.new(8, 0, 0), Vector3.new(8, 0, 0)
	return p
end

local function marche(ph, s)
	local g, d = sin(ph), sin(ph + math.pi)
	local lg, ld = math.max(0, cos(ph)), math.max(0, cos(ph + math.pi)) -- jambe qui passe devant
	local A = 27
	local hg, hd = g * A + lg * 14, d * A + ld * 14
	local kg, kd = -5 - lg * 48, -5 - ld * 48
	local p = {}
	p.LeftHip, p.RightHip = Vector3.new(hg, 0, 0), Vector3.new(hd, 0, 0)
	p.LeftKnee, p.RightKnee = Vector3.new(kg, 0, 0), Vector3.new(kd, 0, 0)
	p.LeftAnkle = Vector3.new(-(hg + kg) * 0.8, 0, 0)
	p.RightAnkle = Vector3.new(-(hd + kd) * 0.8, 0, 0)
	p.Bassin = Vector3.new(0, cos(rad(A * abs(g))) - 0.96, 0)
	p.Waist = Vector3.new(-9 - s.dos, -g * 9, cos(ph) * 5)
	p.Neck = Vector3.new(6 + s.dos * 0.6, g * 7, s.tete - cos(ph) * 6)
	p.LeftShoulder = Vector3.new(d * 24 + 5, 0, -8)
	p.RightShoulder = Vector3.new(g * 24 + 5, 0, 8)
	p.LeftElbow = Vector3.new(18 + d * 10, 0, 0)
	p.RightElbow = Vector3.new(18 + g * 10, 0, 0)
	return p
end

local ACTIONS = {
	Attaque = { duree = 2.6, pose = function(t)
		local p = {}
		plier(p, etapes(t, { 0, 6, .35, 4, .52, 30, .7, 30, 1, 6 }))
		p.Waist = Vector3.new(etapes(t, { 0, 0, .35, 14, .52, -48, .7, -45, 1, 0 }), etapes(t, { 0, 0, .35, -32, .52, 26, .7, 24, 1, 0 }), 0)
		p.Neck = Vector3.new(etapes(t, { 0, 0, .35, -8, .52, 28, .7, 26, 1, 0 }), etapes(t, { 0, 0, .35, 24, .52, -12, 1, 0 }), 0)
		p.RightShoulder = Vector3.new(etapes(t, { 0, 8, .35, 138, .52, 62, .7, 58, 1, 8 }), 0, etapes(t, { 0, 9, .35, 22, .52, 0, 1, 9 }))
		p.RightElbow = Vector3.new(etapes(t, { 0, 14, .35, 24, .52, 6, .7, 8, 1, 14 }), 0, 0)
		p.LeftShoulder = Vector3.new(etapes(t, { 0, 6, .35, 34, .52, -38, .7, -34, 1, 6 }), 0, -16)
		p.LeftElbow = Vector3.new(30, 0, 0)
		return p
	end },
	Ecraser = { duree = 2.6, pose = function(t)
		local p = {}
		plier(p, etapes(t, { 0, 6, .4, 5, .56, 16, .7, 14, 1, 6 }))
		local l = etapes(t, { 0, 0, .4, 1, .47, 1, .56, 0, 1, 0 })
		p.RightHip = p.RightHip:Lerp(Vector3.new(88, 0, 6), l)
		p.RightKnee = p.RightKnee:Lerp(Vector3.new(-96, 0, 0), l)
		p.RightAnkle = p.RightAnkle:Lerp(Vector3.new(12, 0, 0), l)
		p.Waist = Vector3.new(etapes(t, { 0, -4, .4, 10, .56, -24, .7, -20, 1, -4 }), 0, l * -9)
		p.Neck = Vector3.new(etapes(t, { 0, 0, .4, -26, .56, -14, 1, 0 }), 0, 0)
		p.LeftShoulder = Vector3.new(l * 20, 0, -14 - l * 48)
		p.RightShoulder = Vector3.new(l * -14, 0, 14 + l * 48)
		p.LeftElbow, p.RightElbow = Vector3.new(26, 0, 0), Vector3.new(26, 0, 0)
		return p
	end },
	Attraper = { duree = 5, pose = function(t)
		local p = {}
		plier(p, etapes(t, { 0, 6, .28, 48, .4, 48, .62, 8, 1, 6 }))
		p.Waist = Vector3.new(etapes(t, { 0, 0, .28, -62, .4, -62, .62, 6, .85, 8, 1, 0 }), etapes(t, { 0, 0, .28, 18, .4, 18, .62, 0, 1, 0 }), 0)
		p.Neck = Vector3.new(etapes(t, { 0, 0, .28, 24, .4, 20, .62, 16, .72, 20, .85, 10, 1, 0 }), 0, 0)
		p.RightShoulder = Vector3.new(etapes(t, { 0, 8, .28, 72, .4, 70, .62, 78, .85, 78, 1, 8 }), 0, etapes(t, { 0, 9, .4, 4, .62, -16, .85, -16, 1, 9 }))
		p.RightElbow = Vector3.new(etapes(t, { 0, 14, .28, 5, .4, 10, .62, 122, .85, 122, 1, 14 }), 0, 0)
		p.RightWrist = Vector3.new(etapes(t, { 0, 0, .28, -10, .4, 45, .85, 30, 1, 0 }), 0, 0)
		p.LeftShoulder = Vector3.new(etapes(t, { 0, 6, .28, -24, .4, -24, .62, 8, 1, 6 }), 0, -14)
		p.LeftElbow = Vector3.new(28, 0, 0)
		return p
	end },
	Cri = { duree = 4.2, pose = function(t)
		local p = {}
		local f = etapes(t, { 0, 0, .3, 0, .42, 1, .8, 1, 1, 0 })
		local v = sin(t * 150) * f
		plier(p, etapes(t, { 0, 6, .28, 26, .42, 14, .8, 14, 1, 6 }))
		p.Waist = Vector3.new(etapes(t, { 0, 0, .28, -34, .42, 20, .8, 18, 1, 0 }) + v * 1.2, 0, 0)
		p.Neck = Vector3.new(etapes(t, { 0, 0, .28, -16, .42, 32, .8, 30, 1, 0 }), v * 3, 0)
		local x, z, c = etapes(t, { 0, 8, .28, 34, .42, -32, .8, -30, 1, 8 }), etapes(t, { 0, 9, .28, 6, .42, 44, .8, 42, 1, 9 }), etapes(t, { 0, 14, .28, 70, .42, 38, .8, 38, 1, 14 })
		p.LeftShoulder, p.RightShoulder = Vector3.new(x + v * 2, 0, -z), Vector3.new(x - v * 2, 0, z)
		p.LeftElbow, p.RightElbow = Vector3.new(c, 0, 0), Vector3.new(c, 0, 0)
		return p
	end },
	Regarder = { duree = 5, pose = function(t)
		local p = {}
		plier(p, 9)
		local y = etapes(t, { 0, 0, .2, 48, .42, 48, .62, -48, .84, -48, 1, 0 })
		p.Waist = Vector3.new(-10, y * 0.35, 0)
		p.Neck = Vector3.new(-6, y, etapes(t, { 0, 0, .28, 0, .36, 20, .46, 0, .68, 0, .76, -20, .86, 0, 1, 0 }))
		p.LeftShoulder, p.RightShoulder = Vector3.new(8, 0, -10), Vector3.new(8, 0, 10)
		p.LeftElbow, p.RightElbow = Vector3.new(18, 0, 0), Vector3.new(18, 0, 0)
		return p
	end },
}
local HASARD = { "Regarder", "Regarder", "Cri", "Attaque", "Ecraser", "Attraper" }

local titans = {}
local alea = Random.new()

local function ajouter(m)
	if titans[m] or not m:IsA("Model") then return end
	local racine = m:WaitForChild("HumanoidRootPart", 10)
	local cuisse, tibia = m:WaitForChild("LeftUpperLeg", 10), m:WaitForChild("LeftLowerLeg", 10)
	if not (racine and cuisse and tibia) or not m.Parent then return end
	local s = { racine = racine, joints = {}, jambe = cuisse.Size.Y + tibia.Size.Y, pos = racine.Position,
		phase = 0, mouv = 0, poids = 0, graine = alea:NextNumber(0, 6), vitesse = alea:NextNumber(.8, 1.15),
		dos = alea:NextNumber(0, 12), tete = alea:NextNumber(-9, 9), prochaine = os.clock() + alea:NextNumber(3, 9) }
	local function joint(d)
		if d:IsA("AnimationConstraint") or d:IsA("Motor6D") then s.joints[d.Name] = d end
	end
	for _, d in m:GetDescendants() do joint(d) end
	s.lien1 = m.DescendantAdded:Connect(joint)
	local function lancer()
		local a = m:GetAttribute("Action")
		if ACTIONS[a] then s.action, s.debut = ACTIONS[a], os.clock() end
	end
	s.lien2 = m:GetAttributeChangedSignal("Action"):Connect(lancer)
	titans[m] = s
	lancer()
end
local function retirer(m)
	local s = titans[m]
	if s then s.lien1:Disconnect() s.lien2:Disconnect() titans[m] = nil end
end

local dossier = workspace:WaitForChild("Titans")
dossier.ChildAdded:Connect(ajouter)
dossier.ChildRemoved:Connect(retirer)
for _, m in dossier:GetChildren() do task.spawn(ajouter, m) end

RunService.PreSimulation:Connect(function(dt)
	local cam = workspace.CurrentCamera.CFrame.Position
	local now = os.clock()
	for m, s in titans do
		local pos = s.racine.Position
		local avance = (pos - s.pos) * Vector3.new(1, 0, 1)
		s.pos = pos
		if (pos - cam).Magnitude > DISTANCE_MAX then continue end
		local dist = math.min(avance.Magnitude, 10)
		local sens = avance:Dot(s.racine.CFrame.LookVector) < 0 and -1 or 1
		s.phase += sens * dist / (s.jambe * 1.9) * math.pi
		local bouge = dist / math.max(dt, 1 / 240) > 1.5
		s.mouv += ((bouge and 1 or 0) - s.mouv) * math.min(1, dt * 6)

		local fige = m:GetAttribute("Figer")
		if s.action and fige then s.debut = now - fige * s.action.duree end
		if s.action and now - s.debut > s.action.duree then
			s.action = nil
			s.prochaine = now + alea:NextNumber(5, 14)
		elseif not s.action and not bouge and now > s.prochaine and not m:GetAttribute("Calme") then
			s.action, s.debut = ACTIONS[HASARD[alea:NextInteger(1, #HASARD)]], now
		end

		local a, b = repos(now, s), marche(s.phase, s)
		local c, k = nil, 0
		if s.action then
			local t = (now - s.debut) / s.action.duree
			c = s.action.pose(t)
			k = math.min(1, t / .1, (1 - t) / .12)
		end
		local function melange(nom)
			local v = (a[nom] or Vector3.zero):Lerp(b[nom] or Vector3.zero, s.mouv)
			if c then v = v:Lerp(c[nom] or Vector3.zero, k) end
			return v
		end
		for nom, j in s.joints do
			if nom == "Root" then
				j.Transform = CFrame.new(melange("Bassin") * s.jambe)
			else
				local v = melange(nom)
				j.Transform = CFrame.Angles(rad(v.X), rad(v.Y), rad(v.Z))
			end
		end
	end
end)
