local _, ns = ...
local L = ns.L

-- A page that tells what a new version brings, shown once after an update.
--
-- Each release with something to tell adds an entry on top of NOTES. The page opens when
-- the newest entry has not been seen, so it works the same for a release and for a
-- development copy. A fresh install is shown nothing: nothing is new to a new user.

local WhatsNew = {}
ns.WhatsNew = WhatsNew

local GOLD = "|cffffd100"
local GRAY = "|cff909090"
local WIDTH, MIN_HEIGHT, PADDING = 460, 300, 16

-- The newest first. In each language: a section title, followed by its lines ("- ...").
WhatsNew.NOTES = {
	{
		version = "1.7.0",
		enUS = {
			"Build with one click",
			"- At a campfire, the panel lists the camp objects you can add there and the buff each gives. Click one to build it.",
			"- Only buffs the camp does not have yet are listed, and only objects you can build now.",
			"- If you own the Pouch of Violet Dust and the fire is not violet yet, it is listed too: one click throws it into the fire.",
		},
		trTR = {
			"Tek tıkla kurulum",
			"- Kamp ateşinde panel, oraya ekleyebileceğin kamp objelerini ve verdikleri buffı listeler. Kurmak için tıklaman yeter.",
			"- Sadece kampta henüz olmayan bufflar ve şu an kurabildiğin objeler listelenir.",
			"- Pouch of Violet Dust sende varsa ve ateş henüz mor değilse o da listelenir: tek tıkla ateşe atılır.",
		},
		deDE = {
			"Mit einem Klick bauen",
			"- Am Lagerfeuer zeigt das Fenster die Lagerobjekte, die du dort hinzufügen kannst, und ihren Buff. Ein Klick baut es.",
			"- Nur Buffs, die das Lager noch nicht hat, und nur Objekte, die du jetzt bauen kannst.",
			"- Hast du den Pouch of Violet Dust und ist das Feuer noch nicht violett, steht er auch dort: Ein Klick wirft ihn ins Feuer.",
		},
		frFR = {
			"Construire en un clic",
			"- Près d'un feu de camp, le panneau liste les objets de camp que vous pouvez y ajouter et leur buff. Un clic le construit.",
			"- Seuls les buffs que le camp n'a pas encore, et les objets que vous pouvez construire maintenant.",
			"- Si vous avez le Pouch of Violet Dust et que le feu n'est pas encore violet, il est listé aussi : un clic le jette dans le feu.",
		},
		esES = {
			"Construir con un clic",
			"- En una hoguera, el panel muestra los objetos de campamento que puedes añadir y el beneficio de cada uno. Un clic lo construye.",
			"- Solo aparecen los beneficios que el campamento aún no tiene y los objetos que puedes construir ahora.",
			"- Si tienes el Pouch of Violet Dust y el fuego aún no es violeta, también aparece: un clic lo echa al fuego.",
		},
		ptBR = {
			"Construa com um clique",
			"- Na fogueira, o painel lista os objetos de acampamento que você pode adicionar e o bônus de cada um. Um clique constrói.",
			"- Só aparecem os bônus que o acampamento ainda não tem e os objetos que você pode construir agora.",
			"- Se você tem o Pouch of Violet Dust e o fogo ainda não está violeta, ele também aparece: um clique o joga no fogo.",
		},
		ruRU = {
			"Постройка одним щелчком",
			"- У костра окно показывает объекты лагеря, которые вы можете добавить, и эффект каждого. Щелчок строит объект.",
			"- Только эффекты, которых в лагере ещё нет, и только объекты, которые вы можете построить сейчас.",
			"- Если у вас есть Pouch of Violet Dust, а огонь ещё не фиолетовый, он тоже в списке: щелчок бросает его в костёр.",
		},
		itIT = {
			"Costruisci con un clic",
			"- Al fuoco da campo, il pannello elenca gli oggetti che puoi aggiungere e il beneficio di ciascuno. Un clic lo costruisce.",
			"- Solo i benefici che l'accampamento non ha ancora e solo gli oggetti che puoi costruire ora.",
			"- Se hai il Pouch of Violet Dust e il fuoco non è ancora viola, è elencato anche lui: un clic lo getta nel fuoco.",
		},
		koKR = {
			"클릭 한 번으로 건설",
			"- 모닥불에서 창이 그곳에 추가할 수 있는 야영지 시설과 각 시설의 강화 효과를 보여 줍니다. 클릭하면 건설합니다.",
			"- 야영지에 아직 없는 강화 효과와 지금 건설할 수 있는 시설만 표시됩니다.",
			"- Pouch of Violet Dust가 있고 불이 아직 보라색이 아니면 함께 표시됩니다: 클릭하면 불에 던집니다.",
		},
		zhCN = {
			"一键建造",
			"- 在营火旁，面板会列出你可以添加的营地设施及其增益。点击即可建造。",
			"- 只列出营地尚未拥有的增益，以及你现在能建造的设施。",
			"- 如果你拥有 Pouch of Violet Dust 且火焰还不是紫色，它也会列出：点击即可投入火中。",
		},
		zhTW = {
			"一鍵建造",
			"- 在營火旁，面板會列出你可以新增的營地設施及其增益。點擊即可建造。",
			"- 只列出營地尚未擁有的增益，以及你現在能建造的設施。",
			"- 如果你擁有 Pouch of Violet Dust 且火焰還不是紫色，它也會列出：點擊即可投入火中。",
		},
	},
	{
		version = "1.6.0",
		enUS = {
			"Camps shared between players",
			"- Camps you visit are shared with other players of the addon. Before you sit, the panel shows what others saw at the fire and when.",
			"- Nothing older than 15 minutes is shown: that is how long a fire lasts. You can turn sharing off in the settings.",
			"Camps on the map",
			"- Recently seen camps are campfires on the world map. Point at one for its objects and buffs.",
			"Camp objects",
			"- Every tier of camp object is known, such as the Anvil, Greenhouse and Spinning Wheel.",
			"- Tooltips warn you when a class buff you have already gives the camp's buff.",
			"- A campfire's tooltip shows how many camp features fit around it.",
		},
		trTR = {
			"Oyuncular arası kamp paylaşımı",
			"- Uğradığın kamplar addonu kullanan diğer oyuncularla paylaşılır. Oturmadan önce panel, başkalarının o ateşte ne gördüğünü ve saatini gösterir.",
			"- 15 dakikadan eski bilgi gösterilmez, çünkü ateş o kadar yanar. Paylaşımı ayarlardan kapatabilirsin.",
			"Haritada kamplar",
			"- Son görülen kamplar dünya haritasında kamp ateşi olarak çıkar. Objeleri ve buffları için üstüne gel.",
			"Kamp objeleri",
			"- Anvil, Greenhouse ve Spinning Wheel gibi tüm kademelerdeki objeler tanınıyor.",
			"- Sendeki bir sınıf buffı kampın buffını zaten veriyorsa tooltip uyarır.",
			"- Kamp ateşinin tooltipi kaç kamp özelliği aldığını gösterir.",
		},
		deDE = {
			"Lager mit anderen teilen",
			"- Lager, die du besuchst, werden mit anderen Nutzern des Addons geteilt. Schon vor dem Hinsetzen zeigt das Fenster, was andere dort wann gesehen haben.",
			"- Nichts ist älter als 15 Minuten: So lange brennt ein Feuer. Das Teilen lässt sich in den Einstellungen abschalten.",
			"Lager auf der Karte",
			"- Zuletzt gesehene Lager erscheinen als Lagerfeuer auf der Weltkarte. Zeige darauf, um Objekte und Buffs zu sehen.",
			"Lagerobjekte",
			"- Alle Stufen der Lagerobjekte sind bekannt.",
			"- Tooltips warnen, wenn ein Klassenbuff den Lagerbuff schon gibt.",
			"- Der Tooltip eines Lagerfeuers zeigt, wie viele Einrichtungen Platz haben.",
		},
		frFR = {
			"Camps partagés entre joueurs",
			"- Les camps visités sont partagés avec les autres utilisateurs de l'addon. Avant de vous asseoir, le panneau montre ce que d'autres y ont vu et quand.",
			"- Rien de plus de 15 minutes n'est montré : c'est la durée d'un feu. Le partage se désactive dans les options.",
			"Camps sur la carte",
			"- Les camps vus récemment apparaissent comme des feux de camp sur la carte du monde. Survolez-les pour voir objets et buffs.",
			"Objets de camp",
			"- Tous les niveaux d'objets de camp sont reconnus.",
			"- Les infobulles préviennent si un buff de classe donne déjà celui du camp.",
			"- L'infobulle d'un feu indique combien d'éléments il accueille.",
		},
		esES = {
			"Campamentos compartidos",
			"- Los campamentos que visitas se comparten con otros usuarios del addon. Antes de sentarte, el panel muestra qué vieron otros allí y cuándo.",
			"- No se muestra nada de más de 15 minutos: es lo que dura un fuego. Puedes desactivarlo en las opciones.",
			"Campamentos en el mapa",
			"- Los campamentos vistos hace poco aparecen como hogueras en el mapa. Apunta a uno para ver sus objetos y beneficios.",
			"Objetos de campamento",
			"- Se reconocen todos los niveles de objetos.",
			"- Los tooltips avisan si un beneficio de clase ya da el del campamento.",
			"- El tooltip de una hoguera muestra cuántos elementos admite.",
		},
		ptBR = {
			"Acampamentos compartilhados",
			"- Os acampamentos que você visita são compartilhados com outros usuários do addon. Antes de sentar, o painel mostra o que outros viram ali e quando.",
			"- Nada com mais de 15 minutos é mostrado: é o que dura uma fogueira. Desative nas opções.",
			"Acampamentos no mapa",
			"- Acampamentos vistos recentemente aparecem como fogueiras no mapa. Aponte para ver objetos e bônus.",
			"Objetos de acampamento",
			"- Todos os níveis de objetos são reconhecidos.",
			"- As dicas avisam quando um bônus de classe já dá o do acampamento.",
			"- A dica da fogueira mostra quantos itens ela comporta.",
		},
		ruRU = {
			"Общие лагеря",
			"- Посещённые лагеря передаются другим пользователям аддона. Ещё до отдыха окно показывает, что и когда видели там другие.",
			"- Данные старше 15 минут не показываются: столько горит костёр. Отключить можно в настройках.",
			"Лагеря на карте",
			"- Недавно замеченные лагеря отмечены кострами на карте мира. Наведите курсор, чтобы увидеть объекты и эффекты.",
			"Объекты лагеря",
			"- Распознаются объекты всех уровней.",
			"- Подсказка предупредит, если классовый эффект уже даёт то же самое.",
			"- Подсказка костра показывает, сколько объектов он вмещает.",
		},
		itIT = {
			"Accampamenti condivisi",
			"- Gli accampamenti che visiti sono condivisi con gli altri utenti dell'addon. Prima di sederti, il pannello mostra cosa hanno visto gli altri e quando.",
			"- Nulla di più vecchio di 15 minuti: tanto dura un fuoco. Puoi disattivarlo nelle opzioni.",
			"Accampamenti sulla mappa",
			"- Gli accampamenti visti di recente appaiono come falò sulla mappa. Passaci sopra per oggetti e benefici.",
			"Oggetti",
			"- Sono riconosciuti gli oggetti di ogni livello.",
			"- I tooltip avvisano se un beneficio di classe dà già quello dell'accampamento.",
			"- Il tooltip del falò mostra quanti elementi contiene.",
		},
		koKR = {
			"야영지 공유",
			"- 방문한 야영지가 다른 애드온 사용자와 공유됩니다. 앉기 전에도 다른 사람이 언제 무엇을 봤는지 볼 수 있습니다.",
			"- 모닥불이 15분간 타므로 15분이 지난 정보는 표시되지 않습니다. 설정에서 공유를 끌 수 있습니다.",
			"지도의 야영지",
			"- 최근 확인된 야영지가 세계 지도에 모닥불로 표시됩니다. 마우스를 올리면 시설과 효과가 보입니다.",
			"야영 시설",
			"- 모든 등급의 시설을 인식합니다.",
			"- 직업 강화 효과와 겹치면 툴팁에서 알려 줍니다.",
			"- 모닥불 툴팁에 설치 가능한 시설 수가 표시됩니다.",
		},
		zhCN = {
			"玩家共享营地",
			"- 你到过的营地会与其他插件用户分享。坐下之前，面板就会显示别人在何时看到了什么。",
			"- 不显示超过 15 分钟的信息，因为营火只燃烧这么久。可在设置中关闭。",
			"地图上的营地",
			"- 最近看到的营地会以营火显示在世界地图上，指向它可查看设施和增益。",
			"营地设施",
			"- 可识别所有等级的设施。",
			"- 若职业增益已提供相同效果，提示中会提醒。",
			"- 营火的提示会显示可容纳的设施数量。",
		},
		zhTW = {
			"玩家共享營地",
			"- 你到過的營地會與其他插件使用者分享。坐下之前，面板就會顯示別人在何時看到了什麼。",
			"- 不顯示超過 15 分鐘的資訊，因為營火只燃燒這麼久。可在設定中關閉。",
			"地圖上的營地",
			"- 最近看到的營地會以營火顯示在世界地圖上，指向它可查看設施和增益。",
			"營地設施",
			"- 可辨識所有等級的設施。",
			"- 若職業增益已提供相同效果，提示中會提醒。",
			"- 營火的提示會顯示可容納的設施數量。",
		},
	},
}

local frame
local texts = {}

local function Create()
	frame = CreateFrame("Frame", "CampInfoForeverWhatsNew", UIParent, "BackdropTemplate")
	frame:SetSize(WIDTH, MIN_HEIGHT)
	frame:SetPoint("CENTER", 0, 40)
	frame:SetFrameStrata("DIALOG")
	frame:SetToplevel(true)
	frame:EnableMouse(true)
	frame:SetMovable(true)
	frame:SetClampedToScreen(true)
	frame:RegisterForDrag("LeftButton")
	frame:SetScript("OnDragStart", frame.StartMoving)
	frame:SetScript("OnDragStop", frame.StopMovingOrSizing)
	frame:Hide()
	if frame.SetBackdrop then
		frame:SetBackdrop({
			bgFile = "Interface\\DialogFrame\\UI-DialogBox-Background-Dark",
			edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border",
			tile = true,
			tileSize = 32,
			edgeSize = 16,
			insets = { left = 4, right = 4, top = 4, bottom = 4 },
		})
		frame:SetBackdropColor(0, 0, 0, 0.95)
		frame:SetBackdropBorderColor(1, 0.69, 0.25, 0.9)
	end
	-- Escape closes the page.
	table.insert(UISpecialFrames, "CampInfoForeverWhatsNew")

	local logo = frame:CreateTexture(nil, "ARTWORK")
	logo:SetTexture(ns.LOGO)
	logo:SetSize(40, 40)
	logo:SetPoint("TOPLEFT", PADDING - 4, -PADDING + 6)

	frame.title = frame:CreateFontString(nil, "ARTWORK", "GameFontNormalLarge")
	frame.title:SetPoint("TOPLEFT", logo, "TOPRIGHT", 6, -4)

	local subtitle = frame:CreateFontString(nil, "ARTWORK", "GameFontDisableSmall")
	subtitle:SetPoint("TOPLEFT", frame.title, "BOTTOMLEFT", 0, -3)
	subtitle:SetText(L.NEWS_SUBTITLE)

	local close = CreateFrame("Button", nil, frame, "UIPanelCloseButton")
	close:SetPoint("TOPRIGHT", -2, -2)

	local done = CreateFrame("Button", nil, frame, "UIPanelButtonTemplate")
	done:SetSize(110, 22)
	done:SetPoint("BOTTOMRIGHT", -PADDING, PADDING - 4)
	done:SetText(OKAY or "OK")
	done:SetScript("OnClick", function()
		frame:Hide()
	end)

	local footer = frame:CreateFontString(nil, "ARTWORK", "GameFontDisableSmall")
	footer:SetPoint("BOTTOMLEFT", PADDING, PADDING + 2)
	footer:SetPoint("RIGHT", done, "LEFT", -8, 0)
	footer:SetJustifyH("LEFT")
	footer:SetText(L.NEWS_AGAIN)
end

local function Fill(notes)
	frame.title:SetText(L.TITLE .. " " .. notes.version)
	local top = -PADDING - 46
	local count = 0
	for _, line in ipairs(notes[GetLocale()] or notes.enUS) do
		count = count + 1
		local text = texts[count]
		if not text then
			text = frame:CreateFontString(nil, "ARTWORK", "GameFontHighlight")
			text:SetJustifyH("LEFT")
			text:SetJustifyV("TOP")
			text:SetWordWrap(true)
			texts[count] = text
		end
		local body = line:match("^%- (.+)$")
		local indent = body and 8 or 0
		top = top - (body and 5 or (count > 1 and 12 or 0))
		text:SetFontObject(body and "GameFontHighlight" or "GameFontNormal")
		text:ClearAllPoints()
		text:SetPoint("TOPLEFT", PADDING + indent, top)
		text:SetWidth(WIDTH - PADDING * 2 - indent)
		text:SetText(body and (GRAY .. "-|r " .. body) or (GOLD .. line .. "|r"))
		text:Show()
		top = top - (text:GetStringHeight() or 14)
	end
	for i = count + 1, #texts do
		texts[i]:Hide()
	end
	-- The page grows with the notes; the footer and button stay below them.
	frame:SetHeight(math.max(MIN_HEIGHT, -top + 56))
end

function WhatsNew.Show()
	if not frame then
		Create()
	end
	Fill(WhatsNew.NOTES[1])
	frame:Show()
end

-- Opens the page if the newest notes are unseen, once the login has settled and never in combat.
function WhatsNew.Init(firstRun)
	local newest = WhatsNew.NOTES[1].version
	if firstRun then
		ns.db.whatsNew = newest
	end
	if ns.db.whatsNew == newest then
		return
	end
	local function try()
		if InCombatLockdown() then
			local waiter = CreateFrame("Frame")
			waiter:RegisterEvent("PLAYER_REGEN_ENABLED")
			waiter:SetScript("OnEvent", function(self)
				self:UnregisterAllEvents()
				try()
			end)
			return
		end
		ns.db.whatsNew = newest
		WhatsNew.Show()
	end
	C_Timer.After(4, try)
end
