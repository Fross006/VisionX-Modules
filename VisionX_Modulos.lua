-- Fonte do script (Gotham)
VXFont = {}
for _, w in ipairs({ "Regular", "Medium", "SemiBold", "Bold", "ExtraBold" }) do
    VXFont[w] = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight[w])
end

-- VisionX Modulos (Combat + Visuals + Survivor + Killer + Misc). Carregue DEPOIS do menu.
local VX = (getgenv and getgenv()) or _G
local M = VX.VisionXMenu
VXRefresh = {} -- funcoes que redesenham os controles (usado pelas configs)

-- ===== Estilo dos cartoes, faixa e abas =====
VXCardSub = {
    ["Silent Aim"]="Mira invisivel", ["Aim Assist"]="Trava no mais proximo", ["Chance"]="Tiro do Chance",
    ["Dusekkar"]="Plasma e escudo", ["Elliot"]="Arremesso de pizza", ["Guest 1337"]="Punch · Charge",
    ["Jane Doe"]="Cristais", ["Shedletsky"]="Espada", ["1x1x1x1"]="1x4 Aimbot", ["Azure"]="Ataques do Azure",
    ["John Doe"]="Habilidades", ["Nosferatu"]="Habilidades", ["Stalker"]="Habilidades", ["Sixer"]="Habilidades", ["c00lkidd"]="Habilidades",
    ["Noli"]="Habilidades", ["Slasher"]="Habilidades", ["Two Time"]="Adagas", ["Veeronica"]="Skate",
    ["007n7"]="Clones", ["ESP Survivors"]="Contorno dos survivors", ["ESP Killer"]="Contorno do killer",
    ["Projectile ESP"]="Projeteis no mapa", ["Tracers"]="Linhas ate os players", ["ESP Geradores"]="Progresso e status",
    ["ESP Itens"]="Itens no chao", ["ESP Gifts"]="Presentes", ["ESP Minions"]="Minions do killer",
    ["ESP Objetos"]="Armadilhas e objetos", ["Estilo e cores"]="Aparencia do ESP", ["Mundo"]="Luz e neblina",
    ["FPS Boost"]="Desempenho", ["Camera"]="Visao e zoom", ["Personagem"]="Movimento e efeitos",
    ["Rede"]="Arriscado", ["Itens e extras"]="Buffs", ["Servidor"]="Sessao atual", ["Stamina"]="Energia",
    ["Auto Block"]="Bloqueio automatico", ["Auto Parry"]="Parry automatico", ["Auto Dodge"]="Esquiva automatica",
    ["Auto Gerador"]="Faz o puzzle", ["Auto M1"]="Ataque automatico", ["Hitbox"]="Alcance",
    ["Movimento"]="Velocidade e controle", ["Utilidades"]="Ajudas gerais", ["Interface"]="Tela e HUD",
}

local function vxNew(class, props, to)
    local o = Instance.new(class)
    for k, v in pairs(props) do o[k] = v end
    o.Parent = to
    return o
end

function VXNewCard(col, title, features, open, order, c)
    local card = vxNew("Frame", {
        Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundColor3 = c.card, BorderSizePixel = 0, LayoutOrder = order, ZIndex = 44,
    }, col)
    vxNew("UICorner", { CornerRadius = UDim.new(0, 14) }, card)
    local stroke = vxNew("UIStroke", { Color = c.muted, Thickness = 1, Transparency = 0.8 }, card)
    vxNew("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder }, card)

    local header = vxNew("TextButton", {
        Size = UDim2.new(1, 0, 0, 50), LayoutOrder = 0, ZIndex = 45, BackgroundTransparency = 1, Text = "",
    }, card)
    local sub = VXCardSub[title]
    vxNew("TextLabel", {
        Size = UDim2.new(1, -98, 0, sub and 18 or 50), Position = UDim2.fromOffset(12, sub and 8 or 0),
        BackgroundTransparency = 1, FontFace = VXFont.Bold, Text = title, TextSize = 13, TextColor3 = c.white,
        TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 46,
    }, header)
    if sub then
        vxNew("TextLabel", {
            Size = UDim2.new(1, -98, 0, 14), Position = UDim2.fromOffset(12, 27), BackgroundTransparency = 1,
            FontFace = VXFont.Regular, Text = sub, TextSize = 9, TextColor3 = c.muted,
            TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 46,
        }, header)
    end
    local badge = vxNew("TextLabel", {
        AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -30, 0.5, 0), Size = UDim2.fromOffset(52, 20),
        BackgroundColor3 = c.accent, BackgroundTransparency = 1, BorderSizePixel = 0,
        FontFace = VXFont.Bold, Text = "Inativo", TextSize = 10, TextColor3 = c.muted,
        TextXAlignment = Enum.TextXAlignment.Center, ZIndex = 46,
    }, header)
    vxNew("UICorner", { CornerRadius = UDim.new(0, 10) }, badge)
    local chev = vxNew("TextLabel", {
        Size = UDim2.fromOffset(16, 16), Position = UDim2.new(1, -24, 0.5, -8), BackgroundTransparency = 1,
        FontFace = VXFont.Bold, Text = "^", TextSize = 12, TextColor3 = c.muted, ZIndex = 46,
    }, header)
    local line = vxNew("Frame", {
        Size = UDim2.new(1, -24, 0, 1), Position = UDim2.new(0, 12, 1, -1), BorderSizePixel = 0,
        BackgroundColor3 = c.muted, BackgroundTransparency = 0.8, ZIndex = 46,
    }, header)

    local body = vxNew("Frame", {
        Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1, LayoutOrder = 1, Visible = open and true or false, ZIndex = 45,
    }, card)
    vxNew("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder }, body)
    vxNew("UIPadding", {
        PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12), PaddingBottom = UDim.new(0, 8),
    }, body)

    local function arrow()
        chev.Rotation = body.Visible and 0 or 180
        line.Visible = body.Visible
    end
    arrow()
    header.MouseButton1Click:Connect(function()
        body.Visible = not body.Visible
        arrow()
    end)
    return body, { features = features, badge = badge, stroke = stroke, body = body, c = c }
end

function VXRefreshCards(list, on)
    for i = 1, #list do
        local e = list[i]
        local c, total, n = e.c, #e.features, 0
        for j = 1, total do
            if on[e.features[j]] then n = n + 1 end
        end
        local text
        if total == 0 then
            local actions = 0
            for _, ch in ipairs(e.body:GetChildren()) do
                if ch:IsA("TextButton") or (ch:IsA("Frame") and ch:FindFirstChildWhichIsA("TextButton")) then
                    actions = actions + 1
                end
            end
            text = actions == 1 and "1 acao" or (actions .. " acoes")
        elseif n == 0 then
            text = "Inativo"
        elseif total == 1 then
            text = "Ativo"
        else
            text = n .. " de " .. total
        end
        e.badge.Text = text
        e.badge.TextColor3 = n > 0 and c.bright or c.muted
        e.badge.BackgroundTransparency = n > 0 and 0.78 or 1
        e.stroke.Color = n > 0 and c.accent or c.muted
        e.stroke.Transparency = n > 0 and 0.35 or 0.8
    end
end

local vxStrips = setmetatable({}, { __mode = "k" })

local function vxShowCount(label)
    local d = vxStrips[label]
    d.busy = true
    label.Text = d.count == 1 and "1 ativo" or (d.count .. " ativos")
    label.TextColor3 = d.accent
    label.FontFace = VXFont.Bold
    d.busy = false
end

function VXStripCount(label, on)
    local d = vxStrips[label]
    if not d then return end
    local n = 0
    for _, v in pairs(on) do
        if v then n = n + 1 end
    end
    d.count = n
    if not d.message then vxShowCount(label) end
end

function VXStrip(strip, label, diag, off, c)
    strip.BackgroundTransparency = 1
    local st = strip:FindFirstChildWhichIsA("UIStroke")
    if st then st.Transparency = 1 end
    label.Position = UDim2.fromOffset(4, 0)
    for _, b in ipairs({ diag, off }) do
        local red = b == off
        b.BackgroundTransparency = 1
        local k = b:FindFirstChildWhichIsA("UICorner")
        if k then k.CornerRadius = UDim.new(0, 8) end
        vxNew("UIStroke", {
            ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Thickness = 1,
            Color = red and c.red or c.muted, Transparency = red and 0.2 or 0.6,
        }, b)
        if red then b.TextColor3 = Color3.fromRGB(255, 110, 135) end
    end
    diag.Text = "Diagnóstico"
    local d = { count = 0, accent = c.bright }
    vxStrips[label] = d
    vxShowCount(label)
    -- mensagens temporarias aparecem e depois voltam para a contagem
    label:GetPropertyChangedSignal("Text"):Connect(function()
        if d.busy then return end
        local token = {}
        d.message = token
        label.FontFace = VXFont.Medium
        label.TextColor3 = c.muted
        task.delay(4, function()
            if d.message == token then
                d.message = nil
                vxShowCount(label)
            end
        end)
    end)
end

function VXTabSelect(button, on, white, muted)
    button.BackgroundTransparency = 1
    button.TextColor3 = on and white or muted
    local u = button:FindFirstChild("Underline")
    if u then u.Visible = on end
end

-- ===== Componentes compartilhados pelas 5 abas =====
function VXMk(class, props, parent)
    local o = Instance.new(class)
    if o:IsA("GuiObject") then
        o.BorderSizePixel = 0
        if class == "TextButton" then
            o.AutoButtonColor = false
            o.Text = ""
        elseif class == "TextLabel" then
            o.BackgroundTransparency = 1
            o.Text = ""
        end
    end
    for k, v in pairs(props) do o[k] = v end
    o.Parent = parent
    return o
end

function VXKit(env)
    local mk, S, uiSet, renderers = VXMk, env.S, env.uiSet, env.renderers
    local nextOrder, cardList, page = env.nextOrder, env.cardList, env.page
    local msgLabel, UserInputService = env.msgLabel, env.input
    local homeCorner, homeStroke, homeTween = env.corner, env.stroke, env.tween
    local HOME_COLORS, HOME_MUTED = env.colors, env.muted
    local CARD_BG, ROW_BG, LINE, OFF_TRACK = env.card, env.row, env.line, env.track

    local function newCard(col, title, features, open)
        local body, entry = VXNewCard(col, title, features, open, nextOrder(), {
            card = CARD_BG, muted = HOME_MUTED, white = HOME_COLORS.White,
            accent = HOME_COLORS.Purple, bright = HOME_COLORS.PurpleBright,
        })
        cardList[#cardList + 1] = entry
        return body
    end

    local function refreshBadges()
        VXRefreshCards(cardList, S.On)
        VXStripCount(msgLabel, S.On)
    end

    local function newRow(body, height)
        local row = mk("Frame", {
            Size = UDim2.new(1, 0, 0, height), BackgroundTransparency = 1,
            LayoutOrder = nextOrder(), ZIndex = 46,
        }, body)
        mk("Frame", {
            Size = UDim2.new(1, 0, 0, 1), BackgroundColor3 = LINE, BackgroundTransparency = 0.45, ZIndex = 46,
        }, row)
        return row
    end

    local function rowLabel(row, text, desc, rightPad)
        mk("TextLabel", {
            Size = UDim2.new(1, -(rightPad or 52), 0, desc and 20 or 36),
            Position = UDim2.fromOffset(0, desc and 4 or 0),
            FontFace = VXFont.Medium, Text = text, TextSize = 11, TextColor3 = HOME_COLORS.White,
            TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 47,
        }, row)
        if desc then
            mk("TextLabel", {
                Size = UDim2.new(1, -(rightPad or 52), 0, 14), Position = UDim2.fromOffset(0, 22),
                FontFace = VXFont.Regular, Text = desc, TextSize = 9, TextColor3 = HOME_MUTED,
                TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 47,
            }, row)
        end
    end

    local function makeSwitch(row)
        local sw = mk("Frame", {
            Size = UDim2.fromOffset(36, 20), AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.new(1, 0, 0.5, 0), BackgroundColor3 = OFF_TRACK, ZIndex = 47,
        }, row)
        homeCorner(sw, 10)
        local knob = mk("Frame", {
            Size = UDim2.fromOffset(14, 14), Position = UDim2.new(0, 3, 0.5, -7),
            BackgroundColor3 = HOME_MUTED, ZIndex = 48,
        }, sw)
        homeCorner(knob, 7)
        return function(on)
            homeTween(sw, 0.12, { BackgroundColor3 = on and HOME_COLORS.Purple or OFF_TRACK })
            homeTween(knob, 0.12, {
                Position = on and UDim2.new(1, -17, 0.5, -7) or UDim2.new(0, 3, 0.5, -7),
                BackgroundColor3 = on and HOME_COLORS.White or HOME_MUTED,
            })
        end
    end

    local function rowButton(row)
        return mk("TextButton", { Size = UDim2.fromScale(1, 1), ZIndex = 49, BackgroundTransparency = 1 }, row)
    end

    local function addFeature(body, label, name, desc)
        local row = newRow(body, desc and 40 or 36)
        rowLabel(row, label, desc)
        local setVisual = makeSwitch(row)
        if env.multi then
            uiSet[name] = uiSet[name] or {}
            table.insert(uiSet[name], setVisual)
        else
            uiSet[name] = setVisual
        end
        setVisual(S.On[name] or false)
        VXRefresh[#VXRefresh + 1] = function() setVisual(S.On[name] or false) end
        rowButton(row).MouseButton1Click:Connect(function()
            env.toggle(name, not (S.On[name] or false))
        end)
    end

    local function addSetting(body, label, key, desc, onChange)
        local row = newRow(body, desc and 40 or 36)
        rowLabel(row, label, desc)
        local setVisual = makeSwitch(row)
        setVisual(S[key] and true or false)
        local shown = S[key]
        VXRefresh[#VXRefresh + 1] = function()
            setVisual(S[key] and true or false)
            if onChange and shown ~= S[key] then shown = S[key] onChange(S[key]) end
        end
        if renderers then renderers[#renderers + 1] = function() setVisual(S[key] and true or false) end end
        rowButton(row).MouseButton1Click:Connect(function()
            S[key] = not S[key]
            setVisual(S[key])
            if onChange then onChange(S[key]) end
            env.save()
        end)
    end

    local function addCycle(body, label, key, options)
        local row = newRow(body, 36)
        rowLabel(row, label, nil, 112)
        local btn = mk("TextButton", {
            Size = UDim2.fromOffset(104, 24), AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.new(1, 0, 0.5, 0), BackgroundColor3 = ROW_BG,
            FontFace = VXFont.Bold, TextSize = 10, TextColor3 = HOME_COLORS.PurpleBright, ZIndex = 48,
        }, row)
        homeCorner(btn, 8)
        homeStroke(btn, HOME_COLORS.PurpleDark, 1, 0.1)
        local function render() btn.Text = tostring(S[key]) .. "  ▼" end
        render()
        VXRefresh[#VXRefresh + 1] = render
        if renderers then renderers[#renderers + 1] = render end
        btn.MouseButton1Click:Connect(function()
            local idx = 1
            for i = 1, #options do
                if options[i] == S[key] then idx = i break end
            end
            S[key] = options[(idx % #options) + 1]
            render()
            env.save()
        end)
    end

    -- slider (arrastar com dedo ou mouse)
    local activeSlider
    VXC(UserInputService.InputChanged, function(input)
        if activeSlider and (input.UserInputType == Enum.UserInputType.MouseMovement
            or input.UserInputType == Enum.UserInputType.Touch) then
            activeSlider(input.Position.X)
        end
    end)

    local function addSlider(body, label, key, min, max, step, suffix)
        local row = newRow(body, 46)
        local decimals = step >= 1 and 0 or (step >= 0.1 and 1 or 2)
        local valueLabel = mk("TextLabel", {
            Size = UDim2.fromOffset(60, 22), AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 0, 0, 3),
            FontFace = VXFont.Bold, TextSize = 11, TextColor3 = HOME_COLORS.PurpleBright,
            TextXAlignment = Enum.TextXAlignment.Center, ZIndex = 47,
        }, row)
        valueLabel.BackgroundTransparency = 0
        valueLabel.BackgroundColor3 = ROW_BG
        homeCorner(valueLabel, 7)
        rowLabel(row, label, nil, 64)
        -- o rotulo ocupa so a linha de cima
        for _, ch in ipairs(row:GetChildren()) do
            if ch:IsA("TextLabel") and ch ~= valueLabel then
                ch.Size = UDim2.new(1, -64, 0, 22)
                ch.Position = UDim2.fromOffset(0, 3)
            end
        end
        local track = mk("Frame", {
            Size = UDim2.new(1, 0, 0, 6), Position = UDim2.fromOffset(0, 32),
            BackgroundColor3 = OFF_TRACK, ZIndex = 47,
        }, row)
        homeCorner(track, 3)
        local fill = mk("Frame", {
            Size = UDim2.new(0, 0, 1, 0), BackgroundColor3 = HOME_COLORS.Purple, ZIndex = 48,
        }, track)
        homeCorner(fill, 3)
        local knob = mk("Frame", {
            Size = UDim2.fromOffset(14, 14), AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(0, 0, 0.5, 0), BackgroundColor3 = HOME_COLORS.White, ZIndex = 49,
        }, track)
        homeCorner(knob, 7)
        homeStroke(knob, HOME_COLORS.Purple, 2, 0)

        local function render()
            local v = S[key]
            local f = math.clamp((v - min) / (max - min), 0, 1)
            fill.Size = UDim2.new(f, 0, 1, 0)
            knob.Position = UDim2.new(f, 0, 0.5, 0)
            valueLabel.Text = string.format("%." .. decimals .. "f", v) .. (suffix or "")
        end
        render()
        VXRefresh[#VXRefresh + 1] = render
        if renderers then renderers[#renderers + 1] = render end

        local function setFromX(x)
            local w = track.AbsoluteSize.X
            if w <= 0 then return end
            local f = math.clamp((x - track.AbsolutePosition.X) / w, 0, 1)
            local v = min + (max - min) * f
            v = math.floor(v / step + 0.5) * step
            v = math.clamp(v, min, max)
            S[key] = tonumber(string.format("%.4f", v))
            render()
        end

        local hit = mk("TextButton", {
            Size = UDim2.new(1, 0, 0, 28), Position = UDim2.fromOffset(0, 22), ZIndex = 50, BackgroundTransparency = 1,
        }, row)
        hit.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1
                or input.UserInputType == Enum.UserInputType.Touch then
                activeSlider = setFromX
                page.ScrollingEnabled = false
                setFromX(input.Position.X)
                input.Changed:Connect(function()
                    if input.UserInputState == Enum.UserInputState.End then
                        if activeSlider == setFromX then activeSlider = nil end
                        page.ScrollingEnabled = true
                        env.save()
                    end
                end)
            end
        end)
    end

    local function addChips(body, options, sel)
        local wrap = mk("Frame", {
            Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
            BackgroundTransparency = 1, LayoutOrder = nextOrder(), ZIndex = 46,
        }, body)
        mk("UIGridLayout", {
            CellSize = UDim2.new(0.5, -3, 0, 26), CellPadding = UDim2.fromOffset(6, 6),
            SortOrder = Enum.SortOrder.LayoutOrder,
        }, wrap)
        mk("UIPadding", { PaddingTop = UDim.new(0, 6), PaddingBottom = UDim.new(0, 6) }, wrap)
        for i = 1, #options do
            local name = options[i]
            local chip = mk("TextButton", {
                LayoutOrder = i, FontFace = VXFont.Bold, Text = name, TextSize = 9,
                TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 47,
            }, wrap)
            homeCorner(chip, 8)
            local stroke = homeStroke(chip, HOME_COLORS.Purple, 1, 0.3)
            chip.TextXAlignment = Enum.TextXAlignment.Left
            mk("UIPadding", { PaddingLeft = UDim.new(0, 24), PaddingRight = UDim.new(0, 4) }, chip)
            local mark = mk("Frame", {
                Size = UDim2.fromOffset(9, 9), Position = UDim2.new(0, -16, 0.5, -4),
                BorderSizePixel = 0, ZIndex = 48,
            }, chip)
            homeCorner(mark, 2)
            local markStroke = homeStroke(mark, HOME_MUTED, 1, 0.3)
            local function render()
                local on = sel[name] == true
                chip.BackgroundColor3 = on and HOME_COLORS.PurpleDark or ROW_BG
                chip.TextColor3 = on and HOME_COLORS.White or HOME_MUTED
                stroke.Transparency = on and 0.15 or 0.7
                mark.BackgroundColor3 = HOME_COLORS.PurpleBright
                mark.BackgroundTransparency = on and 0 or 1
                markStroke.Transparency = on and 1 or 0.3
            end
            render()
            VXRefresh[#VXRefresh + 1] = render
            if renderers then renderers[#renderers + 1] = render end
            chip.MouseButton1Click:Connect(function()
                sel[name] = not (sel[name] == true)
                render()
                env.save()
            end)
        end
    end

    return {
        newCard = newCard, refreshBadges = refreshBadges, newRow = newRow, rowLabel = rowLabel, makeSwitch = makeSwitch, rowButton = rowButton, addFeature = addFeature, addSetting = addSetting, addCycle = addCycle, addSlider = addSlider, addChips = addChips,
    }
end

-- barra unica de abas (usada em Survivor, Killer, Misc e Settings)
function VXTabBar(parent, order, names, colors, bg)
    local function new(class, props, to)
        local o = Instance.new(class)
        for k, v in pairs(props) do o[k] = v end
        o.Parent = to
        return o
    end
    local z = (parent.ZIndex or 43) + 1
    local bar = new("Frame", {
        Size = UDim2.new(1, 0, 0, 34), BackgroundTransparency = 1, BorderSizePixel = 0,
        LayoutOrder = order, ZIndex = z,
    }, parent)
    new("Frame", {
        Size = UDim2.new(1, 0, 0, 1), Position = UDim2.new(0, 0, 1, -1), BorderSizePixel = 0,
        BackgroundColor3 = colors.Purple, BackgroundTransparency = 0.7, ZIndex = z,
    }, bar)
    -- largura de cada aba proporcional ao tamanho do nome
    local total = 0
    for _, name in ipairs(names) do total = total + #name + 4 end
    local buttons, x = {}, 0
    for _, name in ipairs(names) do
        local w = (#name + 4) / total
        local b = new("TextButton", {
            Position = UDim2.new(x, 3, 0, 3), Size = UDim2.new(w, -6, 1, -6),
            BackgroundColor3 = colors.Purple, BackgroundTransparency = 1, BorderSizePixel = 0,
            AutoButtonColor = false, FontFace = VXFont.Bold, Text = name, TextSize = 10,
            TextColor3 = colors.White, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = z + 1,
        }, bar)
        new("Frame", {
            Name = "Underline", Size = UDim2.new(1, -8, 0, 2), Position = UDim2.new(0, 4, 1, 1),
            BackgroundColor3 = colors.Purple, BorderSizePixel = 0, Visible = false, ZIndex = z + 2,
        }, b)
        buttons[name] = b
        x = x + w
    end
    return buttons, bar
end
if not M then warn("[VisionX] carregue o menu antes dos modulos") return end
VXC = VXC or function(signal, fn) return signal:Connect(fn) end
VXI = VXI or function(class, parent) return Instance.new(class, parent) end
VXDraw = VXDraw or function(class) return Drawing.new(class) end
VXBind = VXBind or function(service, name, priority, fn) service:BindToRenderStep(name, priority, fn) end

-- Organizacao das abas geradas por spec: junta cards repetidos, ordena personagens (A-Z) e equilibra as colunas
VX.__vxOrganize = function(tab, opts)
    opts = opts or {}
    local alias = { ["007n7 BodyBlock"] = "007n7" }
    local out, byTitle = {}, {}
    for _, c in ipairs(tab.cards) do
        local title = alias[c.title] or c.title
        local base = byTitle[title]
        if not base then
            base = { title = title, col = c.col, open = c.open, items = {} }
            byTitle[title] = base
            out[#out + 1] = base
        elseif c.open then
            base.open = true
        end
        if alias[c.title] and #base.items > 0 then
            base.items[#base.items + 1] = { t = "caption", text = string.upper(c.title) }
        end
        for _, it in ipairs(c.items or {}) do base.items[#base.items + 1] = it end
    end
    if opts.sort then
        table.sort(out, function(a, b) return string.lower(a.title) < string.lower(b.title) end)
    end
    if opts.balance then
        local h1, h2 = 0, 0
        for _, c in ipairs(out) do
            local w = 2 + #c.items
            if h1 <= h2 then c.col = 1 h1 = h1 + w else c.col = 2 h2 = h2 + w end
        end
    end
    tab.cards = out
end
local Players = M.Players
local RunService = M.RunService
local UserInputService = M.UserInputService
local Stats = M.Stats
local playerGui = M.playerGui
local COLORS = M.COLORS
local screenGui = M.screenGui
local hideAll = M.hideAll
local HOME_COLORS = M.HOME_COLORS
local homeCorner = M.homeCorner
local homeStroke = M.homeStroke
local homeTween = M.homeTween
local homeWindow = M.homeWindow
local HttpService = M.HttpService
local HOME_MUTED = M.HOME_MUTED
local CARD_BG = M.CARD_BG
local newPage = M.newPage
local FpsBoost = M.FpsBoost
local toggleApi = M.toggleApi
local pageFrames = M.pageFrames
local function newPage(name, scrolling)
    local old = pageFrames[name]
    local wasVisible = old and old.Visible
    if old then old:Destroy() end
    local p = M.newPage(name, scrolling)
    if wasVisible then p.Visible = true end
    return p
end

----------------------------------------------------------------
-- Outras abas (conteudo nas proximas etapas)
----------------------------------------------------------------
-- AnimationId/SoundId -> id numerico, memoizado.
-- Antes cada frame refazia tostring(...):match("%d+") por animacao tocando (2 operacoes de string
-- com alocacao); o resultado e sempre o mesmo para o mesmo id, entao so calculamos uma vez.
do
    local cache = {}
    function VXAnimNum(raw)
        if type(raw) ~= "string" then
            if raw == nil then return nil end
            return tostring(raw):match("%d+")
        end
        local v = cache[raw]
        if v == nil then
            v = raw:match("%d+") or false
            cache[raw] = v
        end
        return v or nil
    end
end

local Combat
local Visuals
local Survivor
local Killer
local Misc
----------------------------------------------------------------
-- VISIONX COMBAT ENGINE
-- Motor unico de mira: Aim Assist, Silent Aim e aimbots por personagem.
-- Cada recurso e isolado com pcall: se um falhar, o resto continua.
----------------------------------------------------------------
Combat = {}
Combat.__build = function()
local RS = game:GetService("ReplicatedStorage")
local HttpService2 = game:GetService("HttpService")
local lp = Players.LocalPlayer

----------------------------------------------------------------
-- Configuracoes (tudo que a UI mexe)
----------------------------------------------------------------
local S = {
    On = {},
    -- Aim Assist (manual)
    ManualTarget = "Auto", ManualPart = "Head", ManualMode = "Camera",
    ManualStrength = 35, ManualLead = 0.12, ManualPing = false,
    ManualDist = 150, ManualFov = 0, ManualWall = false, ManualSticky = false,
    ManualButton = false,
    -- Silent Aim
    SilentSel = {
        ["Void Star"] = false, ["Corrupt Nature"] = false, ["Infernal Cry"] = false,
        ["Hunter's Feast"] = false, ["Crystal Pitch"] = false, ["Plasma Beam"] = false,
        ["Azure Tentacles"] = false, ["Wall Grab"] = false, ["Telekinesis"] = false,
    },
    SilentLead = 0.15, SilentPing = false,
    -- Jane Doe
    JaneMode = "Both", JaneStrength = 30, JaneLead = 0.1,
    -- Dusekkar
    PlasmaTarget = "Killer", PlasmaLead = 0.2,
    -- Elliot
    PizzaLowHP = false, PizzaMode = "Both", PizzaStrength = 60, PizzaLead = 0, PizzaSpeed = 80,
    -- Chance
    ChanceMode = "Character", ChanceStrength = 25, ChanceTime = 0.6, ChanceLead = 100,
    -- Shedletsky
    SlashMode = "Character", SlashStrength = 70, SlashLead = 0.2, SlashRange = 30,
    -- Guest 1337
    GuestMode = "Both", GuestStrength = 70, GuestRange = 30,
    -- 1x1x1x1
    OneFov = 150, OneWall = false, OneMassLead = 0.5, OneEntLead = 0.3, OneStrength = 20,
    -- John Doe
    JohnLead = 0.5, JohnStrength = 15, JohnSpin = false, JohnSpinSpeed = 20, JohnDouble = false,
    -- Sixer
    SixerLead = 0.1, SixerStrength = 40,
    -- Azure
    AzureStrength = 15,
    -- Nosferatu
    BloodStrength = 100, BloodWall = false,
}
Combat.S = S
Combat.status = {}
Combat.F = {}
local F = Combat.F

----------------------------------------------------------------
-- Mensagens / erros (sem spam)
----------------------------------------------------------------
local lastErr = {}
function Combat.say(msg)
    Combat.lastMsg = tostring(msg)
    if Combat.onMsg then pcall(Combat.onMsg, Combat.lastMsg) end
end
function Combat.err(tag, e)
    local now = os.clock()
    if lastErr[tag] and now - lastErr[tag] < 3 then return end
    lastErr[tag] = now
    local text = "[VisionX Combat] " .. tostring(tag) .. ": " .. tostring(e)
    pcall(warn, text)
    Combat.say(tostring(tag) .. ": " .. tostring(e))
end

----------------------------------------------------------------
-- Utilidades basicas
----------------------------------------------------------------
local FOLDERS = { "Killers", "Survivors" }

local function camera() return workspace.CurrentCamera end
local function teamFolder(name)
    local p = workspace:FindFirstChild("Players")
    return p and p:FindFirstChild(name)
end
local function myRoot()
    local c = lp.Character
    return c and c:FindFirstChild("HumanoidRootPart")
end
local function myTeam()
    local c = lp.Character
    local p = c and c.Parent
    local n = p and p.Name
    if n == "Killers" or n == "Survivors" then return n end
    return nil
end
local function charName()
    local c = lp.Character
    return c and (c:GetAttribute("CharacterName") or c.Name)
end
local function alive(m)
    local h = m and m:FindFirstChildOfClass("Humanoid")
    return h ~= nil and h.Health > 0
end
local function rootOf(m)
    if typeof(m) ~= "Instance" then return nil end
    if m:IsA("BasePart") then return m end
    if m:IsA("Model") then
        local r = m:FindFirstChild("HumanoidRootPart") or m.PrimaryPart
        if r and r:IsA("BasePart") then return r end
    end
    return nil
end
local function enemyFolderName(sel)
    if sel == "Killers" or sel == "Survivors" then return sel end
    return (myTeam() == "Killers") and "Survivors" or "Killers"
end
local function isJane()
    local ch = lp.Character
    if not ch then return false end
    if Combat.janeChar == ch then return true end
    return charName() == "JaneDoe"
end
-- o callback das habilidades roda para qualquer ator: so vale se for o meu
local function isMine(actor)
    if type(actor) ~= "table" then return true end
    if actor.Player == nil and actor.Rig == nil then return true end
    return actor.Player == lp or actor.Rig == lp.Character
end

local pingCache, pingAt = 0, -10
local function pingSec()
    local now = os.clock()
    if now - pingAt > 1 then
        pingAt = now
        local ok, v = pcall(function()
            return Stats.Network.ServerStatsItem["Data Ping"]:GetValue()
        end)
        pingCache = (ok and tonumber(v)) and (v / 1000) or 0
    end
    return pingCache
end

local function alphaS(strength, dt)
    local s = math.clamp((tonumber(strength) or 50) / 100, 0.01, 1)
    if s >= 1 then return 1 end
    return 1 - (1 - s) ^ (math.clamp(dt or (1 / 60), 0.001, 0.1) * 60)
end
Combat.alphaS = alphaS

----------------------------------------------------------------
-- Velocidade dos alvos (medida por posicao, mais confiavel)
----------------------------------------------------------------
local trk = setmetatable({}, { __mode = "k" })

local trkPf, trkFolders = nil, {}   -- pastas em cache; revalidadas por .Parent a cada frame
local function trackStep()
    local now = os.clock()
    local pf = trkPf
    if not (pf and pf.Parent == workspace) then
        pf = workspace:FindFirstChild("Players")
        trkPf = pf
        if not pf then return end
    end
    for i = 1, #FOLDERS do
        local f = trkFolders[i]
        if not (f and f.Parent == pf) then
            f = pf:FindFirstChild(FOLDERS[i])
            trkFolders[i] = f
        end
        if f then
            local kids = f:GetChildren()
            for j = 1, #kids do
                local m = kids[j]
                local r = m:IsA("Model") and (m:FindFirstChild("HumanoidRootPart") or m.PrimaryPart)
                if r and r:IsA("BasePart") then
                    local t = trk[r]
                    local pos = r.Position
                    if not t then
                        local v0 = r.AssemblyLinearVelocity
                        if v0.Magnitude > 160 then v0 = Vector3.zero end
                        trk[r] = { p = pos, t = now, v = v0 }
                    else
                        local d = now - t.t
                        if d > 1e-4 then
                            local raw = (pos - t.p) / d
                            if d > 0.3 or raw.Magnitude > 160 then
                                t.v = Vector3.zero
                            else
                                t.v = t.v:Lerp(raw, 1 - math.exp(-d * 14))
                            end
                            t.p, t.t = pos, now
                        end
                    end
                end
            end
        end
    end
end

local function velOf(root)
    local t = trk[root]
    if t then return t.v end
    local v = root.AssemblyLinearVelocity
    if v.Magnitude > 160 then return Vector3.zero end
    return v
end
Combat.velOf = velOf

local trackConn
local function refreshTracker()
    local any = false
    for _, v in pairs(S.On) do
        if v then any = true break end
    end
    if any and not trackConn then
        trackConn = VXC(RunService.Heartbeat, function()
            local ok, e = pcall(trackStep)
            if not ok then Combat.err("tracker", e) end
        end)
    elseif not any and trackConn then
        trackConn:Disconnect()
        trackConn = nil
    end
end

----------------------------------------------------------------
-- Predicao e interceptacao
----------------------------------------------------------------
function Combat.predict(root, lead, opts)
    opts = opts or {}
    local v = velOf(root)
    if opts.flat then v = Vector3.new(v.X, 0, v.Z) end
    local t = (lead or 0) + ((opts.ping and pingSec() * 0.5) or 0)
    t = math.clamp(t, 0, opts.maxLead or 1.5)
    return root.Position + v * t
end

local function interceptTime(rel, vel, speed)
    if not speed or speed <= 0 then return 0 end
    local a = vel:Dot(vel) - speed * speed
    local b = 2 * rel:Dot(vel)
    local c = rel:Dot(rel)
    if c < 1e-4 then return 0 end
    if math.abs(a) < 1e-4 then
        if math.abs(b) > 1e-4 and -c / b >= 0 then return -c / b end
    else
        local disc = b * b - 4 * a * c
        if disc >= 0 then
            local sq = math.sqrt(disc)
            local t1, t2 = (-b - sq) / (2 * a), (-b + sq) / (2 * a)
            local best = math.huge
            if t1 >= 0 then best = t1 end
            if t2 >= 0 and t2 < best then best = t2 end
            if best < math.huge then return best end
        end
    end
    return rel.Magnitude / speed
end
Combat.interceptTime = interceptTime

-- ponto de mira para projetil com velocidade finita
function Combat.intercept(origin, root, speed, extra, opts)
    opts = opts or {}
    local v = velOf(root)
    if opts.flat then v = Vector3.new(v.X, 0, v.Z) end
    local ex = (extra or 0) + ((opts.ping and pingSec() * 0.5) or 0)
    local rel = root.Position + v * ex - origin
    local t = math.clamp(ex + interceptTime(rel, v, speed), 0, opts.maxLead or 1.5)
    return root.Position + v * t, t
end

----------------------------------------------------------------
-- Visibilidade e escolha de alvo
----------------------------------------------------------------
local rayParams = RaycastParams.new()
rayParams.FilterType = Enum.RaycastFilterType.Exclude
rayParams.IgnoreWater = true
pcall(function() rayParams.RespectCanCollide = true end)
local visPf, visChar   -- ultimo filtro aplicado em rayParams (cache)

function Combat.visible(part, origin)
    local c = camera()
    origin = origin or (c and c.CFrame.Position)
    if not origin then return true end
    local dir = part.Position - origin
    if dir.Magnitude < 1 then return true end
    local pf = workspace:FindFirstChild("Players")
    local char = lp.Character
    -- o filtro so muda quando a pasta Players ou o personagem mudam (respawn): antes uma tabela
    -- nova e a propriedade FilterDescendantsInstances eram refeitas a CADA chamada (por candidato, por frame)
    if pf ~= visPf or char ~= visChar then
        visPf, visChar = pf, char
        local filter = {}
        if pf then filter[#filter + 1] = pf end
        if char then filter[#filter + 1] = char end
        rayParams.FilterDescendantsInstances = filter
    end
    return workspace:Raycast(origin, dir, rayParams) == nil
end

function Combat.partOf(m, name)
    local p
    if name == "Head" then
        p = m:FindFirstChild("Head")
    elseif name == "Torso" then
        p = m:FindFirstChild("UpperTorso") or m:FindFirstChild("Torso")
    end
    if not p or not p:IsA("BasePart") then
        p = m:FindFirstChild("HumanoidRootPart") or m.PrimaryPart
    end
    if p and p:IsA("BasePart") then return p end
    return nil
end

-- o = { folder, part, origin, maxDist, fov, screen, screenPoint, onScreen, wall, wallOrigin, noUndetectable, skip }
function Combat.pick(o)
    local f = teamFolder(o.folder)
    if not f then return nil end
    local c = camera()
    local origin = o.origin or (c and c.CFrame.Position) or Vector3.zero
    local me = lp.Character
    local sp0
    if (o.screen or o.fov) and c then
        local vs = c.ViewportSize
        sp0 = o.screenPoint or Vector2.new(vs.X / 2, vs.Y / 2)
    end
    local best, bestPart, bestScore
    local kids = f:GetChildren()
    for i = 1, #kids do
        local m = kids[i]
        if m:IsA("Model") and m ~= me and not (o.skip and o.skip[m]) then
            local part = Combat.partOf(m, o.part)
            if part and alive(m) and not (o.noUndetectable and m:GetAttribute("Undetectable")) then
                local dist = (part.Position - origin).Magnitude
                if dist <= (o.maxDist or math.huge) then
                    local score, ok = dist, true
                    if sp0 then
                        local v, on = c:WorldToViewportPoint(part.Position)
                        if on and v.Z > 0 then
                            local d2 = (Vector2.new(v.X, v.Y) - sp0).Magnitude
                            if o.fov and d2 > o.fov then ok = false end
                            if o.screen then score = d2 end
                        elseif o.fov or o.onScreen then
                            ok = false
                        else
                            score = 1e6 + dist
                        end
                    end
                    if ok and o.wall and not Combat.visible(part, o.wallOrigin) then ok = false end
                    if ok and (bestScore == nil or score < bestScore) then
                        best, bestPart, bestScore = m, part, score
                    end
                end
            end
        end
    end
    return best, bestPart, bestScore
end

local function liveRoot(m, fname, origin, range, undet)
    if typeof(m) ~= "Instance" or not m.Parent then return nil end
    if m.Parent ~= teamFolder(fname) then return nil end
    local r = m:FindFirstChild("HumanoidRootPart") or m.PrimaryPart
    if not r or not r:IsA("BasePart") or not alive(m) then return nil end
    if undet and m:GetAttribute("Undetectable") then return nil end
    if (r.Position - origin).Magnitude > range then return nil end
    return r
end

----------------------------------------------------------------
-- Aplicar a mira
----------------------------------------------------------------
-- ARBITRO: os recursos pedem a mira; so um pedido de camera e um de personagem sao aplicados por
-- quadro. Antes cada job escrevia direto, em ordem aleatoria (pairs), e a camera tremia/travava.
local frame = { active = false, prio = 0, cam = nil, char = nil }
local rotHum, rotPrev = nil, nil      -- AutoRotate desligado enquanto a mira gira o personagem
local MAX_Y = math.sin(math.rad(80))  -- evita a camera virar de cabeca pra baixo

local function releaseRotation()
    local h, prev = rotHum, rotPrev
    rotHum, rotPrev = nil, nil
    if h then pcall(function() if h.AutoRotate == false then h.AutoRotate = prev end end) end
end

local function applyCamera(point, a)
    local c = camera()
    if not c then return end
    -- outro sistema (Noli Void Rush) esta dirigindo a camera: nao disputa
    if Combat.cameraHold and os.clock() - Combat.cameraHold < 0.1 then return end
    local pos = c.CFrame.Position
    local d = point - pos
    if d.Magnitude < 0.5 then return end
    local focus = c.Focus
    if focus and (point - focus.Position).Magnitude < 2.5 then return end -- alvo colado: nao gira 180
    local u = d.Unit
    if math.abs(u.Y) > MAX_Y then
        local h = math.sqrt(u.X * u.X + u.Z * u.Z)
        if h < 1e-4 then return end
        local k = math.sqrt(1 - MAX_Y * MAX_Y) / h
        u = Vector3.new(u.X * k, math.sign(u.Y) * MAX_Y, u.Z * k)
    end
    local cur = c.CFrame
    local rot = cur.Rotation
    local pivot = focus and focus.Position
    -- primeira pessoa ou camera longe do foco (cutscene): gira no proprio lugar
    if not pivot or (pos - pivot).Magnitude < 1 or (pos - pivot).Magnitude > 150 then
        local goal = CFrame.lookAt(Vector3.zero, u)
        c.CFrame = CFrame.new(pos) * ((a >= 1) and goal or rot:Lerp(goal, a))
        return
    end
    -- terceira pessoa: a camera ORBITA o seu personagem, que fica no mesmo lugar da tela
    local offset = cur:VectorToObjectSpace(pos - pivot)
    local goal = CFrame.lookAt(Vector3.zero, (point - pivot).Unit)
    for _ = 1, 2 do     -- corrige o deslocamento de ombro (shift lock)
        local d2 = point - (pivot + goal:VectorToWorldSpace(offset))
        if d2.Magnitude < 0.5 then break end
        local v = d2.Unit
        if math.abs(v.Y) > MAX_Y then
            local h = math.sqrt(v.X * v.X + v.Z * v.Z)
            if h < 1e-4 then break end
            local k = math.sqrt(1 - MAX_Y * MAX_Y) / h
            v = Vector3.new(v.X * k, math.sign(v.Y) * MAX_Y, v.Z * k)
        end
        goal = CFrame.lookAt(Vector3.zero, v)
    end
    local newRot = (a >= 1) and goal or rot:Lerp(goal, a)
    c.CFrame = CFrame.new(pivot + newRot:VectorToWorldSpace(offset)) * newRot
end

local function applyChar(root, point, a)
    if not root.Parent or root.Anchored then return false end
    if Combat.charHold and os.clock() - Combat.charHold < 0.1 then return false end
    local hum = root.Parent:FindFirstChildOfClass("Humanoid")
    if hum and (hum.Health <= 0 or hum.PlatformStand) then return false end
    local rp = root.Position
    local flat = Vector3.new(point.X - rp.X, 0, point.Z - rp.Z)
    if flat.Magnitude < 0.05 then return false end
    if hum and hum ~= rotHum then
        releaseRotation()
        if hum.AutoRotate then rotHum, rotPrev = hum, true hum.AutoRotate = false end
    elseif hum and hum.AutoRotate then
        hum.AutoRotate = false      -- o jogo religou: segura enquanto a mira estiver ativa
    end
    local goal = CFrame.lookAt(rp, rp + flat)
    if a >= 1 then
        root.CFrame = goal
    else
        root.CFrame = CFrame.new(rp) * root.CFrame.Rotation:Lerp(goal.Rotation, a)
    end
    return true
end

local function request(slot, req)
    local cur = frame[slot]
    if not cur or frame.prio >= cur.prio then req.prio = frame.prio frame[slot] = req end
end
local function lookCamera(point, a)
    if frame.active then request("cam", { point = point, a = a }) else applyCamera(point, a) end
end
local function lookChar(root, point, a)
    if frame.active then request("char", { root = root, point = point, a = a }) else applyChar(root, point, a) end
end

function Combat.aim(mode, point, a, root)
    if mode ~= "Character" then lookCamera(point, a) end
    if mode ~= "Camera" then
        root = root or myRoot()
        if root then lookChar(root, point, a) end
    end
end

function Combat.aimNearest(folder, range, mode, a, lead, opts)
    local root = myRoot()
    if not root then return false end
    local m, part = Combat.pick({ folder = folder, part = "Root", origin = root.Position, maxDist = range })
    if not m then return false end
    Combat.aim(mode, Combat.predict(part, lead or 0, opts), a, root)
    return true, m, part
end

----------------------------------------------------------------
-- Jobs por frame (um unico BindToRenderStep)
----------------------------------------------------------------
local jobs, jobList, jobsDirty = {}, {}, false
local bound = false
local BIND = "VisionXCombat"
local rsConn

local function renderStep(dt)
    if jobsDirty then
        jobsDirty = false
        table.clear(jobList)
        for _, j in pairs(jobs) do jobList[#jobList + 1] = j end
        table.sort(jobList, function(a, b) return a.seq < b.seq end)
    end
    frame.active, frame.cam, frame.char = true, nil, nil
    for i = 1, #jobList do
        local j = jobList[i]
        if jobs[j.name] == j then
            -- habilidades em uso mandam na mira; o Aim Assist volta quando elas acabam
            frame.prio = (j.name == "Manual") and 1 or 2
            local ok, e = pcall(j.fn, dt)
            if ok then
                j.fails = 0
            else
                j.fails = j.fails + 1
                Combat.err(j.name, e)
                if j.fails >= 5 then
                    jobs[j.name] = nil
                    jobsDirty = true
                    if F[j.name] and S.On[j.name] then Combat.toggle(j.name, false) end  -- botao acompanha
                    Combat.say(j.name .. ": desligado por erros repetidos")
                end
            end
        end
    end
    frame.active = false
    local cam, char = frame.cam, frame.char
    local turned = false
    if char then
        local ok, r = pcall(applyChar, char.root, char.point, char.a)
        turned = ok and r == true
        if not ok then Combat.err("aim", r) end
    end
    if cam then
        local ok, e = pcall(applyCamera, cam.point, cam.a)
        if not ok then Combat.err("aim", e) end
    end
    if not turned then releaseRotation() end
end

local function ensureBound()
    if bound then return end
    bound = true
    local ok = pcall(function()
        VXBind(RunService, BIND, Enum.RenderPriority.Camera.Value + 1, renderStep)
    end)
    if not ok then
        rsConn = VXC(RunService.RenderStepped, renderStep)
    end
end

local function maybeUnbind()
    if bound and next(jobs) == nil then
        bound = false
        pcall(function() RunService:UnbindFromRenderStep(BIND) end)
        if rsConn then rsConn:Disconnect() rsConn = nil end
        if not frame.active then releaseRotation() end
    end
end

local jobSeq = 0
function Combat.addJob(name, fn)
    jobSeq = jobSeq + 1
    jobs[name] = { name = name, fn = fn, fails = 0, seq = jobSeq }
    jobsDirty = true
    ensureBound()
end
function Combat.removeJob(name)
    if jobs[name] then
        jobs[name] = nil
        jobsDirty = true
    end
    maybeUnbind()
end
-- janela temporaria: roda fn por "dur" segundos
function Combat.window(name, dur, fn)
    local untilT = os.clock() + dur
    Combat.addJob(name, function(dt)
        local left = untilT - os.clock()
        if left <= 0 then
            Combat.removeJob(name)
            return
        end
        fn(dt, left)
    end)
end

----------------------------------------------------------------
-- Personagem / animacoes
----------------------------------------------------------------
local charWatch = {}
function Combat.watchChar(key, fn)
    charWatch[key] = fn
end
function Combat.unwatchChar(key)
    charWatch[key] = nil
end

local animWatch = {}
local animConn
local animGen = 0
local function animIdOf(track)
    local a = track.Animation
    local id = a and a.AnimationId
    return id and tostring(id):match("%d+$")
end
local function rewireAnim()
    animGen = animGen + 1
    local my = animGen
    if animConn then animConn:Disconnect() animConn = nil end
    if next(animWatch) == nil then return end
    local ch = lp.Character
    if not ch then return end
    local hum = ch:FindFirstChildOfClass("Humanoid") or ch:WaitForChild("Humanoid", 5)
    local animator = hum and (hum:FindFirstChildOfClass("Animator") or hum:WaitForChild("Animator", 3))
    if not animator or my ~= animGen then return end
    animConn = VXC(animator.AnimationPlayed, function(track)
        local id = animIdOf(track)
        if not id then return end
        for key, w in pairs(animWatch) do
            if w.ids[id] then
                local ok, e = pcall(w.cb, track, id)
                if not ok then Combat.err("anim:" .. key, e) end
            end
        end
    end)
end
function Combat.onAnim(key, ids, cb)
    animWatch[key] = { ids = ids, cb = cb }
    task.spawn(rewireAnim)
end
function Combat.offAnim(key)
    animWatch[key] = nil
    task.spawn(rewireAnim)
end

local initDone = false
local function initEvents()
    if initDone then return end
    initDone = true
    VXC(lp.CharacterAdded, function(ch)
        releaseRotation()
        task.spawn(rewireAnim)
        for key, fn in pairs(charWatch) do
            task.spawn(function()
                local ok, e = pcall(fn, ch)
                if not ok then Combat.err("char:" .. key, e) end
            end)
        end
    end)
end

----------------------------------------------------------------
-- Hooks de habilidades dos personagens (modulo Behavior)
----------------------------------------------------------------
local hooked = {}
local function pathGet(root, names)
    local cur = root
    for i = 1, #names do
        cur = cur and cur:FindFirstChild(names[i])
    end
    return cur
end

function Combat.hookAbility(key, pathNames, ability, handler)
    if hooked[key] then return true end
    if type(hookfunction) ~= "function" then return false, "hookfunction indisponivel neste executor" end
    local mod = pathGet(RS, pathNames)
    if not mod then return false, "modulo " .. pathNames[#pathNames - 1] .. " nao encontrado" end
    local ok, m = pcall(require, mod)
    if not ok or type(m) ~= "table" or type(m.Abilities) ~= "table" then
        return false, "modulo invalido: " .. pathNames[#pathNames - 1]
    end
    local ab = m.Abilities[ability]
    local cb = type(ab) == "table" and ab.Callback
    if type(cb) ~= "function" then return false, "habilidade " .. ability .. " sem Callback" end
    local orig
    local okh, errh = pcall(function()
        orig = hookfunction(cb, function(...)
            local okc, ec = pcall(handler, ...)
            if not okc then Combat.err("hook:" .. key, ec) end
            if type(orig) == "function" then return orig(...) end
        end)
    end)
    if not okh then return false, "hook falhou: " .. tostring(errh) end
    hooked[key] = true
    return true
end

-- fabrica: recurso que dispara uma janela de mira quando a habilidade e usada
local function abilityFeature(key, pathNames, abilities, onCall)
    return {
        start = function()
            local any, msg = false, nil
            for i = 1, #abilities do
                local ab = abilities[i]
                local ok, m = Combat.hookAbility(key .. "." .. ab, pathNames, ab, function(actor, ...)
                    if S.On[key] and isMine(actor) then onCall(ab, actor, ...) end
                end)
                if ok then any = true else msg = m end
            end
            if not any then return false, msg or "hook falhou" end
            return true
        end,
        stop = function() Combat.removeJob(key) end,
    }
end

----------------------------------------------------------------
-- Rede: hook do mouse do jogo + FireServerConnection
----------------------------------------------------------------
local netCache
local function netLib()
    if netCache then return netCache end
    local mods = RS:FindFirstChild("Modules")
    if not mods then return nil end
    local node = mods:FindFirstChild("Network")
    local modScript
    if node and node:IsA("ModuleScript") then
        modScript = node
    elseif node then
        local inner = node:FindFirstChild("Network")
        if inner and inner:IsA("ModuleScript") then modScript = inner end
    end
    if not modScript then
        for _, d in ipairs(mods:GetDescendants()) do
            if d.Name == "Network" and d:IsA("ModuleScript") then modScript = d break end
        end
    end
    if not modScript then return nil end
    local ok, lib = pcall(require, modScript)
    if ok and type(lib) == "table" then
        netCache = lib
        return lib
    end
    return nil
end

local netHooked, netOrig = false, nil
local interceptors = {}   -- [nomeDoRemote] = { [key] = fn(kind, args) }
function Combat.addNetInterceptor(key, remoteName, fn)
    interceptors[remoteName] = interceptors[remoteName] or {}
    interceptors[remoteName][key] = fn
    if netHooked then return true end
    local net = netLib()
    if type(net) ~= "table" or type(net.FireServerConnection) ~= "function" then
        return false, "biblioteca de rede indisponivel"
    end
    if type(hookfunction) ~= "function" then return false, "hookfunction indisponivel neste executor" end
    local okh, errh = pcall(function()
        netOrig = hookfunction(net.FireServerConnection, function(self, name, kind, ...)
            local list = interceptors[name]
            if list then
                local args = table.pack(...)
                for _, fn2 in pairs(list) do
                    local ok2, res = pcall(fn2, kind, args)
                    if not ok2 then Combat.err("net:" .. tostring(name), res) end
                end
                return netOrig(self, name, kind, table.unpack(args, 1, args.n))
            end
            return netOrig(self, name, kind, ...)
        end)
    end)
    if not okh then return false, "hook de rede falhou: " .. tostring(errh) end
    netHooked = true
    return true
end
function Combat.removeNetInterceptor(key, remoteName)
    if interceptors[remoteName] then interceptors[remoteName][key] = nil end
end

local mouseMod
local function getMouseMod()
    if mouseMod then return mouseMod end
    local ok, m = pcall(function()
        return require(RS.Systems.Player.Miscellaneous.GetPlayerMousePosition)
    end)
    if ok and type(m) == "table" and type(m.GetMousePos) == "function" then
        mouseMod = m
        return m
    end
    return nil
end

local silentPoint -- definido mais abaixo

local mouseHooked = false
function Combat.ensureMouseHook()
    if mouseHooked then return true end
    local m = getMouseMod()
    if not m then
        Combat.status.mouse = "modulo GetPlayerMousePosition nao encontrado"
        return false, Combat.status.mouse
    end
    local orig
    local function replacement(...)
        local ok, p = pcall(silentPoint)
        if ok and typeof(p) == "Vector3" then return p end
        return orig(...)
    end
    if type(hookfunction) == "function" then
        local okh, errh = pcall(function() orig = hookfunction(m.GetMousePos, replacement) end)
        if not okh or type(orig) ~= "function" then
            Combat.status.mouse = "hookfunction falhou: " .. tostring(errh)
            return false, Combat.status.mouse
        end
    else
        orig = m.GetMousePos
        m.GetMousePos = replacement
    end
    mouseHooked = true
    Combat.status.mouse = "ok"
    return true
end

function Combat.ensureNetMouse()
    local net = netLib()
    if type(net) ~= "table" or type(net.SetConnection) ~= "function" then return false end
    local ok = pcall(function()
        net:SetConnection("GetMousePosition", "REMOTE_FUNCTION", function()
            local okp, p = pcall(silentPoint)
            if okp and typeof(p) == "Vector3" then return p end
            local m = getMouseMod()
            if m and not UserInputService.MouseEnabled then
                local o2, pos = pcall(m.GetMousePos)
                if o2 and typeof(pos) == "Vector3" then return pos end
            end
            return lp:GetMouse().Hit.Position
        end)
    end)
    return ok
end

----------------------------------------------------------------
-- Atores do jogo (modulo Actors)
----------------------------------------------------------------
local actorsMod, actorsTry = nil, -math.huge
local function actorsTable()
    if not actorsMod and os.clock() - actorsTry >= 2 then
        actorsTry = os.clock()
        local ok, m = pcall(function() return require(RS.Modules.Gameplay.Actors) end)
        if ok and type(m) == "table" then actorsMod = m end
    end
    local t = actorsMod and actorsMod.CurrentActors
    if type(t) == "table" then return t end
    return nil
end
local function mineActor(a)
    return type(a) == "table" and not a.Destroyed and typeof(a.Rig) == "Instance"
        and a.Rig.Parent ~= nil and (a.Player == lp or a.Rig == lp.Character)
end
local function findActor(valid)
    local t = actorsTable()
    if not t then return nil end
    local a = t[lp]
    if valid(a) then return a end
    if lp.Character and valid(t[lp.Character]) then return t[lp.Character] end
    for _, v in pairs(t) do
        if valid(v) then return v end
    end
    return nil
end

----------------------------------------------------------------
-- Gerenciador de recursos
----------------------------------------------------------------
function Combat.toggle(name, on)
    on = on and true or false
    local f = F[name]
    if not f then return false end
    if (S.On[name] or false) == on then
        if Combat.onToggle then pcall(Combat.onToggle, name, on) end
        return true
    end
    S.On[name] = on
    local failMsg
    local fn = on and f.start or f.stop
    if fn then
        local ok, r1, r2 = pcall(fn)
        if not ok then
            Combat.err(name, r1)
            failMsg = tostring(r1)
        elseif r1 == false then
            failMsg = tostring(r2 or "indisponivel")
        end
    end
    if on and failMsg then
        S.On[name] = false
        pcall(function() if f.stop then f.stop() end end)
        Combat.say(name .. ": " .. failMsg)
    end
    refreshTracker()
    if Combat.onToggle then pcall(Combat.onToggle, name, S.On[name] or false) end
    return not failMsg
end

function Combat.disableAll()
    for name in pairs(F) do
        if S.On[name] then Combat.toggle(name, false) end
    end
end

----------------------------------------------------------------
-- RECURSO: Aim Assist (manual)
----------------------------------------------------------------
do
    local cur, hiddenAt
    -- devolve a parte e a pontuacao (menor = melhor); "hidden" = so esta atras de parede
    local function valid(m, fname, origin)
        if typeof(m) ~= "Instance" or not m.Parent or m.Parent.Name ~= fname then return nil end
        if not alive(m) then return nil end
        local part = Combat.partOf(m, S.ManualPart)
        if not part then return nil end
        local score = (part.Position - origin).Magnitude
        if score > S.ManualDist then return nil end
        if S.ManualFov > 0 then
            local c = camera()
            local v, on = c:WorldToViewportPoint(part.Position)
            if not on or v.Z <= 0 then return nil end
            score = (Vector2.new(v.X, v.Y) - Vector2.new(c.ViewportSize.X / 2, c.ViewportSize.Y / 2)).Magnitude
            if score > S.ManualFov and not S.ManualSticky then return nil end
        end
        if S.ManualWall and not Combat.visible(part) then return nil, nil, true end
        return part, score
    end
    local function step(dt)
        local root = myRoot()
        if not root or not camera() or not alive(lp.Character) then cur = nil return end
        local fname = enemyFolderName(S.ManualTarget)
        local part, score, hidden
        if cur then part, score, hidden = valid(cur, fname, root.Position) end
        if hidden and S.ManualSticky then
            -- alvo travado passou atras de algo: espera um pouco sem mirar atraves da parede
            hiddenAt = hiddenAt or os.clock()
            if os.clock() - hiddenAt < 0.35 then return end
        else
            hiddenAt = nil
        end
        if not part or not S.ManualSticky then
            local m, p, best = Combat.pick({
                folder = fname, part = S.ManualPart, origin = root.Position,
                maxDist = S.ManualDist,
                fov = S.ManualFov > 0 and S.ManualFov or nil,
                screen = S.ManualFov > 0,
                wall = S.ManualWall,
            })
            if not m then
                cur, part = nil, nil
            elseif not part or (m ~= cur and best < score * 0.8 - 2) then
                -- so troca quando o novo alvo e claramente melhor (evita ficar alternando)
                cur, part, hiddenAt = m, p, nil
            end
        end
        if not part then return end
        local point = Combat.predict(part, S.ManualLead, { ping = S.ManualPing })
        Combat.aim(S.ManualMode, point, alphaS(S.ManualStrength, dt), root)
    end
    F.Manual = {
        start = function() Combat.addJob("Manual", step) end,
        stop = function() Combat.removeJob("Manual") cur, hiddenAt = nil, nil end,
    }
end

----------------------------------------------------------------
-- RECURSO: Silent Aim (posicao do mouse que o jogo envia ao servidor)
----------------------------------------------------------------
do
    local function mouseScreen()
        local c = camera()
        local vs = c and c.ViewportSize or Vector2.new(0, 0)
        if UserInputService.MouseEnabled then return UserInputService:GetMouseLocation() end
        return Vector2.new(vs.X / 2, vs.Y / 2)
    end

    silentPoint = function()
        if not S.On.Silent then return nil end
        local root = myRoot()
        if not root then return nil end
        local sel = S.SilentSel
        local name = charName()
        local po = { ping = S.SilentPing }
        if name == "Dusekkar" and sel["Plasma Beam"] then
            local _, part = Combat.pick({ folder = "Killers", part = "Root", origin = root.Position })
            if part then return Combat.predict(part, S.SilentLead, po) end
            return nil
        end
        local void = name == "Noli" and sel["Void Star"]
        local corrupt = name == "c00lkidd" and sel["Corrupt Nature"]
        local infernal = name == "Sixer" and sel["Infernal Cry"]
        local hunter = name == "Nosferatu" and sel["Hunter's Feast"]
        if void or corrupt or infernal or hunter then
            local m, part = Combat.pick({
                folder = "Survivors", part = "Root", screen = true,
                screenPoint = mouseScreen(), origin = root.Position,
            })
            if m then
                if void then
                    local leg = m:FindFirstChild("Left Leg") or m:FindFirstChild("LeftFoot")
                    if leg and leg:IsA("BasePart") then return leg.Position end
                end
                return Combat.predict(part, S.SilentLead, po)
            end
        end
        return nil
    end

    -- Jane Doe: Silent Aim do Crystal Pitch (responde GetMousePosition / GetCameraCF do jogo
    -- com a mira balistica ja calculada). So isso: sem hatchet e sem mexer na carga do cristal.
    local JaneSilent = (function()
        local RunService = game:GetService("RunService")
        local Stats = game:GetService("Stats")
        local WS = game:GetService("Workspace")
        local RSv = game:GetService("ReplicatedStorage")
        local clock = os.clock
        local clamp, min, max, abs, sqrt, atan2, cos = math.clamp, math.min, math.max, math.abs, math.sqrt, math.atan2, math.cos
        local V3, V2, CF = Vector3.new, Vector2.new, CFrame.new
        local Angles = CFrame.Angles
        local ZERO = Vector3.zero

        local GATE_NAME = "JaneDoe"
        local RANGE, AIM_OFFSET = 600, -0.3
        local SPEED, GRAVITY, PITCH_OFFSET = 250, 40, math.atan(1 / 3)
        local SPEED_SQ = SPEED * SPEED
        local SPEED_4 = SPEED_SQ * SPEED_SQ

        local rayParams = RaycastParams.new()
        rayParams.FilterType = Enum.RaycastFilterType.Exclude
        rayParams.IgnoreWater = true

        local motion = setmetatable({}, { __mode = "k" })
        local cachedPing, lastPingAt = 0.05, 0
        local remote, origInvoke
        local hbConn
        local token = 0
        local installed = false

        local function isJaneDoe(char)
            return char ~= nil and (char.Name == GATE_NAME or char:GetAttribute("CharacterName") == GATE_NAME)
        end

        local function localContext()
            local char = lp.Character
            if not isJaneDoe(char) then return nil end
            return char:FindFirstChild("HumanoidRootPart"), char
        end

        local function getSpawn(root)
            local hum = root.Parent and root.Parent:FindFirstChildOfClass("Humanoid")
            local hip = hum and hum.HipHeight or 1.35
            return root.Position + V3(0, (hip + root.Size.Y * 0.5) * 0.5, 0)
        end

        local function getPing()
            local now = clock()
            if now - lastPingAt >= 0.25 then
                lastPingAt = now
                local ok, ms = pcall(function()
                    return Stats.Network.ServerStatsItem["Data Ping"]:GetValue()
                end)
                if ok and type(ms) == "number" and ms == ms then
                    cachedPing = clamp((ms * 0.001) * 0.55, 0.02, 0.35)
                end
            end
            return cachedPing
        end

        local function eachKiller(char, visit)
            local pf = WS:FindFirstChild("Players")
            local folder = pf and pf:FindFirstChild("Killers")
            if not folder then return end
            for _, model in ipairs(folder:GetChildren()) do
                if model ~= char and model:IsA("Model") then
                    local root = model:FindFirstChild("HumanoidRootPart")
                    local hum = model:FindFirstChildOfClass("Humanoid")
                    if root and hum and hum.Health > 0 then visit(root, hum, model) end
                end
            end
        end

        -- historico de posicoes: a velocidade vem do deslocamento real (a rede atualiza em
        -- degraus, entao velocidade instantanea/suavizada erra principalmente de lado)
        local RING = 20
        local function sampleTarget(root, hum)
            local now = clock()
            local d = motion[root]
            if not d then
                d = { ts = {}, ps = {}, i = 0, n = 0 }
                motion[root] = d
            end
            local last = d.ts[d.i]
            if last and now - last < 0.012 then return end
            d.i = d.i % RING + 1
            d.ts[d.i], d.ps[d.i] = now, root.Position
            d.n = min(d.n + 1, RING)
            local state = hum:GetState()
            d.airborne = state == Enum.HumanoidStateType.Freefall or state == Enum.HumanoidStateType.Jumping
        end

        -- velocidade media entre (agora - fim) e (agora - ini) segundos atras
        local function windowVel(d, ini, fim)
            if not d or d.n < 3 then return nil end
            local newest = d.ts[d.i]
            local idxA, idxB
            local idx = d.i
            for _ = 1, d.n do
                local age = newest - d.ts[idx]
                if not idxA and age >= ini then idxA = idx end
                idxB = idx
                if age >= fim then break end
                idx = (idx - 2) % RING + 1
            end
            if not idxA then idxA = d.i end
            local dt = d.ts[idxA] - d.ts[idxB]
            if dt < 0.03 then return nil end
            return (d.ps[idxA] - d.ps[idxB]) / dt
        end

        local function predictPos(root, leadTime, useOffset)
            local t = clamp(leadTime, 0, 1.6)
            local d = motion[root]
            local base = useOffset and (root.Position + V3(0, AIM_OFFSET, 0)) or root.Position
            local vNow = windowVel(d, 0, 0.14) or root.AssemblyLinearVelocity
            local vOld = windowVel(d, 0.14, 0.30)
            local airborne = d and d.airborne or false
            if (vNow * V3(1, 0, 1)).Magnitude > 120 then vNow = ZERO end -- teleporte

            local scale = 1
            local accel = ZERO
            if vOld then
                local fn, fo = vNow * V3(1, 0, 1), vOld * V3(1, 0, 1)
                if fn.Magnitude > 3 and fo.Magnitude > 3 then
                    local dot = fn.Unit:Dot(fo.Unit)
                    if dot < -0.3 then scale = 0.35 -- inverteu o lado agora
                    elseif dot < 0.6 then scale = 0.7 end
                end
                accel = (fn - fo) / 0.16
                if accel.Magnitude > 60 then accel = accel.Unit * 60 end
                accel = accel * 0.5
            end

            local et = t * scale
            local pred = base + V3(vNow.X * et + accel.X * 0.5 * et * et, 0, vNow.Z * et + accel.Z * 0.5 * et * et)
            if airborne then
                pred = pred + V3(0, vNow.Y * t - 0.5 * WS.Gravity * t * t, 0)
            else
                pred = pred + V3(0, vNow.Y * et, 0)
            end

            local moveVec = pred - base
            if moveVec.Magnitude > 1.0 then
                rayParams.FilterDescendantsInstances = { lp.Character, root.Parent }
                local hit = WS:Raycast(base, moveVec, rayParams)
                if hit then pred = hit.Position - moveVec.Unit * 1.2 end
            end
            if pred.Y < base.Y - 3 then
                rayParams.FilterDescendantsInstances = { lp.Character, root.Parent }
                local floor = WS:Raycast(base, V3(0, -60, 0), rayParams)
                if floor then pred = V3(pred.X, max(pred.Y, floor.Position.Y + 2.2), pred.Z) end
            end
            return pred
        end

        local function solveBallistics(targetRoot, spawn)
            local ping = getPing() + (S.SilentLead or 0.15)
            local t = (targetRoot.Position - spawn).Magnitude / SPEED
            local aimPos, angle = targetRoot.Position, 0
            for _ = 1, 6 do
                aimPos = predictPos(targetRoot, t + ping, true)
                local delta = aimPos - spawn
                local dx = sqrt(delta.X * delta.X + delta.Z * delta.Z)
                local dy = delta.Y
                local disc = SPEED_4 - GRAVITY * (GRAVITY * dx * dx + 2 * dy * SPEED_SQ)
                if disc >= 0 and dx > 0.01 then
                    angle = atan2(SPEED_SQ - sqrt(disc), GRAVITY * dx)
                else
                    angle = atan2(dy, max(dx, 0.01))
                end
                local newT = dx / (SPEED * max(cos(angle), 0.15))
                if abs(newT - t) < 0.008 then break end
                t = newT
            end
            return aimPos, angle
        end

        local function pickTarget(char, myRoot)
            local cam = WS.CurrentCamera
            if not cam then return nil end
            local center = cam.ViewportSize * 0.5
            local camPos = cam.CFrame.Position
            local myPos = myRoot.Position
            local best, bestScore
            rayParams.FilterDescendantsInstances = { char }
            eachKiller(char, function(root, _, model)
                local pos = root.Position
                local dist = (pos - myPos).Magnitude
                if dist > RANGE then return end
                local scr, onScreen = cam:WorldToViewportPoint(pos)
                local score = (onScreen and (V2(scr.X, scr.Y) - center).Magnitude or 10000) + dist * 0.5
                local hit = WS:Raycast(camPos, pos - camPos, rayParams)
                if hit and not hit.Instance:IsDescendantOf(model) then score = score + 5000 end
                if not bestScore or score < bestScore then best, bestScore = root, score end
            end)
            return best
        end

        local function answer(request)
            local myRoot, char = localContext()
            if not myRoot then return nil end
            local target = pickTarget(char, myRoot)
            if not target then return nil end
            local spawn = getSpawn(myRoot)
            local aimPos, angle = solveBallistics(target, spawn)
            if request == "GetMousePosition" then return aimPos end
            local cam = WS.CurrentCamera
            if not cam then return nil end
            local camPos = cam.CFrame.Position
            local delta = aimPos - spawn
            local flat = V3(delta.X, 0, delta.Z)
            if flat.Magnitude < 0.01 then
                return CF(camPos, camPos + V3(0, delta.Y >= 0 and 1 or -1, 0))
            end
            return CF(camPos, camPos + flat.Unit) * Angles(angle - PITCH_OFFSET, 0, 0)
        end

        local function invokeHandler(request, ...)
            if installed and S.On.Silent and S.SilentSel["Crystal Pitch"] and isJaneDoe(lp.Character)
                and (request == "GetMousePosition" or request == "GetCameraCF") then
                local ok, res = pcall(answer, request)
                if ok and res ~= nil then return res end
            end
            if type(origInvoke) == "function" then return origInvoke(request, ...) end
        end

        local J = {}

        local function uninstall()
            token = token + 1
            installed = false
            if hbConn then hbConn:Disconnect() hbConn = nil end
            if remote and type(origInvoke) == "function" and typeof(getcallbackvalue) == "function" then
                local okc, cur = pcall(getcallbackvalue, remote, "OnClientInvoke")
                if okc and cur == invokeHandler then pcall(function() remote.OnClientInvoke = origInvoke end) end
            end
            origInvoke = nil
        end

        local function install()
            if installed then return true end
            if typeof(getcallbackvalue) ~= "function" then return false, "getcallbackvalue indisponivel neste executor" end
            installed = true
            token = token + 1
            local my = token
            hbConn = RunService.Heartbeat:Connect(function()
                local myRoot, char = localContext()
                if myRoot then eachKiller(char, sampleTarget) end
            end)
            task.spawn(function()
                local ok, found = pcall(function()
                    return RSv:WaitForChild("Modules", 10):WaitForChild("Network", 10)
                        :WaitForChild("Network", 10):WaitForChild("RemoteFunction", 10)
                end)
                if not ok or not found or my ~= token then return end
                remote = found
                -- mantem o handler no lugar mesmo se o jogo registrar outro depois
                while my == token do
                    local okCb, cur = pcall(getcallbackvalue, remote, "OnClientInvoke")
                    if okCb and type(cur) == "function" and cur ~= invokeHandler then
                        origInvoke = cur
                        remote.OnClientInvoke = invokeHandler
                    end
                    task.wait(1)
                end
            end)
            return true
        end

        -- liga so quando o personagem e a Jane Doe e o Silent esta ligado
        function J.sync()
            if S.On.Silent and isJaneDoe(lp.Character) then
                return install()
            end
            uninstall()
            return true
        end
        function J.stop() uninstall() end
        return J
    end)()

    F.Silent = {
        start = function()
            local okMouse, msgMouse = Combat.ensureMouseHook()
            local netOk = netLib() ~= nil
            if not okMouse and not netOk then return false, msgMouse or "sem canal de mira" end
            Combat.watchChar("Silent", function(ch)
                if not S.On.Silent then return end
                task.wait(1)
                pcall(JaneSilent.sync)
                if lp.Character == ch and charName() == "Dusekkar" then
                    Combat.ensureNetMouse()
                    task.delay(3, function()
                        if lp.Character == ch and S.On.Silent then Combat.ensureNetMouse() end
                    end)
                end
            end)
            if lp.Character and charName() == "Dusekkar" then Combat.ensureNetMouse() end
            pcall(JaneSilent.sync)
            if Combat.azureSilentStart then pcall(Combat.azureSilentStart) end
            if not okMouse then Combat.say("Silent: so Plasma Beam disponivel (" .. tostring(msgMouse) .. ")") end
            return true
        end,
        stop = function()
            Combat.unwatchChar("Silent")
            pcall(JaneSilent.stop)
            if Combat.azureSilentStop then pcall(Combat.azureSilentStop) end
        end,
    }
end

----------------------------------------------------------------
-- SOBREVIVENTES
----------------------------------------------------------------
-- Jane Doe: Crystal Aim e Hatchet Aim
do
    local PATH = { "Assets", "Survivors", "JaneDoe", "Behavior" }
    local function crystal(actor, flag)
        if not isMine(actor) then return end
        Combat.janeChar = lp.Character
        if flag == true and S.On.JaneCrystal then
            Combat.addJob("JaneCrystal", function(dt)
                local st = type(actor) == "table" and actor.State
                if type(st) ~= "table" or not st.IsCrystalEquipped then
                    Combat.removeJob("JaneCrystal")
                    return
                end
                Combat.aimNearest("Killers", 150, S.JaneMode, alphaS(S.JaneStrength, dt), S.JaneLead, { ping = true })
            end)
        else
            Combat.removeJob("JaneCrystal")
        end
    end
    local function axe(actor)
        if not isMine(actor) or not S.On.JaneAxe then return end
        Combat.window("JaneAxe", 0.6, function(dt)
            Combat.aimNearest("Killers", 60, S.JaneMode, alphaS(S.JaneStrength + 10, dt), S.JaneLead, { ping = true })
        end)
    end
    local function ensure()
        local ok1, m1 = Combat.hookAbility("Jane.Crystal", PATH, "Crystal", crystal)
        local ok2, m2 = Combat.hookAbility("Jane.Axe", PATH, "Axe", axe)
        if not ok1 and not ok2 then return false, m1 or m2 end
        return true
    end
    F.JaneCrystal = { start = ensure, stop = function() Combat.removeJob("JaneCrystal") end }
    F.JaneAxe = { start = ensure, stop = function() Combat.removeJob("JaneAxe") end }
end

-- Dusekkar: Protection Wallbang (rage) - o raio ignora parede/tela/raio de alvo
do
    local wb = { on = false, oldScreen = nil, oldRadius = nil, util = nil, radiusFn = nil }
    F.PlasmaWall = {
        start = function()
            if type(hookfunction) ~= "function" or not (debug and debug.getupvalue) then
                return false, "executor sem hookfunction/debug.getupvalue"
            end
            local okU, util = pcall(function() return require(RS.Modules.Utilities.Util) end)
            local okB, beh = pcall(function() return require(RS.Assets.Survivors.Dusekkar.Behavior) end)
            if not (okU and okB and type(util) == "table" and type(beh) == "table") then
                return false, "modulos do Dusekkar nao encontrados"
            end
            if type(util.IsOnScreen) ~= "function" or type(beh.Created) ~= "function" then
                return false, "funcoes do Dusekkar nao encontradas"
            end
            local okR, radiusFn = pcall(debug.getupvalue, beh.Created, 3)
            if not okR or type(radiusFn) ~= "function" then
                return false, "funcao de raio nao encontrada"
            end
            wb.util, wb.radiusFn = util, radiusFn
            local ok1, o1 = pcall(hookfunction, util.IsOnScreen, function() return true end)
            local ok2, o2 = pcall(hookfunction, radiusFn, function() return true, 0 end)
            if not (ok1 and ok2 and type(o1) == "function" and type(o2) == "function") then
                if ok1 and type(o1) == "function" then pcall(hookfunction, util.IsOnScreen, o1) end
                if ok2 and type(o2) == "function" then pcall(hookfunction, radiusFn, o2) end
                return false, "hook falhou"
            end
            wb.oldScreen, wb.oldRadius, wb.on = o1, o2, true
            return true
        end,
        stop = function()
            if not wb.on then return end
            wb.on = false
            if wb.oldScreen and wb.util then pcall(hookfunction, wb.util.IsOnScreen, wb.oldScreen) end
            if wb.oldRadius and wb.radiusFn then pcall(hookfunction, wb.radiusFn, wb.oldRadius) end
            wb.oldScreen, wb.oldRadius = nil, nil
        end,
    }
end

-- Dusekkar: Plasma Beam Aim (trava a camera enquanto o raio esta ativo)
do
    local IDS = { ["77894750279891"] = true, ["118933622288262"] = true }
    local token
    local function pickTarget(root)
        local names = (S.PlasmaTarget == "Survivor") and { "Survivors" }
            or (S.PlasmaTarget == "Nearest") and { "Killers", "Survivors" } or { "Killers" }
        local bestVis, bestVisD, bestAny, bestAnyD
        for i = 1, #names do
            local f = teamFolder(names[i])
            if f then
                for _, m in ipairs(f:GetChildren()) do
                    if m:IsA("Model") and m ~= lp.Character and alive(m) then
                        local r = rootOf(m)
                        if r then
                            local d = (r.Position - root.Position).Magnitude
                            if not bestAnyD or d < bestAnyD then bestAny, bestAnyD = r, d end
                            if (not bestVisD or d < bestVisD) and Combat.visible(r, root.Position) then
                                bestVis, bestVisD = r, d
                            end
                        end
                    end
                end
            end
        end
        if bestVis then return bestVis end
        if bestAny and bestAnyD < 30 then return bestAny end
        return nil
    end
    F.Plasma = {
        start = function()
            Combat.onAnim("Plasma", IDS, function(track)
                if charName() ~= "Dusekkar" then return end
                local mine = {}
                token = mine
                local t0 = os.clock()
                local c1, c2, last
                local function done()
                    if c1 then c1:Disconnect() c2:Disconnect() c1, c2 = nil, nil end
                    if token == mine then Combat.removeJob("Plasma") end
                end
                c1 = VXC(track.Stopped, done)
                c2 = VXC(track.Ended, done)
                Combat.addJob("Plasma", function()
                    local root = myRoot()
                    if not root or token ~= mine or os.clock() - t0 > 12 then
                        done()
                        Combat.removeJob("Plasma")
                        return
                    end
                    local tr = pickTarget(root)
                    if last and tr ~= last and last.Parent and alive(last.Parent) and Combat.visible(last, root.Position)
                        and (not tr or (tr.Position - root.Position).Magnitude > (last.Position - root.Position).Magnitude * 0.75) then
                        tr = last
                    end
                    last = tr
                    if not tr then return end
                    local c = camera()
                    local dist = (tr.Position - c.CFrame.Position).Magnitude
                    local point = Combat.predict(tr, dist / 500 * S.PlasmaLead, {}) + Vector3.new(0, 1.5, 0)
                    Combat.aim("Both", point, 1, root)
                end)
            end)
            return true
        end,
        stop = function()
            Combat.offAnim("Plasma")
            Combat.removeJob("Plasma")
            token = nil
        end,
    }
end

-- Elliot: Pizza Aimbot
F.Pizza = abilityFeature("Pizza", { "Assets", "Survivors", "Elliot", "Behavior" }, { "ThrowPizza" }, function()
    if charName() ~= "Elliot" then return end
    local root = myRoot()
    local f = teamFolder("Survivors")
    if not root or not f then return end
    local target, bestScore
    for _, m in ipairs(f:GetChildren()) do
        if m:IsA("Model") and m ~= lp.Character and alive(m) then
            local r = rootOf(m)
            if r then
                local d = (r.Position - root.Position).Magnitude
                if d <= 50 then
                    local h = m:FindFirstChildOfClass("Humanoid")
                    local score = S.PizzaLowHP and (h.Health / math.max(h.MaxHealth, 1)) or d
                    if not bestScore or score < bestScore then target, bestScore = m, score end
                end
            end
        end
    end
    if not target then return end
    Combat.window("Pizza", 0.6, function(dt)
        local r = myRoot()
        local tr = rootOf(target)
        if not r or not tr or not alive(target) then
            Combat.removeJob("Pizza")
            return
        end
        local point, t = Combat.intercept(r.Position, tr, S.PizzaSpeed, S.PizzaLead, { ping = true })
        point = point + Vector3.new(0, 0.5 * workspace.Gravity * t * t * 0.2, 0)
        Combat.aim(S.PizzaMode, point, alphaS(S.PizzaStrength, dt), r)
    end)
end)

-- Chance: ajuda de mira do tiro (animacao AimGun)
do
    local function collectIds()
        local ids = {}
        local function add(s)
            local n = tostring(s or ""):match("%d+$")
            if n then ids[n] = true end
        end
        pcall(function()
            local cfg = require(RS.Assets.Survivors.Chance.Config)
            add(cfg.Animations.AimGun)
        end)
        pcall(function()
            local skins = RS.Assets.Skins.Survivors:FindFirstChild("Chance")
            if skins then
                for _, sk in ipairs(skins:GetChildren()) do
                    local c = sk:FindFirstChild("Config")
                    if c then
                        local ok, m = pcall(require, c)
                        if ok and type(m) == "table" and type(m.Animations) == "table" then add(m.Animations.AimGun) end
                    end
                end
            end
        end)
        return ids
    end
    F.Chance = {
        start = function()
            local ids = collectIds()
            if next(ids) == nil then return false, "animacao AimGun nao encontrada" end
            Combat.onAnim("Chance", ids, function()
                -- alvo travado e velocidade suavizada durante toda a mira
                local target, vel = nil, nil
                local untilT = os.clock() + S.ChanceTime
                Combat.addJob("Chance", function(dt)
                    local root = myRoot()
                    if not root or os.clock() >= untilT then
                        Combat.removeJob("Chance")
                        return
                    end
                    local part = target and target.Parent and target.Parent:FindFirstChildOfClass("Humanoid") and target
                    if not part then
                        local _, p = Combat.pick({ folder = "Killers", part = "Root", origin = root.Position, maxDist = 120 })
                        target, part, vel = p, p, nil
                    end
                    if not part then return end
                    -- velocidade de caminhada do alvo: nao salta com dash/teleporte/lag
                    local hum = part.Parent:FindFirstChildOfClass("Humanoid")
                    local raw = hum and hum.MoveDirection * hum.WalkSpeed or Vector3.zero
                    raw = Vector3.new(raw.X, 0, raw.Z)
                    vel = vel and vel:Lerp(raw, 1 - math.exp(-dt * 8)) or raw
                    local d = (part.Position - root.Position).Magnitude
                    local t = math.min(d * 0.0139, 0.45) * (S.ChanceLead / 100)
                    local point = part.Position + vel * t
                    Combat.aim(S.ChanceMode, point, alphaS(S.ChanceStrength, dt), root)
                end)
            end)
            return true
        end,
        stop = function() Combat.offAnim("Chance") Combat.removeJob("Chance") end,
    }
end

-- Shedletsky: Slash Aimbot
F.Slash = abilityFeature("Slash", { "Assets", "Survivors", "Shedletsky", "Behavior" }, { "Slash" }, function()
    Combat.window("Slash", 0.6, function(dt)
        Combat.aimNearest("Killers", S.SlashRange, S.SlashMode, alphaS(S.SlashStrength, dt), S.SlashLead, {})
    end)
end)

-- Guest 1337: Punch Aim e Charge Aim
F.GuestPunch = abilityFeature("GuestPunch", { "Assets", "Survivors", "Guest1337", "Behavior" }, { "Punch" }, function()
    Combat.window("GuestPunch", 0.45, function(dt)
        Combat.aimNearest("Killers", S.GuestRange, S.GuestMode, alphaS(S.GuestStrength, dt), 0.15, {})
    end)
end)

do
    local charging = false
    local function step()
        local ch = lp.Character
        local root = myRoot()
        local hum = ch and ch:FindFirstChildOfClass("Humanoid")
        if not ch or not root or not hum then return end
        local sm = ch:FindFirstChild("SpeedMultipliers")
        if sm and sm:FindFirstChild("Guest1337Charge") then
            charging = true
            local _, part = Combat.pick({ folder = "Killers", part = "Root", origin = root.Position })
            if part then
                local goal = Vector3.new(part.Position.X, root.Position.Y, part.Position.Z)
                lookChar(root, goal, 1)
                local dir = goal - root.Position
                if dir.Magnitude > 0.05 then hum:Move(dir.Unit) end
            end
        elseif charging then
            charging = false
            hum:Move(Vector3.zero)
        end
    end
    F.GuestCharge = {
        start = function() Combat.addJob("GuestCharge", step) end,
        stop = function()
            Combat.removeJob("GuestCharge")
            local hum = lp.Character and lp.Character:FindFirstChildOfClass("Humanoid")
            if charging and hum then hum:Move(Vector3.zero) end
            charging = false
        end,
    }
end

----------------------------------------------------------------
-- KILLERS
----------------------------------------------------------------
-- 1x1x1x1: Mass Infection e Entanglement
do
    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Exclude
    params.IgnoreWater = true

    -- ha linha reta ate o ponto? pecas invisiveis ou sem colisao nao contam como parede
    local function clearPath(from, to)
        local filter = {}
        local pf = workspace:FindFirstChild("Players")
        if pf then filter[#filter + 1] = pf end
        if lp.Character then filter[#filter + 1] = lp.Character end
        for _ = 1, 12 do
            params.FilterDescendantsInstances = filter
            local hit = workspace:Raycast(from, to - from, params)
            if not hit then return true end
            local p = hit.Instance
            if not p:IsA("BasePart") or (p.CanCollide and p.Transparency < 0.9) then return false end
            filter[#filter + 1] = p
        end
        return false
    end

    -- visivel se a cabeca OU o corpo do seu personagem alcanca a cabeca OU o corpo do alvo
    local function seen(m)
        local root = myRoot()
        local tr = rootOf(m)
        if not root or not tr then return false end
        local eyes = root.Position + Vector3.new(0, 1.5, 0)
        local head = m:FindFirstChild("Head")
        local points = { tr.Position, head and head.Position or (tr.Position + Vector3.new(0, 1.5, 0)) }
        for i = 1, #points do
            if clearPath(eyes, points[i]) or clearPath(root.Position, points[i]) then return true end
        end
        return false
    end

    local function acquire()
        local skip = {}
        for _ = 1, 10 do
            local m = Combat.pick({
                folder = "Survivors", part = "Root", screen = true, onScreen = true,
                fov = S.OneFov, skip = skip,
            })
            if not m then return nil end
            if not S.OneWall or seen(m) then return m end
            skip[m] = true -- atras da parede: tenta o proximo
        end
        return nil
    end

    F.OneX = abilityFeature("OneX", { "Assets", "Killers", "1x1x1x1", "Behavior" }, { "MassInfection", "Entanglement" }, function(ab)
        local mass = ab == "MassInfection"
        local lead = mass and S.OneMassLead or S.OneEntLead
        if lead > 1 then lead = lead * 0.65 end
        local target = acquire()
        -- se nao houver alvo no momento do clique, continua procurando durante o golpe
        Combat.window("OneX", (mass and 0.6 or 0.45) + (mass and 1.0 or 0.3), function(dt)
            local tr = target and rootOf(target)
            if not tr or not alive(target) or (S.OneWall and not seen(target)) then
                target = acquire()
                tr = target and rootOf(target)
            end
            if not tr then return end
            Combat.aim("Both", Combat.predict(tr, lead, { maxLead = 2.5 }), alphaS(S.OneStrength, dt))
        end)
    end)
end

-- John Doe: Corrupt Energy (com Spin e Double Strike)
F.JohnDoe = abilityFeature("JohnDoe", { "Assets", "Killers", "JohnDoe", "Behavior" }, { "CorruptEnergy" }, function()
    local root = myRoot()
    if not root then return end
    local m = Combat.pick({ folder = "Survivors", part = "Root", origin = root.Position })
    if not m then return end
    Combat.window("JohnDoe", 0.7 + 2.5, function(dt, left)
        local r = myRoot()
        local tr = rootOf(m)
        if not r or not tr or not alive(m) then Combat.removeJob("JohnDoe") return end
        local p = Combat.predict(tr, S.JohnLead, { maxLead = 2.5 })
        if Vector3.new(p.X - r.Position.X, 0, p.Z - r.Position.Z).Magnitude < 0.05 then return end
        local aimP = p
        if S.JohnDouble then
            local dir = (p - r.Position).Unit
            local right = CFrame.lookAt(Vector3.zero, dir).RightVector
            aimP = p + right * (math.sin(os.clock() * 25) * 20)
        end
        local a = alphaS(S.JohnStrength, dt)
        if S.JohnSpin then
            if left > 0.15 then
                local spun = r.CFrame * CFrame.Angles(0, math.rad(S.JohnSpinSpeed * dt * 60), 0)
                lookChar(r, r.Position + spun.LookVector * 5, 1)
            else
                lookChar(r, aimP, math.min(1, a * 2))
            end
        else
            lookCamera(p, alphaS(20, dt))
            lookChar(r, aimP, a)
        end
    end)
end)

-- Sixer: Demonic Pursuit
F.Sixer = abilityFeature("Sixer", { "Assets", "Killers", "Sixer", "Behavior" }, { "DemonicPursuit" }, function()
    Combat.window("Sixer", 1.5, function(dt)
        Combat.aimNearest("Survivors", math.huge, "Camera", alphaS(S.SixerStrength, dt), S.SixerLead, {})
    end)
end)

-- Azure: Tentacles (Grab) aimbot da camera + Spikes (Unearthing)
do
    local grab = { nextScan = 0, target = nil, actor = nil, actorAt = 0, sig = -math.huge }
    local REMOTE_SUFFIX = "AzureUpdateCameraLookVector"

    local function azureActor()
        local now = os.clock()
        if now < grab.actorAt then return grab.actor end
        grab.actorAt = now + 0.2
        grab.actor = findActor(function(a)
            return mineActor(a) and type(a.State) == "table" and type(a.Config) == "table" and type(a.Config.Grab) == "table"
        end)
        return grab.actor
    end

    local function grabAimPoint()
        local actor = azureActor()
        local rig = actor and actor.Rig or lp.Character
        if not rig or not rig.Parent then return nil end
        local st = actor and actor.State
        if st and (st.GrabbedRoot or st.ControllingGolem) then return nil end
        local root = rig.PrimaryPart or rootOf(rig)
        if not root or not alive(rig) then return nil end
        local cfg = actor and actor.Config and actor.Config.Grab or {}
        local range = cfg.HookRange or 60
        local speed = cfg.HookSpeed or 270
        if speed <= 0 then return nil end
        local now = os.clock()
        if now >= grab.nextScan then
            grab.nextScan = now + 0.1
            grab.target = Combat.pick({ folder = "Survivors", part = "Root", origin = root.Position, maxDist = range, noUndetectable = true })
        end
        local tr = liveRoot(grab.target, "Survivors", root.Position, range, true)
        if not tr then return nil end
        local v = velOf(tr)
        local extra = 0.03
        local rel = tr.Position + v * extra - root.Position
        local t = math.clamp(interceptTime(rel, v, speed) + extra, 0, 0.4)
        local point = tr.Position + v * t
        local d = point - root.Position
        if d.Magnitude > range then point = root.Position + d.Unit * range end
        return point
    end

    -- Aimbot da camera: o jogo marca State.GrabAimingSequence enquanto o Grab e mirado
    -- (mesmo sinal que o script de referencia usa); nesse periodo a camera segue o alvo.
    local function grabStep(dt)
        local actor = azureActor()
        local st = actor and actor.State
        if not st or st.GrabAimingSequence ~= true then return end
        local p = grabAimPoint()
        if p then Combat.aim("Camera", p, alphaS(S.AzureStrength, dt)) end
    end
    -- Silent Aim (chip "Azure Tentacles"): troca a direcao enviada ao servidor, camera parada
    function Combat.azureSilentStart()
        Combat.addNetInterceptor("AzureSilent", lp.Name .. REMOTE_SUFFIX, function(kind, args)
            if S.On.Silent and S.SilentSel["Azure Tentacles"] and kind == "UREMOTE_EVENT"
                and typeof(args[1]) == "Vector3" then
                local p = grabAimPoint()
                if p then
                    local a = azureActor()
                    if a and a.State then a.State.CameraLookPosition = p end
                    args[1] = p
                end
            end
        end)
    end
    function Combat.azureSilentStop()
        Combat.removeNetInterceptor("AzureSilent", lp.Name .. REMOTE_SUFFIX)
    end

    F.AzureGrab = {
        start = function()
            if not actorsTable() then Combat.say("Azure: aguardando modulo Actors") end
            Combat.addJob("AzureGrab", grabStep)
            return true
        end,
        stop = function() Combat.removeJob("AzureGrab") end,
    }

    -- Spikes
    local sp = { mode = nil, endT = 0, track = nil, target = nil, refresh = 0, supp = nil, actor = nil, patch = nil, scanAt = 0 }
    local function spClear() sp.mode, sp.endT, sp.track, sp.target = nil, 0, nil, nil end
    local function spRestore()
        if sp.patch then
            local e = sp.patch
            if e.entry.Callback == e.wrapper then e.entry.Callback = e.orig end
            sp.patch = nil
        end
    end
    local function spPatch(actor)
        local beh = actor.Behavior
        local entry = beh and beh.Abilities and beh.Abilities.Blossom
        if type(entry) ~= "table" or type(entry.Callback) ~= "function" then return end
        if sp.patch and sp.patch.entry == entry and entry.Callback == sp.patch.wrapper then return end
        spRestore()
        local orig = entry.Callback
        local function wrapper(self, mode, ...)
            local pack = table.pack(orig(self, mode, ...))
            if self == sp.actor then
                if mode == "Plant" then
                    spClear()
                    local cfg = self.Config.Blossom or {}
                    sp.supp = os.clock() + (cfg.Windup or 0.8) + (cfg.Endlag or 0.5)
                elseif mode == "Golem" and S.On.AzureSpikes and mineActor(self) then
                    sp.supp = nil
                    local cfg = self.Config.GolemFissure
                    sp.mode = "Spikes"
                    sp.endT = os.clock() + (cfg.Windup or 0.8)
                    sp.track = self.Animations and self.Animations.GolemFissure
                    sp.target = nil
                    sp.refresh = 0.1
                end
            end
            return table.unpack(pack, 1, pack.n)
        end
        entry.Callback = wrapper
        sp.patch = { entry = entry, orig = orig, wrapper = wrapper }
    end
    local function spStep(dt)
        local now = os.clock()
        if now >= sp.scanAt then
            sp.scanAt = now + 0.2
            local a = findActor(function(x)
                return mineActor(x) and type(x.State) == "table" and type(x.Config) == "table"
                    and type(x.Config.Grab) == "table" and type(x.Config.GolemFissure) == "table"
            end)
            if a ~= sp.actor then spRestore() spClear() sp.actor = a end
            if a then spPatch(a) end
        end
        local a = sp.actor
        if not a or not mineActor(a) then spClear() return end
        if sp.supp and now < sp.supp then spClear() return end
        local rig = a.Rig
        local root = rig.PrimaryPart or rig:FindFirstChild("HumanoidRootPart")
        local c = camera()
        if not root or not alive(rig) or not c then spClear() return end
        if not (sp.mode == "Spikes" and now < sp.endT and (not sp.track or sp.track.IsPlaying)) then spClear() return end
        local cfg = a.Config.GolemFissure
        local range = cfg.Distance or 85
        sp.refresh = sp.refresh + dt
        if sp.refresh >= 0.1 then
            sp.refresh = 0
            sp.target = Combat.pick({ folder = "Survivors", part = "Root", origin = root.Position, maxDist = range, noUndetectable = true })
        end
        local tr = liveRoot(sp.target, "Survivors", root.Position, range, true)
        if not tr then sp.target = nil return end
        local v = velOf(tr)
        v = Vector3.new(v.X, 0, v.Z)
        local speed = (cfg.StudInterval or 5) / math.max(0.001, cfg.TimeInterval or 0.07)
        local lead = math.max(0, sp.endT - now) + 0.05
        local rel = tr.Position + v * lead - root.Position
        local t = interceptTime(rel, v, speed)
        local point = tr.Position + v * math.clamp(lead + t, 0, 1.25)
        Combat.aim("Both", point, alphaS(S.AzureStrength, dt), root)
    end
    F.AzureSpikes = {
        start = function()
            if not actorsTable() then
                -- o modulo pode demorar a carregar; tenta de novo no loop
                Combat.say("Azure: aguardando modulo Actors")
            end
            sp.scanAt = 0
            Combat.addJob("AzureSpikes", spStep)
            return true
        end,
        stop = function()
            Combat.removeJob("AzureSpikes")
            spRestore()
            spClear()
            sp.actor = nil
        end,
    }
end

-- Nosferatu: Dive Aimbot e Bloodhook Aim
do
    local nd = { target = nil }
    local function diveStep(dt)
        local root = myRoot()
        if not root then return end
        local bv = root:FindFirstChildWhichIsA("BodyVelocity")
        local active = bv and bv.MaxForce.X == 10000000 and bv.MaxForce.Y == 10000000
        if not active then nd.target = nil return end
        local tgt = nd.target
        local tr = tgt and rootOf(tgt)
        local sf = teamFolder("Survivors")
        if not (tr and alive(tgt) and sf and tgt.Parent == sf) then
            tgt = Combat.pick({ folder = "Survivors", part = "Root", screen = true, onScreen = true, origin = root.Position })
            nd.target = tgt
            tr = tgt and rootOf(tgt)
        end
        if not tr then return end
        local v = velOf(tr)
        if v.Magnitude > 100 then v = Vector3.zero end
        local aimP = tr.Position + v * 0.08
        local dir = aimP - root.Position
        if dir.Magnitude <= 0.05 then return end
        local a = 1 - math.exp(-18 * math.min(dt, 0.1))
        lookCamera(aimP, a)
        local cur = bv.Velocity
        local speed = math.max(cur.Magnitude, root.AssemblyLinearVelocity.Magnitude)
        if speed > 5 then bv.Velocity = cur:Lerp(dir.Unit * speed, a) end
    end
    F.NosDive = {
        start = function() Combat.addJob("NosDive", diveStep) end,
        stop = function() Combat.removeJob("NosDive") nd.target = nil end,
    }

    local bh = { actor = nil, scanAt = 0, target = nil, refresh = 0.1, hum = nil, auto = nil, anim = nil, last = nil, t0 = nil }
    local function bhRestore()
        if bh.hum and bh.hum.Parent then bh.hum.AutoRotate = bh.auto end
        bh.hum, bh.auto = nil, nil
    end
    local function bhClear()
        bhRestore()
        bh.anim, bh.last, bh.t0, bh.target = nil, nil, nil, nil
        bh.refresh = 0.1
    end
    local function bhStep(dt)
        local now = os.clock()
        if now >= bh.scanAt then
            bh.scanAt = now + 0.2
            local a = findActor(function(x)
                return mineActor(x) and x.ActorName == "Nosferatu" and type(x.Config) == "table" and type(x.Config.Uppercut) == "table"
            end)
            if a ~= bh.actor then bhClear() bh.actor = a end
        end
        local a = bh.actor
        if not a or not mineActor(a) then bhClear() return end
        local rig = a.Rig
        local root = rig.PrimaryPart or rig:FindFirstChild("HumanoidRootPart")
        local hum = rig:FindFirstChildOfClass("Humanoid")
        if not root or not hum or hum.Health <= 0 or root.Anchored then bhClear() return end
        local an = a.Animations or {}
        local up, loop, win = an.Uppercut, an.UppercutPullingLoop, an.UppercutWinner
        if not up or not up.IsPlaying or up.WeightTarget <= 0
            or (loop and loop.IsPlaying and loop.WeightTarget > 0)
            or (win and win.IsPlaying and win.WeightTarget > 0) then
            bhClear()
            return
        end
        local tp = up.TimePosition
        if up ~= bh.anim or (bh.last and tp < bh.last - 0.1) then
            bhClear()
            bh.anim = up
            local sp = math.abs(up.Speed)
            bh.t0 = now - tp / (sp > 0.001 and sp or 1)
        end
        bh.last = tp
        local cfg = a.Config.Uppercut
        local remain = (cfg.Windup or 0.8333) - (now - bh.t0)
        if remain <= 0 then bhRestore() bh.target = nil return end
        local pspeed = cfg.ProjectileSpeed or 330
        local life = cfg.ProjectileLifetime or 0.3333
        if pspeed <= 0 or life <= 0 then bhClear() return end
        local reach = pspeed * life
        bh.refresh = bh.refresh + dt
        if bh.refresh >= 0.1 then
            bh.refresh = 0
            bh.target = Combat.pick({
                folder = "Survivors", part = "Root", origin = root.Position, maxDist = reach,
                wall = S.BloodWall, wallOrigin = root.Position,
            })
        end
        local tr = liveRoot(bh.target, "Survivors", root.Position, reach, false)
        if not tr then bh.target = nil bhRestore() return end
        local v = velOf(tr)
        v = Vector3.new(v.X, 0, v.Z)
        local lead = remain + 0.03
        local rel = tr.Position + v * lead - root.Position
        local t = math.clamp(lead + interceptTime(rel, v, pspeed), 0, 1.25)
        local point = tr.Position + v * t
        if Vector3.new(point.X - root.Position.X, 0, point.Z - root.Position.Z).Magnitude < 0.001 then return end
        if bh.hum ~= hum then
            bhRestore()
            bh.hum, bh.auto = hum, hum.AutoRotate
            hum.AutoRotate = false
        end
        lookChar(root, point, alphaS(S.BloodStrength, dt))
    end
    F.Bloodhook = {
        start = function()
            bh.scanAt = 0
            Combat.addJob("Bloodhook", bhStep)
            return true
        end,
        stop = function()
            Combat.removeJob("Bloodhook")
            bhClear()
            bh.actor = nil
        end,
    }
end

----------------------------------------------------------------
-- Diagnostico (ajuda a descobrir o que falta no executor / jogo)
----------------------------------------------------------------
function Combat.diagnose()
    local L = {}
    local function add(k, v) L[#L + 1] = k .. ": " .. tostring(v) end
    local ex = "?"
    if identifyexecutor then
        local ok, n = pcall(identifyexecutor)
        if ok then ex = tostring(n) end
    end
    add("Executor", ex)
    add("hookfunction", type(hookfunction))
    add("newcclosure", type(newcclosure))
    add("Pasta Players", workspace:FindFirstChild("Players") and "ok" or "ausente")
    add("Equipe", myTeam() or "nenhuma")
    add("Personagem", charName() or "nenhum")
    add("Modulo do mouse", getMouseMod() and "ok" or "ausente")
    add("Hook do mouse", Combat.status.mouse or "nao instalado")
    add("Rede (Network)", netLib() and "ok" or "ausente")
    add("Actors", actorsTable() and "ok" or "ausente/nao carregado")
    local checks = {
        { "Jane Doe", { "Assets", "Survivors", "JaneDoe", "Behavior" } },
        { "Elliot", { "Assets", "Survivors", "Elliot", "Behavior" } },
        { "Shedletsky", { "Assets", "Survivors", "Shedletsky", "Behavior" } },
        { "Guest1337", { "Assets", "Survivors", "Guest1337", "Behavior" } },
        { "1x1x1x1", { "Assets", "Killers", "1x1x1x1", "Behavior" } },
        { "JohnDoe", { "Assets", "Killers", "JohnDoe", "Behavior" } },
        { "Sixer", { "Assets", "Killers", "Sixer", "Behavior" } },
    }
    for i = 1, #checks do
        add("Modulo " .. checks[i][1], pathGet(RS, checks[i][2]) and "ok" or "ausente")
    end
    local on = {}
    for k, v in pairs(S.On) do if v then on[#on + 1] = k end end
    add("Ligados", #on > 0 and table.concat(on, ", ") or "nenhum")
    add("Ultima mensagem", Combat.lastMsg or "-")
    return table.concat(L, "\n")
end

----------------------------------------------------------------
-- Salvar / carregar configuracoes
----------------------------------------------------------------
local FILE = "VisionX_Combat.json"
local saveQueued = false
function Combat.save()
    if saveQueued or type(writefile) ~= "function" then return end
    saveQueued = true
    task.delay(1, function()
        saveQueued = false
        local data = {}
        for k, v in pairs(S) do
            if k ~= "On" then data[k] = v end
        end
        local ok, json = pcall(function() return HttpService2:JSONEncode(data) end)
        if ok then pcall(writefile, FILE, json) end
    end)
end
function Combat.load()
    if type(readfile) ~= "function" or type(isfile) ~= "function" then return end
    local okf, exists = pcall(isfile, FILE)
    if not okf or not exists then return end
    local ok, data = pcall(function() return HttpService2:JSONDecode(readfile(FILE)) end)
    if not ok or type(data) ~= "table" then return end
    for k, v in pairs(data) do
        if k ~= "On" and S[k] ~= nil and type(S[k]) == type(v) then
            if type(v) == "table" then
                for kk, vv in pairs(v) do
                    if type(S[k][kk]) == type(vv) then S[k][kk] = vv end
                end
            else
                S[k] = v
            end
        end
    end
end

initEvents()
Combat.load()
end
Combat.__build()

----------------------------------------------------------------
-- ABA COMBAT (interface)
----------------------------------------------------------------
Combat.__buildUI = function()
local S = Combat.S
local page = newPage("Combat", true)

local ROW_BG = Color3.fromRGB(21, 10, 43)
local LINE = Color3.fromRGB(58, 31, 107)
local OFF_TRACK = Color3.fromRGB(58, 31, 107)
local RED = Color3.fromRGB(220, 70, 110)

local mk = VXMk

local orderCounter = 0
local function nextOrder()
    orderCounter = orderCounter + 1
    return orderCounter
end

local holder = mk("Frame", {
    Name = "CombatHolder",
    Size = UDim2.new(1, -14, 0, 0),
    Position = UDim2.fromOffset(4, 4),
    AutomaticSize = Enum.AutomaticSize.Y,
    BackgroundTransparency = 1,
    ZIndex = 44,
}, page)
mk("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 8) }, holder)

----------------------------------------------------------------
-- Barra superior: mensagem + diagnostico + desligar tudo
----------------------------------------------------------------
local strip = mk("Frame", {
    Size = UDim2.new(1, 0, 0, 34), BackgroundColor3 = CARD_BG,
    LayoutOrder = nextOrder(), ZIndex = 44,
}, holder)
homeCorner(strip, 12)
homeStroke(strip, HOME_COLORS.Purple, 1.1, 0.45)

local msgLabel = mk("TextLabel", {
    Size = UDim2.new(1, -196, 1, 0), Position = UDim2.fromOffset(12, 0),
    FontFace = VXFont.Medium, TextSize = 11, TextColor3 = HOME_MUTED,
    TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
    Text = "Combat pronto. Ative um recurso abaixo.", ZIndex = 46,
}, strip)

local diagBtn = mk("TextButton", {
    Size = UDim2.fromOffset(84, 22), Position = UDim2.new(1, -184, 0.5, -11),
    BackgroundColor3 = HOME_COLORS.PanelSoft, FontFace = VXFont.Bold,
    Text = "Diagnostico", TextSize = 10, TextColor3 = HOME_COLORS.White, ZIndex = 46,
}, strip)
homeCorner(diagBtn, 11)

local offBtn = mk("TextButton", {
    Size = UDim2.fromOffset(90, 22), Position = UDim2.new(1, -96, 0.5, -11),
    BackgroundColor3 = RED, FontFace = VXFont.Bold,
    Text = "Desligar tudo", TextSize = 10, TextColor3 = HOME_COLORS.White, ZIndex = 46,
}, strip)
homeCorner(offBtn, 11)
VXStrip(strip, msgLabel, diagBtn, offBtn, { muted = HOME_MUTED, bright = HOME_COLORS.PurpleBright, red = RED })

local diagBox = mk("TextLabel", {
    Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
    BackgroundColor3 = ROW_BG, BackgroundTransparency = 0, Font = Enum.Font.Code,
    TextSize = 10, TextColor3 = HOME_COLORS.White, TextWrapped = true,
    TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top,
    Visible = false, LayoutOrder = nextOrder(), ZIndex = 45, Text = "",
}, holder)
homeCorner(diagBox, 10)
mk("UIPadding", {
    PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10),
    PaddingTop = UDim.new(0, 8), PaddingBottom = UDim.new(0, 8),
}, diagBox)

local cols = mk("Frame", {
    Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
    BackgroundTransparency = 1, LayoutOrder = nextOrder(), ZIndex = 44,
}, holder)
mk("UIListLayout", {
    FillDirection = Enum.FillDirection.Horizontal, SortOrder = Enum.SortOrder.LayoutOrder,
    Padding = UDim.new(0, 8), VerticalAlignment = Enum.VerticalAlignment.Top,
}, cols)

local function newColumn(order)
    local col = mk("Frame", {
        Size = UDim2.new(0.5, -4, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1, LayoutOrder = order, ZIndex = 44,
    }, cols)
    mk("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 8) }, col)
    return col
end
local colL = newColumn(1)
local colR = newColumn(2)

local function groupLabel(col, text)
    mk("TextLabel", {
        Size = UDim2.new(1, 0, 0, 16), FontFace = VXFont.Bold, Text = text, TextSize = 10,
        TextColor3 = HOME_COLORS.PurpleBright, TextXAlignment = Enum.TextXAlignment.Left,
        LayoutOrder = nextOrder(), ZIndex = 45,
    }, col)
end

----------------------------------------------------------------
-- Componentes
----------------------------------------------------------------
local uiSet = {}        -- nome do recurso -> funcao que atualiza o interruptor
local cardList = {}     -- para atualizar os selos ON/OFF

local kit = VXKit({
    S = S, uiSet = uiSet, multi = false, renderers = nil,
    nextOrder = nextOrder, cardList = cardList, page = page, msgLabel = msgLabel,
    input = UserInputService, corner = homeCorner, stroke = homeStroke, tween = homeTween,
    colors = HOME_COLORS, muted = HOME_MUTED, card = CARD_BG, row = ROW_BG, line = LINE, track = OFF_TRACK,
    save = function() Combat.save() end,
    toggle = function(name, on) Combat.toggle(name, on) end,
})
local newCard, refreshBadges = kit.newCard, kit.refreshBadges
local newRow, rowLabel, makeSwitch, rowButton = kit.newRow, kit.rowLabel, kit.makeSwitch, kit.rowButton
local addFeature, addSetting, addCycle = kit.addFeature, kit.addSetting, kit.addCycle
local addSlider, addChips = kit.addSlider, kit.addChips






-- interruptor de um recurso do motor

-- interruptor de uma opcao booleana

-- troca de valor tocando (cicla pelas opcoes)


-- varias opcoes marcaveis (Silent Aim)

----------------------------------------------------------------
-- Botao AIM flutuante (celular)
----------------------------------------------------------------
local aimBtn
local function updateAimButton()
    local want = S.ManualButton == true
    if want and not aimBtn then
        aimBtn = mk("TextButton", {
            Name = "VisionXAimButton", Size = UDim2.fromOffset(92, 38),
            Position = UDim2.new(0.8, 0, 0.62, 0), BackgroundColor3 = Color3.fromRGB(30, 12, 58),
            FontFace = VXFont.Bold, TextSize = 14, TextColor3 = HOME_COLORS.White,
            Active = true, ZIndex = 80,
        }, screenGui)
        pcall(function() aimBtn.Draggable = true end)
        homeCorner(aimBtn, 19)
        homeStroke(aimBtn, HOME_COLORS.Purple, 1.5, 0)
        aimBtn.MouseButton1Click:Connect(function()
            Combat.toggle("Manual", not (S.On.Manual or false))
        end)
    elseif not want and aimBtn then
        aimBtn:Destroy()
        aimBtn = nil
    end
    if aimBtn then
        local on = S.On.Manual == true
        aimBtn.Text = on and "AIM ON" or "AIM OFF"
        aimBtn.BackgroundColor3 = on and HOME_COLORS.Purple or Color3.fromRGB(30, 12, 58)
    end
end

----------------------------------------------------------------
-- Cartoes
----------------------------------------------------------------
local PART_OPTS = { "Head", "Torso", "Root" }
local MODE_OPTS = { "Camera", "Character", "Both" }

-- Silent Aim
do
    local b = newCard(colL, "Silent Aim", { "Silent" }, true)
    addFeature(b, "Silent Aim", "Silent", "Mira invisivel, a camera nao mexe")
    addChips(b, { "Void Star", "Corrupt Nature", "Infernal Cry", "Hunter's Feast", "Crystal Pitch", "Plasma Beam", "Azure Tentacles", "Wall Grab", "Telekinesis" }, S.SilentSel)
    addSlider(b, "Lead time", "SilentLead", 0, 0.5, 0.01, " s")
    addSetting(b, "Ping compensation", "SilentPing")
end

-- Aim Assist
do
    local b = newCard(colR, "Aim Assist", { "Manual" }, true)
    addFeature(b, "Aim Assist", "Manual", "Trava a mira no inimigo mais perto")
    addCycle(b, "Target", "ManualTarget", { "Auto", "Killers", "Survivors" })
    addCycle(b, "Aim part", "ManualPart", PART_OPTS)
    addCycle(b, "Lock mode", "ManualMode", MODE_OPTS)
    addSlider(b, "Strength", "ManualStrength", 5, 100, 1, "%")
    addSlider(b, "Lead time", "ManualLead", 0, 1, 0.01, " s")
    addSetting(b, "Ping compensation", "ManualPing")
    addSlider(b, "Max distance", "ManualDist", 20, 500, 5, "")
    addSlider(b, "FOV (0 = off)", "ManualFov", 0, 600, 10, "")
    addSetting(b, "Wall check", "ManualWall")
    addSetting(b, "Sticky target", "ManualSticky", "Nao troca de alvo")
    addSetting(b, "Floating AIM button", "ManualButton", nil, updateAimButton)
end

groupLabel(colL, "SURVIVORS")
groupLabel(colR, "KILLERS")
-- Chance
do
    local b = newCard(colL, "Chance", { "Chance" }, false)
    addFeature(b, "Shoot Aim", "Chance", "Mira ao apontar a arma")
    addCycle(b, "Lock mode", "ChanceMode", { "Character", "Both" })
    addSlider(b, "Strength", "ChanceStrength", 5, 100, 1, "%")
    addSlider(b, "Lock duration", "ChanceTime", 0.2, 2, 0.05, " s")
    addSlider(b, "Previsao", "ChanceLead", 0, 150, 5, "%")
end

-- Dusekkar
do
    local b = newCard(colL, "Dusekkar", { "Plasma", "PlasmaWall" }, false)
    addFeature(b, "Plasma Beam Aim", "Plasma", "Trava a camera durante o raio")
    addFeature(b, "Protection Wallbang (rage)", "PlasmaWall", "Raio atravessa paredes")
    addCycle(b, "Target", "PlasmaTarget", { "Killer", "Survivor", "Nearest" })
    addSlider(b, "Lead time", "PlasmaLead", 0, 1, 0.05, " s")
end

-- Elliot
do
    local b = newCard(colL, "Elliot", { "Pizza" }, false)
    addFeature(b, "Pizza Aimbot", "Pizza")
    addSetting(b, "Target lowest HP", "PizzaLowHP")
    addCycle(b, "Lock mode", "PizzaMode", MODE_OPTS)
    addSlider(b, "Strength", "PizzaStrength", 5, 100, 1, "%")
    addSlider(b, "Extra lead (ping)", "PizzaLead", 0, 2, 0.05, " s")
    addSlider(b, "Pizza speed", "PizzaSpeed", 40, 150, 1, "")
end

-- Guest 1337
do
    local b = newCard(colL, "Guest 1337", { "GuestPunch", "GuestCharge" }, false)
    addFeature(b, "Punch Aim", "GuestPunch")
    addFeature(b, "Charge Aim", "GuestCharge")
    addCycle(b, "Lock mode", "GuestMode", MODE_OPTS)
    addSlider(b, "Strength", "GuestStrength", 5, 100, 1, "%")
    addSlider(b, "Range", "GuestRange", 5, 60, 1, "")
end

-- Jane Doe
do
    local b = newCard(colL, "Jane Doe", { "JaneCrystal", "JaneAxe" }, false)
    addFeature(b, "Crystal Aim", "JaneCrystal", "Mira enquanto segura o cristal")
    addFeature(b, "Hatchet Aim", "JaneAxe")
    addCycle(b, "Lock mode", "JaneMode", MODE_OPTS)
    addSlider(b, "Strength", "JaneStrength", 5, 100, 1, "%")
    addSlider(b, "Lead time", "JaneLead", 0, 0.5, 0.01, " s")
end

-- Shedletsky
do
    local b = newCard(colL, "Shedletsky", { "Slash" }, false)
    addFeature(b, "Slash Aimbot", "Slash")
    addCycle(b, "Lock mode", "SlashMode", MODE_OPTS)
    addSlider(b, "Strength", "SlashStrength", 5, 100, 1, "%")
    addSlider(b, "Lead time", "SlashLead", 0, 0.6, 0.01, " s")
    addSlider(b, "Range", "SlashRange", 5, 50, 1, "")
end

-- 1x1x1x1
do
    local b = newCard(colR, "1x1x1x1", { "OneX" }, false)
    addFeature(b, "1x4 Aimbot", "OneX", "Mass Infection e Entanglement")
    addSlider(b, "FOV radius", "OneFov", 50, 800, 10, "")
    addSetting(b, "Wall check", "OneWall")
    addSlider(b, "Mass lead", "OneMassLead", 0, 2.5, 0.05, " s")
    addSlider(b, "Entangle lead", "OneEntLead", 0, 2.5, 0.05, " s")
    addSlider(b, "Strength", "OneStrength", 5, 100, 1, "%")
end

-- Azure
do
    local b = newCard(colR, "Azure", { "AzureGrab", "AzureSpikes" }, false)
    addFeature(b, "Tentacles (Grab)", "AzureGrab", "Aimbot da camera")
    addFeature(b, "Unearthing (Golem)", "AzureSpikes")
    addSlider(b, "Strength", "AzureStrength", 5, 100, 1, "%")
end

-- John Doe
do
    local b = newCard(colR, "John Doe", { "JohnDoe" }, false)
    addFeature(b, "John Doe Aimbot", "JohnDoe", "Corrupt Energy")
    addSetting(b, "Spin aim mode", "JohnSpin")
    addSetting(b, "Double strike mode", "JohnDouble")
    addSlider(b, "Spin speed", "JohnSpinSpeed", 10, 100, 1, "")
    addSlider(b, "Lead time", "JohnLead", 0, 2, 0.05, " s")
    addSlider(b, "Strength", "JohnStrength", 5, 100, 1, "%")
end

-- Nosferatu
do
    local b = newCard(colR, "Nosferatu", { "NosDive", "Bloodhook" }, false)
    addFeature(b, "Dive Aimbot", "NosDive")
    addFeature(b, "Bloodhook Aim", "Bloodhook")
    addSetting(b, "Bloodhook wall check", "BloodWall")
    addSlider(b, "Bloodhook strength", "BloodStrength", 5, 100, 1, "%")
end

-- Sixer
do
    local b = newCard(colR, "Sixer", { "Sixer" }, false)
    addFeature(b, "Demonic Pursuit Aim", "Sixer")
    addSlider(b, "Lead time", "SixerLead", 0, 1, 0.01, " s")
    addSlider(b, "Strength", "SixerStrength", 5, 100, 1, "%")
end

----------------------------------------------------------------
-- Ligacoes com o motor
----------------------------------------------------------------
Combat.onToggle = function(name, on)
    local setVisual = uiSet[name]
    if setVisual then setVisual(on) end
    refreshBadges()
    if name == "Manual" then updateAimButton() end
end

Combat.onMsg = function(msg)
    msgLabel.Text = tostring(msg)
    msgLabel.TextColor3 = HOME_COLORS.PurpleBright
end

offBtn.MouseButton1Click:Connect(function()
    Combat.disableAll()
    msgLabel.Text = "Tudo desligado."
    msgLabel.TextColor3 = HOME_MUTED
end)

diagBtn.MouseButton1Click:Connect(function()
    diagBox.Visible = not diagBox.Visible
    if diagBox.Visible then
        local ok, text = pcall(Combat.diagnose)
        text = ok and text or ("erro no diagnostico: " .. tostring(text))
        diagBox.Text = text
        if type(setclipboard) == "function" then
            pcall(setclipboard, text)
            msgLabel.Text = "Diagnostico copiado para a area de transferencia."
        end
    end
end)

refreshBadges()
updateAimButton()
end
Combat.__buildUI()

----------------------------------------------------------------
-- VISIONX VISUALS ENGINE
-- ESP (Survivors, Killer, Geradores, Itens), Tracers, Mundo (Fullbright,
-- No Fog, Sem sombras) e Camera (FOV, Zoom). Cada recurso e isolado com pcall.
----------------------------------------------------------------
Visuals = {}
Visuals.__build = function()
local Lighting = game:GetService("Lighting")
local HttpService2 = game:GetService("HttpService")
local lp = Players.LocalPlayer

----------------------------------------------------------------
-- Configuracoes
----------------------------------------------------------------
local function palColor(c)
    c = type(c) == "table" and c or { 255, 255, 255 }
    return Color3.fromRGB(c[1] or 255, c[2] or 255, c[3] or 255)
end

local S = {
    On = {},
    ColSurv = { 255, 255, 255 }, ColKill = { 255, 77, 109 }, ColGen = { 255, 255, 0 }, ColGenDone = { 0, 255, 0 }, ColGenFake = { 255, 165, 0 }, ColFakeNoli = { 190, 80, 255 }, ColItem = { 77, 200, 255 },
    ColGift = { 120, 205, 255 },     -- cor padrao dos gifts (a mesma do script original)
    ColMinion = { 255, 150, 40 }, ColObj = { 190, 120, 255 },
    Mode = "Outline",            -- Outline | Chams | Box | Cantos
    -- tudo comeca desligado: ao ligar um ESP aparece so o contorno
    SurvInfo = { Name = false, Char = false, Health = false, Stamina = false, Dist = false },
    KillInfo = { Name = false, Char = false, Health = false, Stamina = false, Dist = false },
    GenInfo = { Progress = false, Puzzle = false, Status = false, Dist = false },
    ItemInfo = { Name = false, Dist = false },
    GiftInfo = { Name = false, Dist = false },
    ItemShow = { Medkit = false, BloxyCola = false, SlateskinPotion = false, Ghostburger = false, Gear = false, Fruit = false },
    MinionInfo = { Name = false, Health = false, Dist = false },
    ObjInfo = { Name = false, Dist = false },
    ObjShow = { Sentry = false, Taph = false, Azure = false, Ritual = false, Graffiti = false, Shadow = false, Trail = false },
    MaxDist = 300, FillTrans = 0.55, Thick = 1.5,
    Fov = 90, Zoom = 400,
    ProjCol = { 255, 0, 0 }, ProjLife = 3,
    Fps = FpsBoost.cfg,
}
Visuals.S = S

local MODES = { Outline = true, Chams = true, Box = true, Cantos = true }

----------------------------------------------------------------
-- Utilidades
----------------------------------------------------------------
local lastMsg = {}
function Visuals.say(msg)
    if Visuals.onMsg then pcall(Visuals.onMsg, msg) end
end
function Visuals.err(name, e)
    local now = os.clock()
    if (lastMsg[name] or 0) + 5 < now then
        lastMsg[name] = now
        warn("[VisionX Visuals] " .. tostring(name) .. ": " .. tostring(e))
    end
end

local function guiParent()
    local ok, h = pcall(function() return type(gethui) == "function" and gethui() or nil end)
    if ok and h then return h end
    local ok2, cg = pcall(function() return game:GetService("CoreGui") end)
    if ok2 and cg then
        local t = pcall(function() return cg.Name end)
        if t then return cg end
    end
    return lp:FindFirstChildOfClass("PlayerGui")
end

local container
local function getContainer()
    if container and container.Parent then return container end
    local parent = guiParent()
    if not parent then return nil end
    container = VXI("Folder")
    container.Name = "VisionXVisuals"
    local ok = pcall(function() container.Parent = parent end)
    if not ok then
        container = nil
        return nil
    end
    return container
end

local function currentCamera() return workspace.CurrentCamera end

local function playersFolder() return workspace:FindFirstChild("Players") end
local function ingameMap()
    local m = workspace:FindFirstChild("Map")
    local ing = m and m:FindFirstChild("Ingame")
    return ing and (ing:FindFirstChild("Map") or ing), ing
end

local function rootOf(inst)
    if inst:IsA("BasePart") then return inst end
    if inst:IsA("Model") then
        return inst:FindFirstChild("HumanoidRootPart") or inst.PrimaryPart or inst:FindFirstChildWhichIsA("BasePart", true)
    end
    if inst:IsA("Tool") then return inst:FindFirstChild("Handle") or inst:FindFirstChildWhichIsA("BasePart", true) end
    return nil
end

local function myPos()
    local c = lp.Character
    local r = c and c:FindFirstChild("HumanoidRootPart")
    if r then return r.Position end
    local cam = currentCamera()
    return cam and cam.CFrame.Position or nil
end

-- O jogo guarda o progresso do gerador no GeneratorClientBinder (rede do cliente),
-- nao num valor no proprio gerador. Logica igual a do script novo.
local genNet = setmetatable({}, { __mode = "k" })   -- gerador -> propriedades de rede
local genBinder, genTries, genNetAt = nil, 0, 0
local GEN_PUZZLES = {
    GearServerMinigame = "Engrenagens", ConnectServerMinigame = "Conectar Fios",
    FlowServerMinigame = "Tracar Rota", LockServerMinigame = "Cadeado",
}

local function refreshGenNet(force)
    local now = os.clock()
    if not force and now - genNetAt < 0.5 then return end
    genNetAt = now
    if type(genBinder) ~= "table" and genTries < 20 then
        genTries = genTries + 1
        pcall(function()
            local node = game:GetService("ReplicatedStorage")
            for _, n in ipairs({ "Systems", "Player", "Game", "Generators", "GeneratorClientBinder" }) do
                node = node:FindFirstChild(n)
                if not node then return end
            end
            local m = require(node)
            if type(m) == "table" then genBinder = m end
        end)
    end
    if type(genBinder) ~= "table" then return end
    local running
    for k, v in pairs(genBinder) do
        if tostring(k) == "BinderKey(Running)" and type(v) == "table" then running = v break end
    end
    if not running then return end
    for inst, data in pairs(running) do
        if typeof(inst) == "Instance" and type(data) == "table" then
            local props = data.Network and data.Network.Properties
            if props then genNet[inst] = props end
        end
    end
end

local function generatorProgress(g)
    local p = g:FindFirstChild("Progress")
    if p and p:IsA("ValueBase") then return math.clamp(tonumber(p.Value) or 0, 0, 100) end

    local props = genNet[g]
    if props and type(props.Get) == "function" then
        local ok, counter, maxc, done = pcall(function()
            return props:Get("Counter"), props:Get("MaxCounter"), props:Get("Completed")
        end)
        if ok then
            if done then return 100 end
            counter, maxc = tonumber(counter) or 0, tonumber(maxc) or 0
            if maxc > 0 then return math.clamp(math.round(counter / maxc * 100), 0, 100) end
        end
    end

    if g:GetAttribute("Completed") == true then return 100 end
    local c, m = tonumber(g:GetAttribute("Counter")) or 0, tonumber(g:GetAttribute("MaxCounter")) or 0
    if m > 0 then return math.clamp(math.round(c / m * 100), 0, 100) end
    return 0
end

-- Concluido / Livre (prompt ligado) / Ocupado
local function generatorStatus(g)
    if generatorProgress(g) >= 100 then return "Concluido" end
    local part = g:FindFirstChildOfClass("Part")
    local pr = (part and part:FindFirstChildOfClass("ProximityPrompt")) or g:FindFirstChildWhichIsA("ProximityPrompt", true)
    return (pr and pr.Enabled) and "Livre" or "Ocupado"
end

----------------------------------------------------------------
-- ESP: entradas (uma por alvo)
----------------------------------------------------------------
local KIND = {
    Survivor = { colorKey = "ColSurv", feature = "SurvESP", size = { 4, 6 }, offset = 3.6 },
    Killer = { colorKey = "ColKill", feature = "KillESP", size = { 4, 6 }, offset = 3.6 },
    Generator = { colorKey = "ColGen", feature = "GenESP", size = { 6, 4 }, offset = 3.2 },
    Item = { colorKey = "ColItem", feature = "ItemESP", size = { 2, 2 }, offset = 1.6 },
    Gift = { colorKey = "ColGift", feature = "GiftESP", size = { 2, 2 }, offset = 1.8 },
    Minion = { colorKey = "ColMinion", feature = "MinionESP", size = { 4, 6 }, offset = 3.6 },
    Object = { colorKey = "ColObj", feature = "ObjectESP", size = { 3, 3 }, offset = 1.8 },
}
local ITEM_NAMES = {
    Medkit = "Medkit", BloxyCola = "Cola", SlateskinPotion = "Slateskin", Ghostburger = "Ghostburger",
    Gear = "Gear", Fruit = "Fruit",
}

local entries = {}          -- inst -> entry
local entryCount = 0
local espConn, tracerName = nil, "VisionXTracers"
local tracerBound = false

local function newFrame(parent, props)
    local f = Instance.new("Frame")
    f.BorderSizePixel = 0
    f.BackgroundTransparency = 1
    for k, v in pairs(props) do f[k] = v end
    f.Parent = parent
    return f
end

-- objetos de vida curta saem das listas de limpeza do menu (senao ficam presos na memoria)
local function untrack(list, obj)
    if not list then return end
    for i = #list, 1, -1 do
        if list[i] == obj then table.remove(list, i) break end
    end
end
local function removeLine(e)
    local line = e.line
    if not line then return end
    e.line = nil
    pcall(function() line:Remove() end)
    untrack(VXSession and VXSession.drawings, line)
end

local function destroyEntry(inst)
    local e = entries[inst]
    if not e then return end
    entries[inst] = nil
    entryCount = entryCount - 1
    if e.hl then pcall(function() e.hl:Destroy() end) end
    if e.box then pcall(function() e.box:Destroy() end) end
    if e.label then pcall(function() e.label:Destroy() end) end
    removeLine(e)
end

local function buildEntry(inst, kind, root)
    local cont = getContainer()
    if not cont then return nil end
    local def = KIND[kind]
    local e = { kind = kind, root = root }

    -- o Highlight so e criado (em applyEntry) quando vai aparecer: desligado tambem ocupa vaga no Roblox
    local box = Instance.new("BillboardGui")
    box.Name = "B"
    box.AlwaysOnTop = true
    box.LightInfluence = 0
    box.Size = UDim2.new(def.size[1], 0, def.size[2], 0)
    box.Adornee = root
    box.ResetOnSpawn = false
    box.Enabled = false
    box.Parent = cont
    e.box = box
    e.frame = newFrame(box, { Size = UDim2.fromScale(1, 1), Name = "Full" })
    e.stroke = Instance.new("UIStroke")
    e.stroke.Thickness = S.Thick
    e.stroke.Parent = e.frame
    e.corners = newFrame(box, { Size = UDim2.fromScale(1, 1), Name = "Corners" })
    e.cornerParts = {}
    local L, T = 0.28, 0.18   -- comprimento relativo dos cantos
    local function corner(ax, ay, sx, sy)
        local f = newFrame(e.corners, {
            AnchorPoint = Vector2.new(ax, ay), Position = UDim2.fromScale(ax, ay),
            Size = UDim2.new(sx, 0, sy, 0), BackgroundTransparency = 0,
        })
        e.cornerParts[#e.cornerParts + 1] = f
    end
    for _, ax in ipairs({ 0, 1 }) do
        for _, ay in ipairs({ 0, 1 }) do
            corner(ax, ay, L, 0)       -- horizontal (altura ajustada em pixels abaixo)
            corner(ax, ay, 0, T)       -- vertical
        end
    end
    for i, f in ipairs(e.cornerParts) do
        if i % 2 == 1 then f.Size = UDim2.new(L, 0, 0, 2) else f.Size = UDim2.new(0, 2, T, 0) end
    end

    local label = Instance.new("BillboardGui")
    label.Name = "L"
    label.AlwaysOnTop = true
    label.LightInfluence = 0
    label.Size = UDim2.fromOffset(170, 34)
    label.StudsOffset = Vector3.new(0, def.offset, 0)
    label.Adornee = root
    label.ResetOnSpawn = false
    label.Enabled = false
    label.Parent = cont
    local tl = Instance.new("TextLabel")
    tl.BackgroundTransparency = 1
    tl.Size = UDim2.fromScale(1, 1)
    tl.FontFace = VXFont.Bold
    tl.TextSize = 12
    tl.TextStrokeTransparency = 0.45
    tl.TextWrapped = true
    tl.Text = ""
    tl.Parent = label
    e.label, e.text = label, tl
    return e
end

----------------------------------------------------------------
-- Stamina dos outros jogadores (simulada, como no script novo): o jogo nao
-- replica a stamina dos outros, entao ela e calculada pela velocidade + animacao
-- de corrida, usando os stats de cada personagem (ReplicatedStorage.Assets)
----------------------------------------------------------------
local SSim = { states = setmetatable({}, { __mode = "k" }), acc = 0, conn = nil, cfg = {} }
local SS_DEF = { Max = 100, Min = 0, Gain = 20, Loss = 10, Pen = 2.0 }
local SS_GOLEM = { Max = 50, Min = 0, Gain = 20, Loss = 10, Pen = 2.0 }
local SS_RUN = { "136252471123500", "115946474977409", "130480436367274" }   -- Run, InjuredRun, GolemRun padrao
local SS_ENRAGE = { "EnragedStart", "EnragedIdle", "EnragedWalk", "EnragedRun", "EnragedSlash", "EnragedBehead" }

local function ssConfig(path)
    local key = table.concat(path, "/")
    local c = SSim.cfg[key]
    if c ~= nil then return c or nil end
    local node = game:GetService("ReplicatedStorage"):FindFirstChild("Assets")
    for _, n in ipairs(path) do node = node and node:FindFirstChild(n) end
    if not node then return nil end          -- ainda nao existe: tenta de novo depois, sem guardar
    local res = false
    if node:IsA("ModuleScript") then
        local ok, t = pcall(require, node)
        if ok and type(t) == "table" then res = t end
    end
    SSim.cfg[key] = res
    return res or nil
end

local function ssId(v)
    return v ~= nil and string.match(tostring(v), "%d+") or nil
end

-- stats + animacoes do personagem (refeito quando a skin muda)
function SSim.prepare(ch, s)
    local role = s.role == "Survivors" and "Survivors" or "Killers"
    local cfg = ssConfig({ role, ch.Name, "Config" })
    s.skin = ch:GetAttribute("SkinName") or ""
    s.base = cfg and {
        Max = tonumber(cfg.MaxStamina) or 100, Min = 0, Gain = tonumber(cfg.StaminaGain) or 20,
        Loss = tonumber(cfg.StaminaLoss) or 10, Pen = tonumber(cfg.PenaltyTime) or 2.0,
    } or SS_DEF
    s.stats = s.golem and SS_GOLEM or s.base
    local runs = {}
    for _, id in ipairs(SS_RUN) do runs[id] = true end
    local function addAnims(c)
        local an = c and c.Animations
        if type(an) == "table" then
            for _, k in ipairs({ "Run", "InjuredRun", "GolemRun" }) do
                local id = ssId(an[k])
                if id then runs[id] = true end
            end
        end
    end
    addAnims(cfg)
    if s.skin ~= "" then addAnims(ssConfig({ "Skins", role, ch.Name, s.skin, "Config" })) end
    s.runIds = runs   -- aceita qualquer corrida (normal/machucado/golem): nao depende da vida
    s.sk8Id, s.enrIds, s.enrStart = nil, nil, nil
    if ch.Name == "Veeronica" and cfg and type(cfg.Animations) == "table" then
        s.sk8Id = ssId(cfg.Animations.Sk8Skating)
    end
    if ch.Name == "Slasher" and cfg and type(cfg.Animations) == "table" then
        s.enrIds = {}
        for _, k in ipairs(SS_ENRAGE) do
            local id = ssId(cfg.Animations[k])
            if id then s.enrIds[id] = true end
        end
        s.enrStart = ssId(cfg.Animations.EnragedStart)
    end
end

function SSim.new(ch, role)
    local hum = ch:FindFirstChildOfClass("Humanoid")
    local root = ch:FindFirstChild("HumanoidRootPart")
    if not hum or not root then return nil end
    local s = {
        role = role, hum = hum, last = root.Position, speed = 0, t = os.clock(),
        cur = 100, maxNow = 100, tur = 0, penalty = false, sprinting = false, frozen = false,
        golem = false, golemUntil = 0, enraged = false, enrageAt = 0,
    }
    SSim.prepare(ch, s)
    s.cur, s.maxNow = s.stats.Max, s.stats.Max
    SSim.states[ch] = s
    return s
end

function SSim.step(ch, s, now, spos)
    local root = ch:FindFirstChild("HumanoidRootPart")
    if not root then return end
    local d = now - s.t
    if d <= 0 then return end
    s.t = now
    d = math.min(d, 0.5)
    local hum = s.hum
    if not hum or not hum.Parent then
        hum = ch:FindFirstChildOfClass("Humanoid")
        s.hum = hum
        if not hum then return end
    end
    if (ch:GetAttribute("SkinName") or "") ~= s.skin then SSim.prepare(ch, s) end

    local an = s.animator
    if not an or not an.Parent then
        an = hum:FindFirstChildOfClass("Animator")
        s.animator = an
    end
    local tracks = an and an:GetPlayingAnimationTracks() or nil

    -- uma passada pelas animacoes tocando
    local animRun, skating, golemTrack, frozenTrack, enrAny, enrStart = false, false, false, false, false, false
    if tracks then
        for _, tr in ipairs(tracks) do
            local a = tr.Animation
            if a then
                local nm = a.Name or ""
                if nm:find("GolemShockwave", 1, true) or nm:find("Blooming", 1, true) then frozenTrack = true end
                if tr.WeightCurrent > 0.45 then
                    if nm:lower():find("golem", 1, true) then golemTrack = true end
                    local id = VXAnimNum(a.AnimationId)
                    if id then
                        if s.runIds[id] then animRun = true end
                        if s.sk8Id and id == s.sk8Id then skating = true end
                        if s.enrIds and s.enrIds[id] then
                            enrAny = true
                            if id == s.enrStart then enrStart = true end
                        end
                    end
                end
            end
        end
    end

    -- forma golem (Azure): stats proprios; sai 3s depois do ultimo sinal
    local fo = ch:GetAttribute("FootstepOverride")
    local golemNow = fo == "GolemFootsteps" or golemTrack
    if golemNow then s.golemUntil = now + 3 end
    if not s.golem then
        if golemNow then
            s.golem, s.stats, s.cur, s.tur = true, SS_GOLEM, SS_GOLEM.Max, 0
        end
    elseif not golemNow and ((fo ~= nil and fo ~= "GolemFootsteps") or now >= s.golemUntil) then
        s.golem, s.stats, s.cur, s.tur = false, s.base, s.base.Max, 0
    end
    s.frozen = s.golem and frozenTrack

    -- velocidade horizontal (ignora teleporte/respawn)
    local pos = root.Position
    local dx, dz = pos.X - s.last.X, pos.Z - s.last.Z
    local inst = math.sqrt(dx * dx + dz * dz) / d
    if inst > 100 then inst = s.speed end
    s.speed = s.speed * 0.5 + inst * 0.5
    s.last = pos

    -- esta correndo?
    local running
    if tracks and #tracks > 0 then
        running = skating or (animRun and s.speed > 0.4)
    else
        running = s.speed > 16        -- sem dados de animacao: cai para a velocidade
    end
    if running and s.role ~= "Survivors" then
        -- killer: a animacao de corrida sozinha nao basta, ele precisa estar rapido de verdade
        if not skating and s.speed < 14 then running = false end
    end
    -- killer "zerado" na conta mas ainda correndo: a estimativa errou, nao mostrar 0
    if s.role ~= "Survivors" then
        if s.cur <= s.stats.Min and animRun and s.speed > 18 then
            s.overrun = (s.overrun or 0) + d
            if s.overrun > 0.7 then s.unsure = true end
        else
            s.overrun = 0
        end
    end
    if running and s.role ~= "Survivors" then
        -- killer so gasta stamina correndo com survivor por perto
        local near = false
        for _, sp in ipairs(spos) do
            if (sp - pos).Magnitude <= 100 then near = true break end
        end
        if not near then running = false end
    end

    -- Slasher enfurecido: stamina maxima vai de Max para 70 em 6.5s
    if s.enrIds then
        if enrStart and not s.enraged then s.enraged, s.enrageAt = true, now end
        if s.enraged and not enrAny then s.enraged = false end
    end
    local st = s.stats
    local maxNow = st.Max
    if s.enraged then
        maxNow = st.Max + (70 - st.Max) * math.clamp((now - s.enrageAt) / 6.5, 0, 1)
    end
    s.maxNow = maxNow

    local lossMul, gainMul = 1, 1
    if skating then lossMul, gainMul = 1.35, 0 end
    if running then
        s.sprinting = true
        if not s.frozen then
            s.tur = math.clamp(s.tur + d * 0.05, 0.2, 3)
            s.cur = math.clamp(s.cur - st.Loss * lossMul * d, st.Min, maxNow)
            if s.cur <= st.Min then
                s.sprinting, s.penalty, s.tur = false, true, st.Pen
            end
        end
    else
        if s.sprinting then s.tur = math.max(s.tur, 0.11) end
        s.sprinting = false
        if not s.frozen then
            s.tur = math.clamp(s.tur - d, 0, 3)
            if s.penalty then
                if s.tur <= 0 then s.penalty = false end
            elseif s.tur <= 0 then
                s.cur = math.clamp(s.cur + st.Gain * gainMul * d, st.Min, maxNow)
            end
        end
    end
    s.cur = math.min(s.cur, maxNow)
    if s.unsure and s.cur >= maxNow then s.unsure = false end -- descansou: volta a valer
end

function SSim.update(needS, needK)
    local pf = workspace:FindFirstChild("Players")
    if not pf then return end
    local now = os.clock()
    local sf, kf = pf:FindFirstChild("Survivors"), pf:FindFirstChild("Killers")
    local spos = {}
    if sf then
        for _, c in ipairs(sf:GetChildren()) do
            local r = c:FindFirstChild("HumanoidRootPart")
            if r then spos[#spos + 1] = r.Position end
        end
    end
    for i = 1, 2 do
        local fol, need = (i == 1) and sf or kf, (i == 1) and needS or needK
        if fol and need then
            for _, ch in ipairs(fol:GetChildren()) do
                if ch ~= lp.Character and ch:IsA("Model") then
                    local s = SSim.states[ch] or SSim.new(ch, fol.Name)
                    if s then SSim.step(ch, s, now, spos) end
                end
            end
        end
    end
    for ch in pairs(SSim.states) do
        if not ch.Parent then SSim.states[ch] = nil end
    end
end

-- So o desenho do numero: desliza ate o valor atual a cada frame.
-- A conta da stamina nao muda; o texto usa "\1" no lugar do numero.
function SSim.target(inst, kind)
    local sim = SSim.states[inst]
    local real = inst:GetAttribute("Stamina")
    if type(real) == "number" and not (kind == "Killer" and sim) then return real end
    return sim and sim.cur
end

function SSim.fill(inst, e, txt, dt)
    local target = SSim.target(inst, e.kind)
    if not target then return (txt:gsub("\1", e.stShown and tostring(math.floor(e.stShown + 0.5)) or "--")) end
    local shown = e.stShown
    if not shown or math.abs(target - shown) > 40 then
        shown = target
    elseif dt > 0 then
        local move = math.max(10, math.abs(target - shown) * 2.5) * dt
        shown = shown + math.clamp(target - shown, -move, move)
    end
    e.stShown = shown
    return (txt:gsub("\1", tostring(math.floor(shown + 0.5))))
end

function SSim.smooth(dt)
    for inst, e in pairs(entries) do
        local tpl = e.stTpl
        if tpl and e.label.Enabled and inst.Parent then
            local txt = SSim.fill(inst, e, tpl, dt)
            if e.text.Text ~= txt then e.text.Text = txt end
        end
    end
end

function SSim.start()
    if SSim.conn then return end
    SSim.conn = VXC(game:GetService("RunService").Heartbeat, function(dt)
        local fine, why = pcall(SSim.smooth, math.min(dt, 0.1))
        if not fine then Visuals.err("ESP", why) end
        SSim.acc = SSim.acc + dt
        if SSim.acc < 1 / 30 then return end
        SSim.acc = 0
        local needS = S.On.SurvESP and S.SurvInfo.Stamina
        local needK = S.On.KillESP and S.KillInfo.Stamina
        if not (needS or needK) then
            if next(SSim.states) ~= nil then table.clear(SSim.states) end
            return
        end
        local ok, er = pcall(SSim.update, needS, needK)
        if not ok then Visuals.err("ESP", er) end
    end)
end

function SSim.stop()
    if SSim.conn then SSim.conn:Disconnect() SSim.conn = nil end
    table.clear(SSim.states)
end

-- clone/decoy do Noli: boneco na pasta Killers que nao pertence a nenhum jogador
function Visuals.isNoliText(m)
    local cn = m:GetAttribute("CharacterName")
    local t = string.lower(tostring(cn or "") .. " " .. m.Name)
    return t:find("noli", 1, true) ~= nil
end
function Visuals.isFakeNoliModel(m)
    local ok, owner = pcall(Players.GetPlayerFromCharacter, Players, m)
    if not ok or owner ~= nil then return false end
    if Visuals.isNoliText(m) then return true end
    -- o clone leva o nome do jogador: confere se esse jogador esta de Noli
    local pl = Players:FindFirstChild(m.Name)
    local pc = pl and pl:IsA("Player") and pl.Character
    return pc ~= nil and pc ~= m and Visuals.isNoliText(pc)
end

local function labelText(inst, e, dist)
    local kind = e.kind
    local parts = {}
    if kind == "Survivor" or kind == "Killer" then
        local info = kind == "Survivor" and S.SurvInfo or S.KillInfo
        local plr = Players:GetPlayerFromCharacter(inst)
        local l1 = {}
        if e.fake then
            l1[1] = "FakeNoli"
        else
            if info.Name then l1[#l1 + 1] = plr and plr.DisplayName or inst.Name end
            if info.Char then
                local ch = inst:GetAttribute("CharacterName") or inst.Name
                l1[#l1 + 1] = (info.Name and "[" .. tostring(ch) .. "]" or tostring(ch))
            end
        end
        if #l1 > 0 then parts[#parts + 1] = table.concat(l1, " ") end
        local l2 = {}
        local hum = inst:FindFirstChildOfClass("Humanoid")
        if info.Health and hum then l2[#l2 + 1] = "HP " .. math.floor(hum.Health + 0.5) end
        if info.Stamina and not e.fake then
            local real = inst:GetAttribute("Stamina")
            local sim = SSim.states[inst]
            -- killer: o atributo nao acompanha a stamina dele, usa a estimativa
            if type(real) == "number" and not (kind == "Killer" and sim) then
                l2[#l2 + 1] = "ST \1"
            elseif sim and sim.unsure then
                l2[#l2 + 1] = "ST \1?"
            elseif sim then
                l2[#l2 + 1] = "ST \1/" .. math.floor(sim.maxNow + 0.5)
                    .. (sim.penalty and " (cansado)" or "") .. (sim.frozen and " [parado]" or "")
            end
        end
        if info.Dist then l2[#l2 + 1] = math.floor(dist + 0.5) .. "m" end
        if #l2 > 0 then parts[#parts + 1] = table.concat(l2, " | ") end
    elseif kind == "Generator" then
        local info = S.GenInfo
        if inst.Name == "FakeGenerator" then
            if info.Progress or info.Puzzle or info.Status then parts[1] = "Gerador falso" end
        else
            local seg = {}
            if info.Progress then
                local p = generatorProgress(inst)
                seg[#seg + 1] = p >= 100 and "Gerador OK" or ("Gerador " .. p .. "%")
            end
            if info.Puzzle then seg[#seg + 1] = GEN_PUZZLES[inst:GetAttribute("Puzzle")] or "Minigame ?" end
            if info.Status then seg[#seg + 1] = generatorStatus(inst) end
            if #seg > 0 then parts[1] = table.concat(seg, " | ") end
        end
        if info.Dist then parts[#parts + 1] = math.floor(dist + 0.5) .. "m" end
    elseif kind == "Minion" then
        local info = S.MinionInfo
        if info.Name then
            local n = inst.Name:lower()
            parts[#parts + 1] = n:find("pizzadelivery", 1, true) and "Pizza"
                or n:find("zombie", 1, true) and "Zombie" or inst.Name
        end
        local l2 = {}
        local hum = inst:FindFirstChildOfClass("Humanoid")
        if info.Health and hum then l2[#l2 + 1] = "HP " .. math.floor(hum.Health + 0.5) end
        if info.Dist then l2[#l2 + 1] = math.floor(dist + 0.5) .. "m" end
        if #l2 > 0 then parts[#parts + 1] = table.concat(l2, " | ") end
    elseif kind == "Object" then
        local info = S.ObjInfo
        if info.Name then parts[#parts + 1] = e.catLabel or inst.Name end
        if info.Dist then parts[#parts + 1] = math.floor(dist + 0.5) .. "m" end
    elseif kind == "Gift" then
        local info = S.GiftInfo
        if info.Name then parts[#parts + 1] = "Gift" end
        if info.Dist then parts[#parts + 1] = math.floor(dist + 0.5) .. "m" end
    else
        local info = S.ItemInfo
        if info.Name then
            -- fruta: o nome vem do atributo "Fruit" (igual ao script original)
            local nm = (inst.Name == "Fruit") and tostring(inst:GetAttribute("Fruit") or "Fruit")
                or (ITEM_NAMES[inst.Name] or inst.Name)
            parts[#parts + 1] = nm
        end
        if info.Dist then parts[#parts + 1] = math.floor(dist + 0.5) .. "m" end
    end
    return table.concat(parts, "\n")
end

local function entryColor(inst, e)
    if e.fake then return palColor(S.ColFakeNoli) end
    if e.kind == "Generator" then
        if inst.Name == "FakeGenerator" then return palColor(S.ColGenFake) end
        if generatorProgress(inst) >= 100 then return palColor(S.ColGenDone) end
    end
    return palColor(S[KIND[e.kind].colorKey])
end

local function applyEntry(inst, e, showEsp, dist)
    local color = entryColor(inst, e)
    local mode = MODES[S.Mode] and S.Mode or "Outline"
    -- distancia maxima no 1000 = sem limite
    local visible = showEsp and (S.MaxDist >= 1000 or dist <= S.MaxDist)
    -- o Roblox so desenha ~31 Highlights ao mesmo tempo: quem passa do limite fica sem contorno
    -- (nunca troca sozinho para caixa: o modo e sempre o que voce escolheu)

    -- Tudo abaixo compara com o valor REAL da propriedade (nao com cache):
    -- se o jogo/efeito apagar ou mudar o contorno, ele volta no proximo ciclo.
    do
        local on = visible and e.hlOk ~= false and (mode == "Outline" or mode == "Chams")
        local hl = e.hl
        if not on then
            if hl then hl:Destroy() e.hl = nil end
        else
            local cont = not hl and getContainer()
            if cont then
                hl = Instance.new("Highlight")
                hl.Name = "H"
                hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                hl.FillTransparency = 1
                hl.OutlineTransparency = 0
                hl.Adornee = inst:IsA("Model") and inst or e.root
                hl.Parent = cont
                e.hl = hl
            end
        end
        if on and hl then
            if not hl.Enabled then hl.Enabled = true end
            local want = inst:IsA("Model") and inst or e.root
            if hl.Adornee ~= want then hl.Adornee = want end
            if hl.OutlineColor ~= color then hl.OutlineColor = color end
            if hl.OutlineTransparency ~= 0 then hl.OutlineTransparency = 0 end
            if hl.DepthMode ~= Enum.HighlightDepthMode.AlwaysOnTop then hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop end
            if hl.FillColor ~= color then hl.FillColor = color end
            local ft = (mode == "Chams") and S.FillTrans or 1
            if math.abs(hl.FillTransparency - ft) > 0.002 then hl.FillTransparency = ft end
        end
    end

    local drawBox = visible and (mode == "Box" or mode == "Cantos")
    if e.box.Enabled ~= drawBox then e.box.Enabled = drawBox end
    if drawBox then
        local cantos = (mode == "Cantos")
        if e.frame.Visible == cantos then e.frame.Visible = not cantos end
        if e.corners.Visible ~= cantos then e.corners.Visible = cantos end
        if e.stroke.Color ~= color or e.boxColor ~= color then
            e.boxColor = color
            e.stroke.Color = color
            for _, f in ipairs(e.cornerParts) do f.BackgroundColor3 = color end
        end
        if math.abs(e.stroke.Thickness - S.Thick) > 0.002 then e.stroke.Thickness = S.Thick end
    end

    -- texto: recalcula no maximo 5x por segundo
    local c = e.cache
    if not c then c = {} e.cache = c end
    local txt = ""
    if visible then
        local now = os.clock()
        if now - (c.txtAt or 0) >= 0.2 then
            c.txtAt = now
            c.txtV = labelText(inst, e, dist)
        end
        txt = c.txtV or ""
    else
        c.txtAt = 0
    end
    e.stTpl = txt:find("\1", 1, true) and txt or nil
    if e.stTpl then txt = SSim.fill(inst, e, txt, 0) else e.stShown = nil end
    local lab = visible and txt ~= ""
    if e.label.Enabled ~= lab then e.label.Enabled = lab end
    if e.text.Text ~= txt then e.text.Text = txt end
    local tcol = color
    if visible and (e.kind == "Survivor" or e.kind == "Killer") then
        local info = e.kind == "Survivor" and S.SurvInfo or S.KillInfo
        local sim = info.Stamina and SSim.states[inst]
        if sim and not sim.unsure and (sim.penalty or sim.cur < 20) then tcol = Color3.fromRGB(255, 60, 60) end
    end
    if e.text.TextColor3 ~= tcol then e.text.TextColor3 = tcol end
end

----------------------------------------------------------------
-- ESP: reconciliacao periodica
----------------------------------------------------------------
-- preso em personagem ou ferramenta (nao e item solto no mapa)
local function attachedToPlayer(it)
    local a = it.Parent
    while a and a ~= workspace do
        if a:IsA("Tool") then return true end
        if a:IsA("Model") and a:FindFirstChildOfClass("Humanoid") then return true end
        a = a.Parent
    end
    return false
end

-- item "de verdade": tem peca visivel e nao esta preso em personagem/mochila
local function itemReal(it)
    local root = rootOf(it)
    if not root or not root.Parent then return false end
    if attachedToPlayer(it) then return false end
    local seen = false
    local function visiblePart(p)
        return p:IsA("BasePart") and p.Transparency < 0.95
    end
    if it:IsA("BasePart") then return visiblePart(it) end
    for _, d in ipairs(it:GetDescendants()) do
        if visiblePart(d) then seen = true break end
    end
    return seen
end

-- Regras do script original para os itens novos:
--   Gear  = Model/peca "Gear" dentro de GearsTest (nao conta peca interna de um Gear)
--   Fruit = Tool "Fruit"
local function itemRuleOk(d)
    local n = d.Name
    if n == "Gear" then
        if not d:FindFirstAncestor("GearsTest") then return false end
        local par = d.Parent
        return not (par and par.Name == "Gear")
    elseif n == "Fruit" then
        return d:IsA("Tool")
    end
    return true
end

-- Gifts de Natal (logica do script original - credito: Lzzsnz):
-- pastas/modelos "GIFT" no mapa guardam os presentes; so vale presente visivel e com prompt ligado
local function isGift(inst)
    return rootOf(inst) ~= nil and inst.Name:lower():find("gift", 1, true) ~= nil
end
local function isGiftSpawner(inst)
    return (inst:IsA("Folder") or inst:IsA("Model")) and inst.Name:upper():find("GIFT", 1, true) ~= nil
end
local function giftVisible(inst)
    local r = rootOf(inst)
    if not r or not r.Parent or r.Transparency >= 0.95 then return false end
    local pr = inst:FindFirstChildWhichIsA("ProximityPrompt", true)
    return not pr or pr.Enabled
end
local function collectGifts(map, list)
    for _, g in ipairs(map:GetChildren()) do
        if isGiftSpawner(g) then
            local found = false
            for _, c in ipairs(g:GetChildren()) do
                if isGift(c) then
                    found = true
                    if giftVisible(c) then list[c] = { kind = "Gift", esp = true } end
                end
            end
            -- o proprio modelo se chama Gift e nao tem presentes dentro: ele e o presente
            if not found and isGift(g) and giftVisible(g) then list[g] = { kind = "Gift", esp = true } end
        elseif isGift(g) and giftVisible(g) then
            list[g] = { kind = "Gift", esp = true }
        end
    end
end

----------------------------------------------------------------
-- Minions e objetos que os personagens spawnam (Pizza, Zombie, Sentry, traps...)
-- Regras tiradas do script novo: tudo isso fica direto dentro de Map.Ingame
----------------------------------------------------------------
local OBJ_CATS = {
    { key = "Graffiti", label = "Graffiti", match = function(o) return o.Name == "GraffitiCL" end },
    { key = "Taph", label = "Trap (Taph)", match = function(o) return o.Name == "SubspaceTripmine" or o:FindFirstChild("Wire") ~= nil end },
    { key = "Ritual", label = "Ritual (Two Time)", match = function(o) return string.find(o.Name, "RespawnLocation", 1, true) ~= nil end },
    { key = "Sentry", label = "Sentry/Dispenser", match = function(o) return o.Name == "BuildermanSentry" or o.Name == "BuildermanDispenser" end },
    { key = "Azure", label = "Trap (Azure)", match = function(o)
        local n = o.Name
        return string.find(n, "GroundBulb", 1, true) ~= nil or string.find(n, "Vine", 1, true) ~= nil
            or n == "MisterBeast" or string.find(n, "Golem", 1, true) ~= nil
    end },
}
local EXTRA_CAP = 40
local mmCache, mmScanAt = {}, 0
local shadowOrig = setmetatable({}, { __mode = "k" })   -- peca -> { t = transparencia original, cat }

local function isMinion(c)
    if not c:IsA("Model") then return false end
    local hum = c:FindFirstChildOfClass("Humanoid")
    if not hum or hum.Health <= 0 then return false end
    if Players:GetPlayerFromCharacter(c) then return false end
    local n = c.Name:lower()
    return n:find("pizzadelivery", 1, true) ~= nil or n:find("zombie", 1, true) ~= nil
        or c:GetAttribute("Team") == "Killers"
end

local function scanMinionsObjects(ing)
    local out = {}
    local extra = { Shadow = 0, Trail = 0 }
    for _, c in ipairs(ing:GetChildren()) do
        if c ~= lp.Character and not c:IsA("Tool") and c.Name ~= "Map" then
            if isMinion(c) then
                out[#out + 1] = { inst = c, kind = "Minion" }
            elseif c:IsA("Folder") and string.sub(c.Name, -7) == "Shadows" then
                for _, p in ipairs(c:GetChildren()) do
                    if p.Name == "Shadow" and p:IsA("BasePart") and extra.Shadow < EXTRA_CAP then
                        extra.Shadow = extra.Shadow + 1
                        out[#out + 1] = { inst = p, kind = "Object", cat = "Shadow", label = "Shadow" }
                    end
                end
            elseif string.sub(c.Name, -12) == "JohnDoeTrail" then
                local list = c:IsA("BasePart") and { c } or c:GetChildren()
                for _, p in ipairs(list) do
                    if p:IsA("BasePart") and extra.Trail < EXTRA_CAP then
                        extra.Trail = extra.Trail + 1
                        out[#out + 1] = { inst = p, kind = "Object", cat = "Trail", label = "Trail (John Doe)" }
                    end
                end
            else
                for _, cat in ipairs(OBJ_CATS) do
                    if cat.match(c) then
                        if rootOf(c) then out[#out + 1] = { inst = c, kind = "Object", cat = cat.key, label = cat.label } end
                        break
                    end
                end
            end
        end
    end
    return out
end

-- devolve so o que o ESP ainda controla: se o jogo mudou a transparencia depois, o valor dele fica
local function restoreShadow(p, v)
    if v.wrote then
        pcall(function() if p.Transparency == 0 then p.Transparency = v.t end end)
    end
    shadowOrig[p] = nil
end
local function revealShadow(p, cat)
    local v = shadowOrig[p]
    if not v then v = { cat = cat } shadowOrig[p] = v end
    local cur = p.Transparency
    if cur > 0.05 then
        v.t, v.wrote = cur, true       -- ultimo valor que o jogo quis
        p.Transparency = 0
    elseif cur ~= 0 then
        v.wrote = false                -- o jogo ja deixou visivel: nada a devolver
    end
end

local function restoreShadows()
    for p, v in pairs(shadowOrig) do restoreShadow(p, v) end
    mmCache, mmScanAt = {}, 0
end

-- Itens: lista mantida por eventos (DescendantAdded) + varredura em lotes a cada 10s.
-- Antes: GetDescendants() do mapa inteiro a cada 2.5s = travada periodica.
local itemSet = setmetatable({}, { __mode = "k" })
local itemRealC = setmetatable({}, { __mode = "k" })
local itemBound, itemConn, itemTok, itemBusy, itemNext = nil, nil, 0, false, 0

local function itemCandidate(d, pf)
    if not ITEM_NAMES[d.Name] then return end
    if not (d:IsA("Model") or d:IsA("Tool") or d:IsA("BasePart")) then return end
    if pf and d:IsDescendantOf(pf) then return end
    if attachedToPlayer(d) or not itemRuleOk(d) then return end
    itemSet[d] = true
end

local function itemScanAsync(ing, pf)
    if itemBusy then return end
    itemBusy = true
    itemTok = itemTok + 1
    local tok = itemTok
    task.spawn(function()
        local stack, n = { ing }, 0
        while #stack > 0 do
            if tok ~= itemTok or not ing.Parent then break end
            local cur = table.remove(stack)
            for _, c in ipairs(cur:GetChildren()) do
                pcall(itemCandidate, c, pf)
                stack[#stack + 1] = c
                n = n + 1
            end
            if n >= 150 then
                n = 0
                task.wait()
            end
        end
        if tok == itemTok then itemBusy = false end
    end)
end

local function itemStop()
    if itemConn then itemConn:Disconnect() itemConn = nil end
    itemBound = nil
    itemTok = itemTok + 1
    itemBusy = false
    table.clear(itemSet)
end

local function itemSync(ing, pf)
    if itemBound ~= ing then
        itemStop()
        itemBound = ing
        itemConn = VXC(ing.DescendantAdded, function(d) pcall(itemCandidate, d, playersFolder()) end)
        itemNext = 0
    end
    local now = os.clock()
    if now >= itemNext then
        itemNext = now + 10
        itemScanAsync(ing, pf)
    end
end

-- itemReal percorre as pecas do item: guarda o resultado por 1s em vez de refazer a cada passada
local function itemRealCached(it, now)
    local c = itemRealC[it]
    if c and now - c.t < 1 then return c.v end
    local v = itemReal(it)
    itemRealC[it] = { t = now, v = v }
    return v
end

local function wanted()
    -- inst -> { kind, esp = bool }
    local list = {}
    local failed = {}       -- categorias que deram erro neste ciclo: mantem o que ja estava na tela
    local function section(kind, fn)
        local ok, er = pcall(fn)
        if not ok then
            failed[kind] = true
            Visuals.err("ESP " .. kind, er)
        end
    end
    local pf = playersFolder()
    local function addTeam(folderName, kind)
        local fol = pf and pf:FindFirstChild(folderName)
        if not fol then return end
        for _, ch in ipairs(fol:GetChildren()) do
            if ch ~= lp.Character and ch:IsA("Model") then
                local hum = ch:FindFirstChildOfClass("Humanoid")
                if not hum or hum.Health > 0 then
                    local esp = S.On[KIND[kind].feature] == true
                    if esp or S.On.Tracers then
                        list[ch] = { kind = kind, esp = esp, fake = kind == "Killer" and Visuals.isFakeNoliModel(ch) or nil }
                    end
                end
            end
        end
    end
    section("Survivor", function() addTeam("Survivors", "Survivor") end)
    section("Killer", function() addTeam("Killers", "Killer") end)

    local map, ing = ingameMap()
    if S.On.GenESP and map then
        section("Generator", function()
            for _, g in ipairs(map:GetChildren()) do
                if g.Name == "Generator" or g.Name == "FakeGenerator" then
                    list[g] = { kind = "Generator", esp = true }
                end
            end
            refreshGenNet()
        end)
    end
    if S.On.GiftESP and map then
        section("Gift", function() collectGifts(map, list) end)
    end
    if S.On.ItemESP and ing then
        section("Item", function()
            itemSync(ing, pf)
            local now = os.clock()
            for it in pairs(itemSet) do
                if it.Parent and it:IsDescendantOf(ing) then
                    if S.ItemShow[it.Name] and itemRealCached(it, now) then list[it] = { kind = "Item", esp = true } end
                else
                    itemSet[it] = nil
                end
            end
        end)
    elseif itemBound then
        itemStop()
    end
    if ing then section("Minion", function()
        local wantM, wantO = S.On.MinionESP == true, S.On.ObjectESP == true
        if wantM or wantO then
            local now = os.clock()
            if now - mmScanAt > 0.5 then
                mmScanAt = now
                mmCache = scanMinionsObjects(ing)
            end
            for _, r in ipairs(mmCache) do
                local inst = r.inst
                if inst.Parent then
                    if r.kind == "Minion" then
                        if wantM then
                            local hum = inst:FindFirstChildOfClass("Humanoid")
                            if not hum or hum.Health > 0 then list[inst] = { kind = "Minion", esp = true } end
                        end
                    elseif wantO and S.ObjShow[r.cat] then
                        -- sombras e trail ficam invisiveis no jogo: deixa visivel enquanto o ESP delas estiver ligado
                        if r.cat == "Shadow" or r.cat == "Trail" then
                            revealShadow(inst, r.cat)
                        end
                        list[inst] = { kind = "Object", esp = true, cat = r.cat, catLabel = r.label }
                    end
                end
            end
        else
            mmCache, mmScanAt = {}, 0
        end
    end) end
    -- devolve a transparencia de sombras/trail quando o ESP deles desliga
    if next(shadowOrig) ~= nil then
        for p, v in pairs(shadowOrig) do
            if not (S.On.ObjectESP and S.ObjShow[v.cat]) then
                restoreShadow(p, v)
            end
        end
    end
    if failed.Minion then failed.Object = true end
    return list, failed
end

local HL_PRI = { Killer = 1, Survivor = 2, Generator = 3, Minion = 4, Item = 5, Object = 6, Gift = 7 }
local HL_MAX = 28   -- limite do Roblox: ~31 Highlights ao mesmo tempo (sobra margem para outros recursos)

local espGen = 0    -- muda ao desligar: ciclo que ficou esperando (require) nao recria nada

local function reconcile()
    local gen = espGen
    local want, failed = wanted()
    if gen ~= espGen then return end
    for inst, e in pairs(entries) do
        local keep = want[inst] ~= nil or (failed[e.kind] and S.On[KIND[e.kind].feature])
        if not keep or not inst.Parent then destroyEntry(inst) end
    end
    local pos = myPos()
    local cont = getContainer()
    local list = {}
    for inst, w in pairs(want) do
        local e = entries[inst]
        local root = rootOf(inst)
        if not root then
            -- sem peca (streaming): solta o contorno e a vaga; volta quando a peca voltar
            destroyEntry(inst)
        else
            -- caixa/texto removidos do lugar: refaz. So o contorno removido: recria so ele
            if e and cont and (e.box.Parent ~= cont or e.label.Parent ~= cont) then
                destroyEntry(inst)
                e = nil
            end
            if e then
                if e.hl and cont and e.hl.Parent ~= cont then
                    pcall(e.hl.Destroy, e.hl)
                    e.hl = nil
                end
                e.root = root   -- raiz nova: troca o alvo sem destruir nada
                if e.box.Adornee ~= root then e.box.Adornee = root end
                if e.label.Adornee ~= root then e.label.Adornee = root end
            end
            if not e then
                e = buildEntry(inst, w.kind, root)
                if e then entries[inst] = e entryCount = entryCount + 1 end
            end
            if e then
                local dist = pos and (root.Position - pos).Magnitude or 0
                e.esp = w.esp
                e.fake = w.fake
                e.cat, e.catLabel = w.cat, w.catLabel
                list[#list + 1] = {
                    inst = inst, e = e, w = w, dist = dist,
                    vis = w.esp and (S.MaxDist >= 1000 or dist <= S.MaxDist),
                }
            end
        end
    end
    -- quem aparece na tela disputa as vagas de Highlight: killer > survivor > gerador > resto, e mais perto primeiro
    table.sort(list, function(a, b)
        local pa, pb = HL_PRI[a.e.kind] or 9, HL_PRI[b.e.kind] or 9
        if pa ~= pb then return pa < pb end
        -- quem ja tem contorno ganha 4 studs de folga: evita piscar no limite das vagas
        return a.dist - (a.e.hl and 4 or 0) < b.dist - (b.e.hl and 4 or 0)
    end)
    local used = 0
    for _, r in ipairs(list) do
        if r.vis then
            used = used + 1
            r.e.hlOk = used <= HL_MAX
        else
            r.e.hlOk = true
        end
        -- libera primeiro as vagas de quem saiu, pra quem entra conseguir desenhar
        if r.e.hl and not (r.vis and r.e.hlOk) then
            pcall(r.e.hl.Destroy, r.e.hl)
            r.e.hl = nil
        end
    end
    for _, r in ipairs(list) do
        local ok, er = pcall(applyEntry, r.inst, r.e, r.w.esp, r.dist)
        if not ok then Visuals.err("ESP", er) end
    end
end

local function anyEsp()
    local on = S.On
    return on.SurvESP or on.KillESP or on.GenESP or on.ItemESP or on.GiftESP or on.MinionESP or on.ObjectESP or on.Tracers
end

local function startEsp()
    if espConn then return end
    if not getContainer() then return false, "sem lugar para desenhar (gethui/CoreGui)" end
    local acc = 1
    espConn = VXC(game:GetService("RunService").Heartbeat, function(dt)
        acc = acc + dt
        if acc < 0.12 then return end
        acc = 0
        local ok, er = pcall(reconcile)
        if not ok then Visuals.err("ESP", er) end
    end)
    SSim.start()
end

local function stopEsp()
    espGen = espGen + 1
    if espConn then espConn:Disconnect() espConn = nil end
    for inst in pairs(entries) do destroyEntry(inst) end
    itemStop()
    restoreShadows()
    SSim.stop()
end

local function syncEsp()
    if anyEsp() then
        local r1, r2 = startEsp()
        if r1 == false then return false, r2 end
        pcall(reconcile)   -- aplica na hora (apaga o que acabou de ser desligado)
    else
        stopEsp()
    end
end

----------------------------------------------------------------
-- Tracers (Drawing)
----------------------------------------------------------------
local function tracerStep()
    local cam = currentCamera()
    if not cam then return end
    local vp = cam.ViewportSize
    local from = Vector2.new(vp.X / 2, vp.Y)
    -- iguais para todas as linhas do frame: calculados uma vez (antes: por linha)
    local maxDist = S.MaxDist
    local unlimited = maxDist >= 1000
    local thick = math.max(1, S.Thick)
    local pos, posDone            -- myPos() so quando ha limite de distancia, e uma vez por frame
    local colSurv, colKill
    for inst, e in pairs(entries) do
        if e.kind == "Survivor" or e.kind == "Killer" then
            if not e.line then
                local ok, line = pcall(function() return VXDraw("Line") end)
                if ok then
                    e.line = line
                    e.lnVis, e.lnFrom, e.lnTo, e.lnCol, e.lnTh = nil, nil, nil, nil, nil   -- linha nova: sem cache
                end
            end
            local line = e.line
            if line then
                local root = e.root
                local show = false
                if root and root.Parent then
                    local rpos = root.Position
                    local p, onScreen = cam:WorldToViewportPoint(rpos)
                    if onScreen and p.Z > 0 then
                        local inRange = true
                        if not unlimited then
                            if not posDone then pos, posDone = myPos(), true end
                            inRange = (pos and (rpos - pos).Magnitude or 0) <= maxDist
                        end
                        if inRange then
                            local col
                            if e.fake then
                                col = palColor(S.ColFakeNoli)
                            elseif e.kind == "Killer" then
                                colKill = colKill or palColor(S[KIND.Killer.colorKey])
                                col = colKill
                            else
                                colSurv = colSurv or palColor(S[KIND.Survivor.colorKey])
                                col = colSurv
                            end
                            local to = Vector2.new(p.X, p.Y)
                            -- Drawing guarda os valores: so escreve quando mudou
                            if e.lnFrom ~= from then line.From = from; e.lnFrom = from end
                            if e.lnTo ~= to then line.To = to; e.lnTo = to end
                            if e.lnCol ~= col then line.Color = col; e.lnCol = col end
                            if e.lnTh ~= thick then line.Thickness = thick; e.lnTh = thick end
                            show = true
                        end
                    end
                end
                if e.lnVis ~= show then line.Visible = show; e.lnVis = show end
            end
        end
    end
end

local function removeLines()
    for _, e in pairs(entries) do
        removeLine(e)
    end
end

----------------------------------------------------------------
-- Mundo: iluminacao com guarda (restaura exatamente o original)
----------------------------------------------------------------
local LG = {
    Orig = {}, Atm = {}, AtmConns = {}, Conns = {}, Active = {},
    Defs = {
        Fullbright = { props = { Ambient = Color3.fromRGB(220, 220, 220), OutdoorAmbient = Color3.fromRGB(128, 128, 128) } },
        NoFog = { props = { FogEnd = 9999 }, atm = { Density = 0, Haze = 0, Glare = 0 } },
        NoShadows = { props = { GlobalShadows = false } },
    },
}
local function same(a, b)
    if typeof(a) == "Color3" and typeof(b) == "Color3" then
        return math.abs(a.R - b.R) < 0.002 and math.abs(a.G - b.G) < 0.002 and math.abs(a.B - b.B) < 0.002
    end
    if type(a) == "number" and type(b) == "number" then return math.abs(a - b) < 0.001 end
    return a == b
end

local function lgAtm(atm)
    local store = LG.Atm[atm]
    if not store then store = {} LG.Atm[atm] = store end
    local def = LG.Defs.NoFog
    for prop, val in pairs(def.atm) do
        local ok, cur = pcall(function() return atm[prop] end)
        if ok and not same(cur, val) then
            store[prop] = cur
            pcall(function() atm[prop] = val end)
        end
    end
end

local function lgHookAtm(atm)
    if LG.AtmConns[atm] then return end
    lgAtm(atm)
    LG.AtmConns[atm] = VXC(atm.Changed, function()
        if LG.Active.NoFog then lgAtm(atm) end
    end)
end

local function lgApply()
    for feat in pairs(LG.Active) do
        local def = LG.Defs[feat]
        for prop, val in pairs(def.props) do
            local ok, cur = pcall(function() return Lighting[prop] end)
            if ok and not same(cur, val) then
                LG.Orig[prop] = cur
                pcall(function() Lighting[prop] = val end)
            end
        end
    end
end

local function lgSync()
    local any = next(LG.Active) ~= nil
    if any and #LG.Conns == 0 then
        LG.Conns[1] = VXC(Lighting.Changed, function() lgApply() end)
        LG.Conns[2] = VXC(Lighting.ChildAdded, function(ch)
            if LG.Active.NoFog and ch:IsA("Atmosphere") then lgHookAtm(ch) end
        end)
    elseif not any then
        for _, c in ipairs(LG.Conns) do pcall(function() c:Disconnect() end) end
        LG.Conns = {}
    end
    if LG.Active.NoFog then
        for _, ch in ipairs(Lighting:GetChildren()) do
            if ch:IsA("Atmosphere") then lgHookAtm(ch) end
        end
    end
    lgApply()
end

local function lgEnable(feat)
    LG.Active[feat] = true
    lgSync()
end

local function lgDisable(feat)
    LG.Active[feat] = nil
    local def = LG.Defs[feat]
    for prop in pairs(def.props) do
        local orig = LG.Orig[prop]
        if orig ~= nil then
            pcall(function()
                if same(Lighting[prop], def.props[prop]) then Lighting[prop] = orig end
            end)
            LG.Orig[prop] = nil
        end
    end
    if def.atm then
        for atm, store in pairs(LG.Atm) do
            if atm.Parent then
                for prop, v in pairs(store) do
                    pcall(function() if same(atm[prop], def.atm[prop]) then atm[prop] = v end end)
                end
            end
        end
        LG.Atm = {}
        for atm, c in pairs(LG.AtmConns) do pcall(function() c:Disconnect() end) end
        LG.AtmConns = {}
    end
    lgSync()
end

----------------------------------------------------------------
-- Camera: FOV e Zoom
----------------------------------------------------------------
local camName = "VisionXCamera"
local camBound = false
local origFov, origZoom
local setFov, setZoom     -- ultimo valor escrito pelo VisionX
local function near(a, b) return a ~= nil and b ~= nil and math.abs(a - b) < 0.01 end
local function camStep()
    local cam = currentCamera()
    if S.On.FovChanger and cam then
        local cur = cam.FieldOfView
        if not near(cur, setFov) and not near(cur, S.Fov) then origFov = cur end
        cam.FieldOfView = S.Fov
        setFov = S.Fov
    end
    if S.On.ZoomUnlock then
        pcall(function()
            local cur = lp.CameraMaxZoomDistance
            if not near(cur, setZoom) and not near(cur, S.Zoom) then origZoom = cur end
            lp.CameraMaxZoomDistance = S.Zoom
            setZoom = S.Zoom
        end)
    end
end
local function camSync()
    local need = S.On.FovChanger or S.On.ZoomUnlock
    if need and not camBound then
        camBound = true
        VXBind(game:GetService("RunService"), camName, Enum.RenderPriority.Camera.Value + 2, camStep)
    elseif not need and camBound then
        camBound = false
        pcall(function() game:GetService("RunService"):UnbindFromRenderStep(camName) end)
    end
end

----------------------------------------------------------------
-- Recursos
----------------------------------------------------------------
local F = {}
Visuals.F = F

local function espFeature(name)
    F[name] = {
        start = function() return syncEsp() end,
        stop = function() syncEsp() end,
    }
end
espFeature("SurvESP")
espFeature("KillESP")
espFeature("GenESP")
espFeature("ItemESP")
espFeature("GiftESP")
espFeature("MinionESP")
espFeature("ObjectESP")

F.Tracers = {
    start = function()
        if type(Drawing) ~= "table" and type(Drawing) ~= "userdata" then
            return false, "este executor nao tem Drawing"
        end
        if not (pcall(function() return Drawing.new end)) or not Drawing.new then
            return false, "este executor nao tem Drawing"
        end
        local ok, r1, r2 = pcall(syncEsp)
        if ok and r1 == false then return false, r2 end
        if not tracerBound then
            tracerBound = true
            VXBind(game:GetService("RunService"), tracerName, Enum.RenderPriority.Camera.Value + 3, function()
                local okk, e = pcall(tracerStep)
                if not okk then Visuals.err("Tracers", e) end
            end)
        end
    end,
    stop = function()
        if tracerBound then
            tracerBound = false
            pcall(function() game:GetService("RunService"):UnbindFromRenderStep(tracerName) end)
        end
        removeLines()
        syncEsp()
    end,
}

for _, feat in ipairs({ "Fullbright", "NoFog", "NoShadows" }) do
    F[feat] = {
        start = function() lgEnable(feat) end,
        stop = function() lgDisable(feat) end,
    }
end

do
    local busy = false
    local function viaTile(on)
        local api = toggleApi and toggleApi["FPS Boost"]
        if not api then return false, "botao FPS Boost indisponivel" end
        if busy then return end
        busy = true
        pcall(api.set, on)
        busy = false
    end
    F.FpsBoost = {
        start = function() return viaTile(true) end,
        stop = function() return viaTile(false) end,
    }
    FpsBoost.onState = function(on)
        if busy then return end
        busy = true
        pcall(Visuals.toggle, "FpsBoost", on)
        busy = false
    end
end

-- Projectile ESP: desenha a linha da trajetoria de cada projetil em voo (balas, tiros de killers)
do
    local ProjConn, ProjMap = nil, {}
    local function dropPart(part, box)
        local objs = VXSession and VXSession.objs
        for _, o in ipairs({ box, part }) do
            pcall(function() o:Destroy() end)
            if objs then
                local i = table.find(objs, o)
                if i then table.remove(objs, i) end
            end
        end
    end
    local function projClean()
        for _, e in pairs(ProjMap) do
            if type(e) == "table" and e.Part then dropPart(e.Part, e.Box) end
        end
        table.clear(ProjMap)
    end
    F.ProjectileESP = {
        start = function()
            local RSv = game:GetService("ReplicatedStorage")
            local okR, Repl = pcall(function() return require(RSv.Systems.Player.Game.ProjectileReplication) end)
            local okP, Pred = pcall(function() return require(RSv.Modules.Gameplay.PredictProjectile) end)
            if not (okR and okP and type(Repl) == "table" and type(Pred) == "table") then
                return false, "modulos de projetil nao encontrados"
            end
            if ProjConn then ProjConn:Disconnect() ProjConn = nil end
            projClean()
            local function thickness(p)
                local m = p.Model
                if m then
                    if m:IsA("Model") then
                        local e = m:GetExtentsSize()
                        return math.max(e.X, e.Y)
                    elseif m:IsA("BasePart") then
                        return math.max(m.Size.X, m.Size.Y)
                    end
                end
                return 0.8
            end
            local function colorNow() return palColor(S.ProjCol) end
            local function drawOne(p)
                local a = p.InitialCFrame.Position
                local v = p.InitialVelocity
                local g = p.Gravity or 0
                local th = thickness(p)
                local okL, e = pcall(function() return Pred:FindLeadShot(a, v, v.Magnitude, a, Vector3.zero, g) end)
                if not okL or not e or e == a then
                    e = a + v * 3 + Vector3.new(0, g * 0.5 * 9, 0)
                end
                local len = (e - a).Magnitude
                if len < 0.01 then return nil end
                local part = VXI("Part")
                part.Name = "VX_ProjLine_" .. tostring(p.UUID or "x")
                part.Anchored, part.CanCollide, part.CanQuery, part.CanTouch, part.CastShadow = true, false, false, false, false
                part.Size = Vector3.new(th, th, len)
                part.CFrame = CFrame.lookAt(a, e) * CFrame.new(0, 0, -len * 0.5)
                part.Material = Enum.Material.Plastic
                part.Color = colorNow()
                part.Transparency = 0.5
                part.Parent = workspace
                local box = VXI("BoxHandleAdornment")
                box.Size = part.Size
                box.AlwaysOnTop = true
                box.ZIndex = 10
                box.Color3 = colorNow()
                box.Transparency = 0.4
                box.Adornee = part
                box.CFrame = CFrame.new()
                box.Parent = part
                return part, box, e, th
            end
            ProjConn = VXC(RunService.Heartbeat, function(dt)
                local list = Repl.Projectiles
                if not list then return end
                local life = tonumber(S.ProjLife) or 3
                for id, p in pairs(list) do
                    if ProjMap[id] == nil and p.InitialCFrame and p.InitialVelocity then
                        local okD, part, box, e, th = pcall(drawOne, p)
                        if okD and part then
                            ProjMap[id] = { Part = part, Box = box, Age = 0, Start = p.InitialCFrame.Position,
                                Vel = p.InitialVelocity, Grav = p.Gravity or 0, End = e, Th = th }
                        else
                            ProjMap[id] = "Expired"
                        end
                    end
                end
                for id, e in pairs(ProjMap) do
                    if type(e) == "table" then
                        e.Age = e.Age + dt
                        local p = list[id]
                        local part = e.Part
                        if not p or p.Running == false or e.Age >= life then
                            if part then dropPart(part, e.Box) end
                            ProjMap[id] = p and "Expired" or nil
                        else
                            local pos
                            if p.Model and p.Model.Parent then
                                pos = p.Model:GetPivot().Position
                            else
                                pos = e.Start + e.Vel * e.Age + Vector3.new(0, e.Grav * 0.5 * e.Age * e.Age, 0)
                            end
                            if part and part.Parent then
                                local rest = e.End - pos
                                local d = rest.Magnitude
                                local full = e.End - e.Start
                                local fu = full.Magnitude > 1e-4 and full.Unit or Vector3.zero
                                local ru = d > 1e-4 and rest.Unit or Vector3.zero
                                if fu:Dot(ru) > 0 and d > 0.5 then
                                    local sz = Vector3.new(e.Th, e.Th, d)
                                    part.Size = sz
                                    part.CFrame = CFrame.lookAt(pos, e.End) * CFrame.new(0, 0, -d * 0.5)
                                    if e.Box then e.Box.Size = sz end
                                    local c = colorNow()
                                    part.Color = c
                                    if e.Box then e.Box.Color3 = c end
                                else
                                    dropPart(part, e.Box)
                                    ProjMap[id] = "Expired"
                                end
                            end
                        end
                    elseif e == "Expired" and not list[id] then
                        ProjMap[id] = nil
                    end
                end
            end)
            return true
        end,
        stop = function()
            if ProjConn then ProjConn:Disconnect() ProjConn = nil end
            projClean()
        end,
    }
end

-- Previa de golpe dos killers (windup): mostra para onde o ataque vai antes de sair.
-- Portado do script de referencia; usa as configs/animacoes do proprio jogo.
F.ProjWindup = (function()
    local o = {}
    local f = RunService
    local RSv = game:GetService("ReplicatedStorage")
    local function al(path)
        local node = RSv:FindFirstChild("Assets")
        if not node then return nil end
        for _, name in ipairs(path) do
            node = node:FindFirstChild(name)
            if not node then return nil end
        end
        if node:IsA("ModuleScript") then
            local ok, mod = pcall(require, node)
            if ok and type(mod) == "table" then return mod end
        end
        return nil
    end

local an={}

local ao,ap
local aq={}
local ar={}
local as=0
local at=0.15
local au=Color3.fromRGB(255,185,45)
local av=4
local aw=0.8
local ax=650
local ay=Vector3.new(0,0,-2)

local az={c00lkidd=
{},
["1x1x1x1"]={
MassInfection={
Windup=1.7,
SpeedKey="MassInfectionShockwaveSpeed",Speed=104,
LifetimeKey="MassInfectionShockwaveLifetime",Lifetime=6,
Animation="99050723653468",TemplateKey="ShockwaveTemplate",
},
Entanglement={
Windup=0.75,
SpeedKey="EntanglementSpeed",Speed=125,
LifetimeKey="EntanglementLifetime",Lifetime=1,
Animation="133272604443790",TemplateKey="SwordsTemplate",
},
},
}


local function animationIds(aA,aB)
aB=aB or{}
if typeof(aA)=="Instance"and aA:IsA"Animation"then
aA=aA.AnimationId
end
if type(aA)=="string"or type(aA)=="number"then
local aC=tostring(aA):match"%d+"
if aC then aB[aC]=true end
elseif type(aA)=="table"then

animationIds(aA.AnimationId or aA.Id or aA.ID,aB)
for aC,aD in ipairs(aA)do animationIds(aD,aB)end
end
return aB
end

local function templateSize(aA)
if typeof(aA)~="Instance"then return nil end
if not aA:IsA"BasePart"and not aA:IsA"Model"then return nil end


local aB=aA:GetPivot()
local aC=Vector3.new(math.huge,math.huge,math.huge)
local aD=Vector3.new(-math.huge,-math.huge,-math.huge)
local aE=false
local aF=aA:IsA"BasePart"and{aA}or aA:GetDescendants()
for aG,aH in ipairs(aF)do
if aH:IsA"BasePart"then
local aI=aB:ToObjectSpace(aH.CFrame)
local aJ=aH.Size*0.5
for aK=-1,1,2 do
for aL=-1,1,2 do
for aM=-1,1,2 do
local aN=aI:PointToWorldSpace(Vector3.new(aJ.X*aK,aJ.Y*aL,aJ.Z*aM))
aC=Vector3.new(math.min(aC.X,aN.X),math.min(aC.Y,aN.Y),math.min(aC.Z,aN.Z))
aD=Vector3.new(math.max(aD.X,aN.X),math.max(aD.Y,aN.Y),math.max(aD.Z,aN.Z))
aE=true
end
end
end
end
end
if aE then return aD-aC,(aD+aC)*0.5 end
return nil
end

local function destroyVisual(aA)
aA.From,aA.To=nil,nil
if aA.Part then aA.Part:Destroy()end
aA.Part,aA.Box=nil,nil
end

local function draw(aA,aB,aC)
local aD=(aC-aB).Magnitude
if aD<0.01 then destroyVisual(aA);return end
if aA.Part and aA.Part.Parent and aA.From==aB and aA.To==aC then return end
aA.From,aA.To=aB,aC
if not aA.Part then
local aE=Instance.new("Part")
aE.Name="EstimatedWindup"
aE.Anchored=true
aE.CanCollide=false
aE.CanQuery=false
aE.CanTouch=false
aE.CastShadow=false
aE.Transparency=1
aE.Parent=ap
local aF=Instance.new("BoxHandleAdornment")
aF.Name="ApproximateDirection"
aF.Adornee=aE
aF.AlwaysOnTop=true
aF.ZIndex=10
aF.Color3=aA.Color or au
aF.Transparency=0.45
aF.Parent=aE
aA.Part,aA.Box=aE,aF
end
local aE=Vector3.yAxis
local aF=(aC-aB)/aD
if math.abs(aF:Dot(aE))>0.99 then aE=Vector3.xAxis end
aA.Part.Size=Vector3.new(aA.Width,aA.Height,aD)
aA.Part.CFrame=CFrame.lookAt(aB,aC,aE)
*CFrame.new(0,0,-aD/2)
aA.Box.Size=aA.Part.Size
end

local function clearCat(aA)
for aB,aC in ipairs(aA.Visuals)do destroyVisual(aC)end
table.clear(aA.Visuals)
aA.Line,aA.Ring,aA.Trail=nil,nil,nil
aA.LastPosition,aA.LastTrail=nil,nil
aA.Started,aA.Velocity,aA.Phase=nil,nil,nil
end

local function catVisual(aA,aB,aC)
local aD={Width=aC,Height=aC,Color=aB}
table.insert(aA.Visuals,aD)
return aD
end

local function drawCatRing(aA,aB)
if not aA.Ring then
aA.Ring={}
for aC=1,40 do
aA.Ring[aC]=catVisual(aA,Color3.fromRGB(255,155,45),0.22)
end
end
for aC=1,40 do
local aD=(aC-1)*math.pi*2/40
local aE=aC*math.pi*2/40
draw(aA.Ring[aC],aB+Vector3.new(math.cos(aD),0,math.sin(aD))*aA.Radius,
aB+Vector3.new(math.cos(aE),0,math.sin(aE))*aA.Radius)
end
end

local function updateCat(aA,aB,aC,aD,aE,aF)
if not aC or not aC:IsA"BasePart"or not aD or aD.Health<=0
or not aB:IsDescendantOf(workspace)then clearCat(aA);return end
local aG,aH,aI
for aJ,aK in ipairs(aE)do
local aL=aK.Animation and VXAnimNum(aK.Animation.AnimationId)
if aL and aK.IsPlaying and aK.WeightTarget>0 then
if aA.StartIds[aL]then aG=aK end
if aA.LoopIds[aL]then aH=aK end
if aA.EndIds[aL]then aI=aK end
end
end
if aI or not(aG or aH)then clearCat(aA);return end
local aJ=aH and"Moving"or"Windup"
if aA.Phase and aA.Phase~=aJ then clearCat(aA)end
aA.Phase=aJ
local aK=aC.Position

local aL=aD.HipHeight+aC.Size.Y*0.5-0.12
local function floorPoint(aM)
return aM-Vector3.new(0,aL,0)
end
local aM=aC.CFrame.LookVector*Vector3.new(1,0,1)
if aM.Magnitude<0.001 then aM=Vector3.new(0,0,-1)else aM=aM.Unit end
if not aA.Line then aA.Line=catVisual(aA,au,0.45)end
if aJ=="Windup"then
if aG.TimePosition<=aA.Windup+0.2 then
local aN=ar[aA.CacheKey]or math.max(0,aD.WalkSpeed)
local aO=math.min(ax,aN*aA.Duration)
local aP=aK+aM*aO
draw(aA.Line,floorPoint(aK),floorPoint(aP))
drawCatRing(aA,floorPoint(aP))
else
for aN,aO in ipairs(aA.Visuals)do destroyVisual(aO)end
end
return
end
local aN=os.clock()
if not aA.Started then

aA.Started=aN-math.min(aH.TimePosition,aA.Duration)
aA.LastPosition=aK
aA.LastTrail=aK
aA.LastSample=aN
aA.Trail={}
aA.SpeedSamples={}
aA.SpeedSampleTime=aN
end
local aO=aN-aA.Started
if aO>aA.Duration+0.3 then

for aP,aQ in ipairs(aA.Visuals)do destroyVisual(aQ)end
return
end
local aP=aC.AssemblyLinearVelocity*Vector3.new(1,0,1)
if aF>0 and aF<=0.2 and aA.LastPosition then
local aQ=(aK-aA.LastPosition)*Vector3.new(1,0,1)/aF
if aQ.Magnitude>0.5 then aP=aQ end
end
aA.LastPosition=aK

if aP.Magnitude>500 then
for aQ,aR in ipairs(aA.Visuals)do destroyVisual(aR)end
aA.Started=aN-aA.Duration-1
return
end
local aQ=1-math.exp(-12*math.max(aF,0))
aA.Velocity=aA.Velocity and aA.Velocity:Lerp(aP,aQ)or aP
local aR=math.max(0,aA.Duration-aO)
local aS=aK+aA.Velocity*aR
draw(aA.Line,floorPoint(aK),floorPoint(aS))
drawCatRing(aA,floorPoint(aS))

if aO>=0.2 and aO<aA.Duration-0.1 and aN-aA.SpeedSampleTime>=0.05 then
aA.SpeedSampleTime=aN
local aT=aA.Velocity.Magnitude
if aT>1 and aT<500 then
table.insert(aA.SpeedSamples,aT)
if#aA.SpeedSamples>=5 then
local L=table.clone(aA.SpeedSamples)
table.sort(L)
ar[aA.CacheKey]=L[math.ceil(#L*0.7)]
end
end
end
if aN-aA.LastSample>=0.05 and(aK-aA.LastTrail).Magnitude>=0.6 then
if#aA.Trail<80 then
local aT=catVisual(aA,Color3.fromRGB(90,205,255),0.3)
table.insert(aA.Trail,aT)
draw(aT,floorPoint(aA.LastTrail),floorPoint(aK))
end
aA.LastTrail=aK
aA.LastSample=aN
end
end

local function clearExtra(aA)
for aB,aC in ipairs(aA.Visuals)do destroyVisual(aC)end
table.clear(aA.Visuals)
aA.ChargeStart,aA.DashStart=nil,nil
aA.Accum=0
end

local function extraVisual(aA,aB,aC,aD)
local aE=aA.Visuals[aB]
if not aE then
aE={Color=au}
aA.Visuals[aB]=aE
end
aE.Width,aE.Height=aC,aD
return aE
end

local function updateExtra(aA,aB,aC,aD,aE,aF)
if not aC or not aC:IsA"BasePart"or not aD or aD.Health<=0
or not aB:IsDescendantOf(workspace)then clearExtra(aA);return end
local aG,aH,aI,aJ=false
for aK,aL in ipairs(aE)do
local aM=aL.Animation and VXAnimNum(aL.Animation.AnimationId)
if aM and aL.IsPlaying and aL.WeightTarget>0 then
if aA.Ids[aM]then aH=aL end
if aA.StartIds and aA.StartIds[aM]then aI=aL end
if aA.LoopIds and aA.LoopIds[aM]then aJ=aL end
if aA.StopIds and aA.StopIds[aM]then aG=true end
end
end
if aG or not aH or(aA.Kind=="Sixer"and aB:GetAttribute"PursuitState"=="Cancelled")then
clearExtra(aA);return
end
if aA.Kind=="Chance"and aH.TimePosition>=0.9 then
clearExtra(aA);return
end
if aA.Kind=="JohnDoe"and aH.TimePosition>=3.6 then
clearExtra(aA);return
end
if aA.Kind=="Sixer"and not aA.ChargeStart then
aA.ChargeStart=os.clock()-(aI and aI.TimePosition or aH.TimePosition)
end
aA.Accum=aA.Accum+aF
if aA.Accum<3.333333333333333E-2 then return end
aA.Accum=0
local aK=aB.PrimaryPart or aC
local aL=aK.CFrame.LookVector
local aM=aK.Position
if aA.Kind=="Chance"then
draw(extraVisual(aA,1,aA.Width,aA.Width),aM,aM+aL*aA.Range)
elseif aA.Kind=="Sixer"then

local aN=aL*Vector3.new(1,0,1)
if aN.Magnitude<0.001 then aN=Vector3.new(0,0,-1)end
aN=aN.Unit
local aO=math.clamp(os.clock()-aA.ChargeStart,aA.Hold.Min,aA.Hold.Max)
local aP=(aA.BaseSpeed+(aA.MaxSpeed-aA.BaseSpeed)
*(aO/math.max(0.001,aA.Hold.Max)))*aA.Speed
local aQ=math.clamp(aP*aA.Length,0,ax)
local aR=aB:FindFirstChild"CollisionHitbox"
local aS=aR and aR:IsA"BasePart"and aR.Size.Y/1.6
or aD.HipHeight+aC.Size.Y*0.5
local aT=aM-Vector3.new(0,aS,0)
local L=aT+aN*aQ
draw(extraVisual(aA,1,0.6*av,0.25*av),aT,L)

local M=aN:Cross(Vector3.yAxis)
draw(extraVisual(aA,2,0.2,0.2),L-M*2,L+M*2)
draw(extraVisual(aA,3,0.2,0.2),L-aN*2,L+aN*2)
elseif aA.Kind=="c00lkidd"then
local aN=aA.Duration
local aO=aL*Vector3.new(1,0,1)
if aJ then
if not aA.DashStart then
aA.DashStart=os.clock()-math.min(aJ.TimePosition,aA.Duration)
end
aN=math.max(0,aA.Duration-(os.clock()-aA.DashStart))
local aP=aK.AssemblyLinearVelocity*Vector3.new(1,0,1)
if aP.Magnitude>1 then aO=aP.Unit end
elseif aA.DashStart or aH.TimePosition>aA.Windup+0.25 then
for aP,aQ in ipairs(aA.Visuals)do destroyVisual(aQ)end
return
end
if aN<=0 then
for aP,aQ in ipairs(aA.Visuals)do destroyVisual(aQ)end
return
end
if aO.Magnitude<0.001 then aO=Vector3.new(0,0,-1)end
aO=aO.Unit
local aP=aM+aO*math.min(ax,aA.Speed*aN)

local aQ=workspace:Raycast(aM,aP-aM,aA.Raycast)
if aQ then aP=aQ.Position end
draw(extraVisual(aA,1,4,4),aM,aP)
else
local aN=aL*Vector3.new(1,0,1)
if aN.Magnitude<0.001 then aN=Vector3.new(0,0,-1)end
aN=aN.Unit

for aO=1,aA.Count do
local aP=aM+aN*(aA.Spacing*aO)
local aQ=workspace:Raycast(aP+Vector3.new(0,12,0),Vector3.new(0,-80,0),aA.Raycast)
if aQ then
aP=Vector3.new(aP.X,aQ.Position.Y+aA.Size.Y/2,aP.Z)
else
aP=aP-Vector3.new(0,aD.HipHeight+aC.Size.Y/2-aA.Size.Y/2,0)
end
draw(extraVisual(aA,aO,aA.Size.X,aA.Size.Y),
aP-aN*aA.Size.Z/2,aP+aN*aA.Size.Z/2)
end
end
end

function o.resolvedVisualizerAnimationIds(aA,aB,aC,aD)
local aE=animationIds(aB and aB.Animations and aB.Animations[aC])
if not next(aE)then aE=animationIds(aA.Animations and aA.Animations[aC])end
if not next(aE)and aD then aE[aD]=true end
return aE
end

function o.visualRaycastParams(aA)
local aB=RaycastParams.new()
aB.FilterType=Enum.RaycastFilterType.Exclude
local aC=workspace:FindFirstChild"Players"
aB.FilterDescendantsInstances=aC and{aA,aC}or{aA}
aB.RespectCanCollide=true
return aB
end

local function configureExtra(aA,aB,aC)
local aD=(aA=="JohnDoe"or aA=="JoshDoe")and"JohnDoe"or aA
if aD~="Chance"and aD~="Sixer"and aD~="JohnDoe"and aD~="c00lkidd"then return nil end
local function value(aE,aF)
local aG=aC and aC[aE]
if aG==nil then aG=aB[aE]end
if aG==nil then return aF end
return aG
end
local aE={Kind=aD,Visuals={},Accum=0}
if aD=="Chance"then
aE.Ids=o.resolvedVisualizerAnimationIds(aB,aC,"AimGun","133491532453922")
aE.StopIds={}
for aF,aG in ipairs{"GunFire","GunFail","GunExplode"}do
for aH in pairs(o.resolvedVisualizerAnimationIds(aB,aC,aG))do aE.StopIds[aH]=true end
end
aE.Width=value("ShootHitboxSize",2.5)
aE.Range=value("ShootHitboxRange",90)
elseif aD=="Sixer"then
aE.StartIds=o.resolvedVisualizerAnimationIds(aB,aC,"DemonicPursuitStart","133363345661032")
aE.Ids=table.clone(aE.StartIds)
for aF in pairs(o.resolvedVisualizerAnimationIds(aB,aC,"DemonicPursuitLoop","128414736976503"))do aE.Ids[aF]=true end
aE.StopIds=o.resolvedVisualizerAnimationIds(aB,aC,"DemonicPursuitLunge","139309647473555")
aE.Hold=value("PursuitHold",NumberRange.new(0.6,1.25))
aE.BaseSpeed=value("PursuitBaseSpeed",7)
aE.MaxSpeed=value("PursuitMaxSpeed",17)
aE.Speed=value("Speed",9)
aE.Length=value("PursuitLength",0.8)
elseif aD=="c00lkidd"then
aE.Ids=o.resolvedVisualizerAnimationIds(aB,aC,"WalkspeedOverrideStart","98456918873918")
aE.LoopIds=o.resolvedVisualizerAnimationIds(aB,aC,"WalkspeedOverrideLoop","106776364623742")
for aF in pairs(aE.LoopIds)do aE.Ids[aF]=true end
aE.StopIds={}
for aF,aG in ipairs{"WalkspeedOverrideHit","WalkspeedOverrideMiss",
"WalkspeedOverrideDuration","WalkspeedOverrideCollide"}do
for aH in pairs(o.resolvedVisualizerAnimationIds(aB,aC,aG))do aE.StopIds[aH]=true end
end
aE.Speed=value("WalkspeedOverrideSpeed",90)
aE.Duration=value("WalkspeedOverrideDuration",1.34)
aE.Windup=value("WalkspeedOverrideWindup",0.5)
aE.Raycast=o.visualRaycastParams(ap)
else
aE.Ids=o.resolvedVisualizerAnimationIds(aB,aC,"CorruptEnergy","127172483138092")
aE.Size=value("SpikeHitboxSize",Vector3.new(11,5,5))
aE.Spacing=value("DistanceBetweenSpikes",4)

aE.Count=math.clamp(math.floor(value("SpikeAmount",31)),0,64)
aE.Raycast=o.visualRaycastParams(ap)
end
return aE
end

local function removeCharacter(aA)
local aB=aq[aA]
if not aB then return end
for aC,aD in pairs(aB.Abilities)do destroyVisual(aD)end
if aB.Cat then clearCat(aB.Cat)end
if aB.Extra then clearExtra(aB.Extra)end
aq[aA]=nil
end

local function register(aA,aB,aC)
local aD=az[aB]or((aB=="Nosferatu"or aB=="Chance"or aB=="Sixer"or aB=="JohnDoe"or aB=="JoshDoe")and{})
if not aD then return end
local aE=aB=="Chance"and"Survivors"or"Killers"
local aF=al{aE,aB,"Config"}
if not aF then return end
local aG=aC~=""and al{"Skins",aE,aB,aC,"Config"}or nil
if aC~=""and not aG then return end
local aH={Name=aB,Skin=aC,Abilities={}}
if aB=="Nosferatu"then
local function number(aI,aJ)
local aK=aG and aG.Spire and aG.Spire[aI]
if aK==nil then aK=aF.Spire and aF.Spire[aI]end
return type(aK)=="number"and math.max(0,aK)or aJ
end
aH.Cat={
CacheKey=aB..":"..aC,
StartIds=o.resolvedVisualizerAnimationIds(aF,aG,"SpireStart","72186169160926"),
LoopIds=o.resolvedVisualizerAnimationIds(aF,aG,"SpireLoop","103995840833619"),
EndIds=o.resolvedVisualizerAnimationIds(aF,aG,"SpireEnd","88612618621871"),
Windup=number("Windup",0.75),Duration=number("Duration",1.25),
Radius=number("ExplosionRadius",17.5),Visuals={},
}
end
aH.Extra=configureExtra(aB,aF,aG)
for aI,aJ in pairs(aD)do
local aK=aG and aG.Animations
local aL=aF.Animations
local aM=aJ.AnimKey or aI
local aN=animationIds(aK and aK[aM])
if not next(aN)then
aN=animationIds(aL and aL[aM])
end
if not next(aN)then aN[aJ.Animation]=true end
local aO=aG and aG.Instances
local aP=aF.Instances
local aQ=(aO and aO[aJ.TemplateKey])
or(aP and aP[aJ.TemplateKey])
local aR,aS=templateSize(aQ)
local aT=(aJ.SpeedKey and((aG and aG[aJ.SpeedKey])or aF[aJ.SpeedKey]))or aJ.Speed
local L=(aJ.LifetimeKey and((aG and aG[aJ.LifetimeKey])or aF[aJ.LifetimeKey]))or aJ.Lifetime
local M=(aJ.WindupKey and((aG and aG[aJ.WindupKey])or aF[aJ.WindupKey]))or aJ.Windup
local N=aJ.DisplayDistance
if not N and type(aT)=="number"and type(L)=="number"then N=aT*L end
if type(N)=="number"then
aH.Abilities[aI]={
Ids=aN,
Width=aR and math.max(0.05,aR.X)or aw,
Height=aR and math.max(0.05,aR.Y)or aw,
Center=aS or Vector3.zero,
Windup=M,
Distance=math.clamp(N,0,ax),
}
end
end
aq[aA]=aH
end

local function scan()
local aA=workspace:FindFirstChild"Players"
local aB=aA and aA:FindFirstChild"Killers"
local aC=aA and aA:FindFirstChild"Survivors"
for aD,aE in pairs(aq)do
local aF=aD:GetAttribute"CharacterName"or aD.Name
local aG=aD:GetAttribute"SkinName"or""
if not aD.Parent or(aD.Parent~=aB and aD.Parent~=aC)
or aF~=aE.Name or aG~=aE.Skin then removeCharacter(aD)end
end
local function scanFolder(aD)
if not aD then return end
for aE,aF in ipairs(aD:GetChildren())do
if aF:IsA"Model"and not aq[aF]then
register(aF,aF:GetAttribute"CharacterName"or aF.Name,
aF:GetAttribute"SkinName"or"")
end
end
end
scanFolder(aB)
scanFolder(aC)
end

function an.SetEnabled(aA)
if ao then ao:Disconnect();ao=nil end
for aB in pairs(aq)do removeCharacter(aB)end
if ap then ap:Destroy();ap=nil end
if not aA then return end
ap=VXI("Folder")
ap.Name="ProjectileWindupPreview"
ap.Parent=workspace
as=at
local acc=0
ao=VXC(f.Heartbeat, function(dt)
acc=acc+dt
if acc<1/31 then return end
local aB=acc
acc=0
as=as+aB
if as>=at then as=0;scan()end
for aC,aD in pairs(aq)do
local aE=aC:FindFirstChildOfClass"Humanoid"
local aF=aC:FindFirstChild"HumanoidRootPart"
local aG=aE and aE:FindFirstChildOfClass"Animator"
local aH=aC:IsDescendantOf(workspace)and aE and aE.Health>0
local aI=aG and aG:GetPlayingAnimationTracks()or{}
if aD.Cat then updateCat(aD.Cat,aC,aF,aE,aI,aB)end
if aD.Extra then updateExtra(aD.Extra,aC,aF,aE,aI,aB)end
local aJ={}
if aH and aF and aF:IsA"BasePart"and aG then
for aK,aL in ipairs(aI)do
local aM=aL.Animation
local aN=aM and VXAnimNum(aM.AnimationId)
if aN and aL.IsPlaying then
for aO,aP in pairs(aD.Abilities)do


if aP.Ids[aN]and aL.TimePosition<aP.Windup then
aJ[aO]=true
end
end
end
end
end
for aK,aL in pairs(aD.Abilities)do
if aJ[aK]then
local aM=Vector3.new(aL.Center.X,aL.Center.Y,0)
local aN=aF.CFrame:PointToWorldSpace(ay+aM)
draw(aL,aN,aN+aF.CFrame.LookVector*aL.Distance)
else
destroyVisual(aL)
end
end
end
end)
end

    return {
        start = function()
            local okE, err = pcall(an.SetEnabled, true)
            if not okE then return false, tostring(err) end
            return true
        end,
        stop = function() pcall(an.SetEnabled, false) end,
    }
end)()

-- Projectile ESP + previa de golpes viram uma opcao so
do
    local lineF, windF = F.ProjectileESP, F.ProjWindup
    F.ProjWindup = nil
    F.ProjectileESP = {
        start = function()
            local ok, msg = lineF.start()
            pcall(windF.start)
            return ok, msg
        end,
        stop = function()
            pcall(lineF.stop)
            pcall(windF.stop)
        end,
    }
end

F.FovChanger = {
    start = function()
        local cam = currentCamera()
        if cam and origFov == nil then origFov = cam.FieldOfView end
        camSync()
    end,
    stop = function()
        camSync()
        local cam = currentCamera()
        if cam and origFov and near(cam.FieldOfView, setFov) then cam.FieldOfView = origFov end
        origFov, setFov = nil, nil
    end,
}

F.ZoomUnlock = {
    start = function()
        if origZoom == nil then
            local ok, z = pcall(function() return lp.CameraMaxZoomDistance end)
            if ok then origZoom = z end
        end
        camSync()
    end,
    stop = function()
        camSync()
        if origZoom then
            pcall(function()
                if near(lp.CameraMaxZoomDistance, setZoom) then lp.CameraMaxZoomDistance = origZoom end
            end)
        end
        origZoom, setZoom = nil, nil
    end,
}

----------------------------------------------------------------
-- Ligar / desligar
----------------------------------------------------------------
function Visuals.toggle(name, on)
    on = on and true or false
    local f = F[name]
    if not f then return false end
    if (S.On[name] or false) == on then
        if Visuals.onToggle then pcall(Visuals.onToggle, name, on) end
        return true
    end
    S.On[name] = on
    local failMsg
    local fn = on and f.start or f.stop
    if fn then
        local ok, r1, r2 = pcall(fn)
        if not ok then
            Visuals.err(name, r1)
            failMsg = tostring(r1)
        elseif r1 == false then
            failMsg = tostring(r2 or "indisponivel")
        end
    end
    if on and failMsg then
        S.On[name] = false
        pcall(function() if f.stop then f.stop() end end)
        Visuals.say(name .. ": " .. failMsg)
    end
    if Visuals.onToggle then pcall(Visuals.onToggle, name, S.On[name] or false) end
    return not failMsg
end

function Visuals.disableAll()
    for name in pairs(F) do
        if S.On[name] then Visuals.toggle(name, false) end
    end
end

----------------------------------------------------------------
-- Diagnostico
----------------------------------------------------------------
function Visuals.diagnose()
    local lines = {}
    local function add(s) lines[#lines + 1] = s end
    local ex = "?"
    pcall(function() ex = tostring((identifyexecutor and identifyexecutor()) or "?") end)
    add("VisionX Visuals - diagnostico")
    add("Executor: " .. ex)
    add("Drawing: " .. tostring(Drawing ~= nil))
    add("gethui: " .. tostring(type(gethui) == "function"))
    local c = getContainer()
    add("Container: " .. (c and c.Parent and c.Parent.Name or "nenhum"))
    local pf = playersFolder()
    add("workspace.Players: " .. tostring(pf ~= nil)
        .. " | Survivors: " .. tostring(pf and pf:FindFirstChild("Survivors") ~= nil)
        .. " | Killers: " .. tostring(pf and pf:FindFirstChild("Killers") ~= nil))
    local map, ing = ingameMap()
    add("Map.Ingame: " .. tostring(ing ~= nil) .. " | Map interno: " .. tostring(map ~= nil))
    local counts = { Survivor = 0, Killer = 0, Generator = 0, Item = 0, Gift = 0 }
    for _, e in pairs(entries) do counts[e.kind] = (counts[e.kind] or 0) + 1 end
    add(string.format("Alvos: survivors %d, killer %d, geradores %d, itens %d, gifts %d",
        counts.Survivor, counts.Killer, counts.Generator, counts.Item, counts.Gift))
    local itemNames = {}
    for inst, e in pairs(entries) do
        if e.kind == "Item" then
            itemNames[#itemNames + 1] = inst.Name .. (e.label and e.label.Enabled and "(rotulo)" or "(sem rotulo)")
        end
    end
    table.sort(itemNames)
    add("Itens: " .. (#itemNames > 0 and table.concat(itemNames, ", ") or "nenhum") .. " | Nome item: " .. tostring(S.ItemInfo.Name))
    local on = {}
    for k, v in pairs(S.On) do if v then on[#on + 1] = k end end
    table.sort(on)
    add("Ligados: " .. (#on > 0 and table.concat(on, ", ") or "nenhum"))
    add("Modo: " .. tostring(S.Mode) .. " | Distancia: " .. tostring(S.MaxDist))
    return table.concat(lines, "\n")
end

----------------------------------------------------------------
-- Salvar / carregar
----------------------------------------------------------------
local FILE = "VisionX_Visuals.json"
local saveQueued = false
function Visuals.save()
    if saveQueued or type(writefile) ~= "function" then return end
    saveQueued = true
    task.delay(1, function()
        saveQueued = false
        local data = {}
        for k, v in pairs(S) do
            if k ~= "On" then data[k] = v end
        end
        local ok, json = pcall(function() return HttpService2:JSONEncode(data) end)
        if ok then pcall(writefile, FILE, json) end
    end)
end
function Visuals.load()
    if type(readfile) ~= "function" or type(isfile) ~= "function" then return end
    local okf, exists = pcall(isfile, FILE)
    if not okf or not exists then return end
    local ok, data = pcall(function() return HttpService2:JSONDecode(readfile(FILE)) end)
    if not ok or type(data) ~= "table" then return end
    for k, v in pairs(data) do
        if k ~= "On" and S[k] ~= nil and type(S[k]) == type(v) then
            if type(v) == "table" then
                for kk, vv in pairs(v) do
                    if S[k][kk] ~= nil and type(S[k][kk]) == type(vv) then S[k][kk] = vv end
                end
            else
                S[k] = v
            end
        end
    end
    if not MODES[S.Mode] then S.Mode = "Outline" end
end

Visuals.load()
end
Visuals.__build()

----------------------------------------------------------------
-- ABA COMBAT (interface)
----------------------------------------------------------------
Visuals.__buildUI = function()
local S = Visuals.S
local page = newPage("Visuals", true)

local ROW_BG = Color3.fromRGB(21, 10, 43)
local LINE = Color3.fromRGB(58, 31, 107)
local OFF_TRACK = Color3.fromRGB(58, 31, 107)
local RED = Color3.fromRGB(220, 70, 110)

local mk = VXMk

local orderCounter = 0
local function nextOrder()
    orderCounter = orderCounter + 1
    return orderCounter
end

local holder = mk("Frame", {
    Name = "VisualsHolder",
    Size = UDim2.new(1, -14, 0, 0),
    Position = UDim2.fromOffset(4, 4),
    AutomaticSize = Enum.AutomaticSize.Y,
    BackgroundTransparency = 1,
    ZIndex = 44,
}, page)
mk("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 8) }, holder)

----------------------------------------------------------------
-- Barra superior: mensagem + diagnostico + desligar tudo
----------------------------------------------------------------
local strip = mk("Frame", {
    Size = UDim2.new(1, 0, 0, 34), BackgroundColor3 = CARD_BG,
    LayoutOrder = nextOrder(), ZIndex = 44,
}, holder)
homeCorner(strip, 12)
homeStroke(strip, HOME_COLORS.Purple, 1.1, 0.45)

local msgLabel = mk("TextLabel", {
    Size = UDim2.new(1, -196, 1, 0), Position = UDim2.fromOffset(12, 0),
    FontFace = VXFont.Medium, TextSize = 11, TextColor3 = HOME_MUTED,
    TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
    Text = "Visuals pronto. Ative um recurso abaixo.", ZIndex = 46,
}, strip)

local diagBtn = mk("TextButton", {
    Size = UDim2.fromOffset(84, 22), Position = UDim2.new(1, -184, 0.5, -11),
    BackgroundColor3 = HOME_COLORS.PanelSoft, FontFace = VXFont.Bold,
    Text = "Diagnostico", TextSize = 10, TextColor3 = HOME_COLORS.White, ZIndex = 46,
}, strip)
homeCorner(diagBtn, 11)

local offBtn = mk("TextButton", {
    Size = UDim2.fromOffset(90, 22), Position = UDim2.new(1, -96, 0.5, -11),
    BackgroundColor3 = RED, FontFace = VXFont.Bold,
    Text = "Desligar tudo", TextSize = 10, TextColor3 = HOME_COLORS.White, ZIndex = 46,
}, strip)
homeCorner(offBtn, 11)
VXStrip(strip, msgLabel, diagBtn, offBtn, { muted = HOME_MUTED, bright = HOME_COLORS.PurpleBright, red = RED })

local diagBox = mk("TextLabel", {
    Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
    BackgroundColor3 = ROW_BG, BackgroundTransparency = 0, Font = Enum.Font.Code,
    TextSize = 10, TextColor3 = HOME_COLORS.White, TextWrapped = true,
    TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top,
    Visible = false, LayoutOrder = nextOrder(), ZIndex = 45, Text = "",
}, holder)
homeCorner(diagBox, 10)
mk("UIPadding", {
    PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10),
    PaddingTop = UDim.new(0, 8), PaddingBottom = UDim.new(0, 8),
}, diagBox)

local cols = mk("Frame", {
    Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
    BackgroundTransparency = 1, LayoutOrder = nextOrder(), ZIndex = 44,
}, holder)
mk("UIListLayout", {
    FillDirection = Enum.FillDirection.Horizontal, SortOrder = Enum.SortOrder.LayoutOrder,
    Padding = UDim.new(0, 8), VerticalAlignment = Enum.VerticalAlignment.Top,
}, cols)

local function newColumn(order)
    local col = mk("Frame", {
        Size = UDim2.new(0.5, -4, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1, LayoutOrder = order, ZIndex = 44,
    }, cols)
    mk("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 8) }, col)
    return col
end
local colL = newColumn(1)
local colR = newColumn(2)

local function groupLabel(col, text)
    mk("TextLabel", {
        Size = UDim2.new(1, 0, 0, 16), FontFace = VXFont.Bold, Text = text, TextSize = 10,
        TextColor3 = HOME_COLORS.PurpleBright, TextXAlignment = Enum.TextXAlignment.Left,
        LayoutOrder = nextOrder(), ZIndex = 45,
    }, col)
end

----------------------------------------------------------------
-- Componentes
----------------------------------------------------------------
local uiSet = {}        -- nome do recurso -> funcao que atualiza o interruptor
local cardList = {}     -- para atualizar os selos ON/OFF

local kit = VXKit({
    S = S, uiSet = uiSet, multi = false, renderers = nil,
    nextOrder = nextOrder, cardList = cardList, page = page, msgLabel = msgLabel,
    input = UserInputService, corner = homeCorner, stroke = homeStroke, tween = homeTween,
    colors = HOME_COLORS, muted = HOME_MUTED, card = CARD_BG, row = ROW_BG, line = LINE, track = OFF_TRACK,
    save = function() Visuals.save() end,
    toggle = function(name, on) Visuals.toggle(name, on) end,
})
local newCard, refreshBadges = kit.newCard, kit.refreshBadges
local newRow, rowLabel, makeSwitch, rowButton = kit.newRow, kit.rowLabel, kit.makeSwitch, kit.rowButton
local addFeature, addSetting, addCycle = kit.addFeature, kit.addSetting, kit.addCycle
local addSlider, addChips = kit.addSlider, kit.addChips






-- interruptor de um recurso do motor

-- interruptor de uma opcao booleana

-- troca de valor tocando (cicla pelas opcoes)

-- slider (arrastar com dedo ou mouse)
local activeSlider
VXC(UserInputService.InputChanged, function(input)
    if activeSlider and (input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch) then
        activeSlider(input.Position.X, input.Position.Y)
    end
end)


-- varias opcoes marcaveis (Silent Aim)


----------------------------------------------------------------
-- Seletor de cor (janela pequena no meio do menu)
----------------------------------------------------------------
local function toHex(c) return string.format("#%02X%02X%02X", c[1], c[2], c[3]) end

local function hslToRgb(h, sat, l)
    local function f(n)
        local k = (n + h * 12) % 12
        local a = sat * math.min(l, 1 - l)
        return l - a * math.max(-1, math.min(k - 3, math.min(9 - k, 1)))
    end
    return f(0), f(8), f(4)
end

local function rgbToHsl(r, g, b)
    r, g, b = r / 255, g / 255, b / 255
    local mx, mn = math.max(r, g, b), math.min(r, g, b)
    local l = (mx + mn) / 2
    local h, sat = 0, 0
    if mx ~= mn then
        local d = mx - mn
        sat = l > 0.5 and d / (2 - mx - mn) or d / (mx + mn)
        if mx == r then h = (g - b) / d + (g < b and 6 or 0)
        elseif mx == g then h = (b - r) / d + 2
        else h = (r - g) / d + 4 end
        h = h / 6
    end
    return h, sat, l
end

local picker
local function buildPicker()
    local PW, PH = 130, 130
    local overlay = mk("TextButton", {
        Name = "VisionXColorPicker", Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.fromRGB(0, 0, 0),
        BackgroundTransparency = 0.45, ZIndex = 90, Visible = false, Active = true,
    }, homeWindow)
    local panel = mk("Frame", {
        Size = UDim2.fromOffset(252, 228), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
        BackgroundColor3 = CARD_BG, ZIndex = 91,
    }, overlay)
    homeCorner(panel, 14)
    homeStroke(panel, HOME_COLORS.Purple, 1.5, 0.1)
    -- bloqueia o clique para nao fechar ao tocar no painel
    mk("TextButton", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ZIndex = 91 }, panel)
    local title = mk("TextLabel", {
        Size = UDim2.new(1, -28, 0, 22), Position = UDim2.fromOffset(14, 10), FontFace = VXFont.Bold,
        Text = "Escolher cor", TextSize = 13, TextColor3 = HOME_COLORS.White,
        TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 93,
    }, panel)

    -- tabela de cores: matiz (horizontal) x saturacao (vertical)
    local plane = mk("Frame", {
        Size = UDim2.fromOffset(PW + 40, PH), Position = UDim2.fromOffset(14, 42),
        BackgroundColor3 = Color3.fromRGB(255, 255, 255), ClipsDescendants = true, ZIndex = 92,
    }, panel)
    homeCorner(plane, 8)
    plane:SetAttribute("VXKeepColor", true)
    local pw = PW + 40
    local keys = {}
    for i = 0, 6 do keys[#keys + 1] = ColorSequenceKeypoint.new(i / 6, Color3.fromHSV(i / 6 % 1 + (i == 6 and 0 or 0), 1, 1)) end
    keys[#keys] = ColorSequenceKeypoint.new(1, Color3.fromHSV(0, 1, 1))
    mk("UIGradient", { Color = ColorSequence.new(keys) }, plane)
    local gray = mk("Frame", {
        Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.fromRGB(128, 128, 128), ZIndex = 93,
    }, plane)
    mk("UIGradient", { Rotation = 90, Transparency = NumberSequence.new(1, 0) }, gray)
    local planeHit = mk("TextButton", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ZIndex = 96 }, plane)
    local ball = mk("Frame", {
        Size = UDim2.fromOffset(14, 14), AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundTransparency = 1, ZIndex = 95,
    }, plane)
    homeCorner(ball, 7)
    homeStroke(ball, Color3.fromRGB(255, 255, 255), 2, 0)

    -- barra de brilho: branco -> cor -> preto
    local bar = mk("Frame", {
        Size = UDim2.fromOffset(20, PH), Position = UDim2.fromOffset(14 + pw + 10, 42),
        BackgroundColor3 = Color3.fromRGB(255, 255, 255), ZIndex = 92,
    }, panel)
    homeCorner(bar, 6)
    bar:SetAttribute("VXKeepColor", true)
    local barGrad = mk("UIGradient", { Rotation = 90 }, bar)
    local barHit = mk("TextButton", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ZIndex = 96 }, bar)
    local knob = mk("Frame", {
        Size = UDim2.new(1, 6, 0, 5), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0, 0),
        BackgroundColor3 = Color3.fromRGB(255, 255, 255), ZIndex = 95,
    }, bar)
    homeCorner(knob, 2)
    homeStroke(knob, Color3.fromRGB(20, 10, 40), 1.5, 0)

    local swatch = mk("Frame", {
        Size = UDim2.fromOffset(44, 30), Position = UDim2.fromOffset(14, 182), BackgroundColor3 = Color3.fromRGB(255, 255, 255), ZIndex = 92,
    }, panel)
    homeCorner(swatch, 8)
    swatch:SetAttribute("VXKeepColor", true)
    homeStroke(swatch, HOME_COLORS.PurpleDark, 1, 0)
    local hexLabel = mk("TextLabel", {
        Size = UDim2.fromOffset(80, 30), Position = UDim2.fromOffset(66, 182), Font = Enum.Font.Code,
        Text = "#FFFFFF", TextSize = 13, TextColor3 = HOME_COLORS.White, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 93,
    }, panel)
    local okBtn = mk("TextButton", {
        Size = UDim2.fromOffset(74, 30), Position = UDim2.fromOffset(252 - 14 - 74, 182),
        BackgroundColor3 = HOME_COLORS.Purple, FontFace = VXFont.Bold, Text = "OK",
        TextSize = 12, TextColor3 = HOME_COLORS.White, ZIndex = 93,
    }, panel)
    homeCorner(okBtn, 8)

    local P = { key = nil, h = 0, s = 1, l = 0.5, onChange = nil }

    local function refresh(apply)
        local r, g, b = hslToRgb(P.h, P.s, P.l)
        local c = { math.floor(r * 255 + 0.5), math.floor(g * 255 + 0.5), math.floor(b * 255 + 0.5) }
        local col = Color3.fromRGB(c[1], c[2], c[3])
        ball.Position = UDim2.new(P.h, 0, 1 - P.s, 0)
        ball.BackgroundColor3 = col
        ball.BackgroundTransparency = 0
        knob.Position = UDim2.new(0.5, 0, 1 - P.l, 0)
        local pr, pg, pb = hslToRgb(P.h, P.s, 0.5)
        barGrad.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
            ColorSequenceKeypoint.new(0.5, Color3.fromRGB(pr * 255, pg * 255, pb * 255)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 0)),
        })
        swatch.BackgroundColor3 = col
        hexLabel.Text = toHex(c)
        if apply and P.key then
            S[P.key] = c
            if P.onChange then P.onChange(c) end
        end
    end

    local function setPlane(x, y)
        local sz, pos = plane.AbsoluteSize, plane.AbsolutePosition
        if sz.X <= 0 or sz.Y <= 0 then return end
        P.h = math.clamp((x - pos.X) / sz.X, 0, 1)
        P.s = 1 - math.clamp((y - pos.Y) / sz.Y, 0, 1)
        refresh(true)
    end
    local function setBar(_, y)
        local sz, pos = bar.AbsoluteSize, bar.AbsolutePosition
        if sz.Y <= 0 then return end
        P.l = 1 - math.clamp((y - pos.Y) / sz.Y, 0, 1)
        refresh(true)
    end
    local function bind(hit, fn)
        hit.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1
                or input.UserInputType == Enum.UserInputType.Touch then
                activeSlider = fn
                page.ScrollingEnabled = false
                fn(input.Position.X, input.Position.Y)
                input.Changed:Connect(function()
                    if input.UserInputState == Enum.UserInputState.End then
                        if activeSlider == fn then activeSlider = nil end
                        page.ScrollingEnabled = true
                        Visuals.save()
                    end
                end)
            end
        end)
    end
    bind(planeHit, setPlane)
    bind(barHit, setBar)

    local function close()
        overlay.Visible = false
        activeSlider = nil
        page.ScrollingEnabled = true
        Visuals.save()
    end
    okBtn.MouseButton1Click:Connect(close)
    overlay.MouseButton1Click:Connect(close)

    function P.open(key, name, onChange)
        P.key, P.onChange = key, nil
        local c = S[key] or { 255, 255, 255 }
        P.h, P.s, P.l = rgbToHsl(c[1], c[2], c[3])
        title.Text = "Cor: " .. name
        refresh(false)
        P.onChange = onChange
        overlay.Visible = true
    end
    return P
end

local function addColor(body, label, key)
    local row = newRow(body, 36)
    rowLabel(row, label, nil, 112)
    local btn = mk("TextButton", {
        Size = UDim2.fromOffset(104, 24), AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, 0, 0.5, 0), BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        FontFace = VXFont.Bold, TextSize = 10, ZIndex = 48,
    }, row)
    homeCorner(btn, 8)
    homeStroke(btn, HOME_COLORS.White, 1, 0.55)
    btn:SetAttribute("VXKeepColor", true) -- cor escolhida nao muda com o tema (roxo virava vermelho)
    local function render()
        local c = S[key]
        btn.BackgroundColor3 = Color3.fromRGB(c[1], c[2], c[3])
        btn.Text = toHex(c)
        local lum = (c[1] * 0.299 + c[2] * 0.587 + c[3] * 0.114)
        btn.TextColor3 = lum > 140 and Color3.fromRGB(20, 10, 40) or Color3.fromRGB(255, 255, 255)
    end
    render()
    VXRefresh[#VXRefresh + 1] = render
    btn.MouseButton1Click:Connect(function()
        picker = picker or buildPicker()
        picker.open(key, label, render)
    end)
end

-- apelido legivel -> chave real (chips de informacao)
local function proxy(tbl, map)
    return setmetatable({}, {
        __index = function(_, name) return tbl[map[name]] end,
        __newindex = function(_, name, v) tbl[map[name]] = v end,
    })
end

local function caption(body, text)
    mk("TextLabel", {
        Size = UDim2.new(1, 0, 0, 18), FontFace = VXFont.Bold, Text = text, TextSize = 9,
        TextColor3 = HOME_COLORS.PurpleBright, TextXAlignment = Enum.TextXAlignment.Left,
        LayoutOrder = nextOrder(), ZIndex = 47,
    }, body)
end

----------------------------------------------------------------
-- Cartoes
----------------------------------------------------------------
local PLAYER_INFO = { "Nome", "Personagem", "Vida", "Stamina", "Distancia" }
local PLAYER_MAP = { Nome = "Name", Personagem = "Char", Vida = "Health", Stamina = "Stamina", Distancia = "Dist" }

do
    local b = newCard(colL, "ESP Survivors", { "SurvESP" }, true)
    addFeature(b, "ESP Survivors", "SurvESP", "Liga so o contorno")
    caption(b, "MOSTRAR NO ESP (OPCIONAL)")
    addChips(b, PLAYER_INFO, proxy(S.SurvInfo, PLAYER_MAP))
end

do
    local b = newCard(colL, "ESP Killer", { "KillESP" }, true)
    addFeature(b, "ESP Killer", "KillESP", "Liga so o contorno")
    caption(b, "MOSTRAR NO ESP (OPCIONAL)")
    addChips(b, PLAYER_INFO, proxy(S.KillInfo, PLAYER_MAP))
end

do
    local b = newCard(colL, "Projectile ESP", { "ProjectileESP" }, true)
    addFeature(b, "Projectile ESP", "ProjectileESP", "Linha dos tiros + previa dos golpes do killer")
    addSlider(b, "Duracao da linha", "ProjLife", 1, 10, 0.5, "s")
end

do
    local b = newCard(colL, "Tracers", { "Tracers" }, false)
    addFeature(b, "Tracers", "Tracers", "Linha ate survivors e killer")
end

do
    local b = newCard(colR, "ESP Geradores", { "GenESP" }, true)
    addFeature(b, "ESP Geradores", "GenESP", "Liga so o contorno")
    caption(b, "MOSTRAR NO ESP (OPCIONAL)")
    addChips(b, { "Progresso", "Minigame", "Status", "Distancia" },
        proxy(S.GenInfo, { Progresso = "Progress", Minigame = "Puzzle", Status = "Status", Distancia = "Dist" }))
end

do
    local b = newCard(colR, "ESP Itens", { "ItemESP" }, true)
    addFeature(b, "ESP Itens", "ItemESP", "Liga so o contorno")
    caption(b, "ITENS QUE APARECEM")
    addChips(b, { "Medkit", "Cola", "Slateskin", "Ghostburger", "Gear", "Fruits" }, proxy(S.ItemShow,
        { Medkit = "Medkit", Cola = "BloxyCola", Slateskin = "SlateskinPotion", Ghostburger = "Ghostburger",
          Gear = "Gear", Fruits = "Fruit" }))
    caption(b, "MOSTRAR NO ESP (OPCIONAL)")
    addChips(b, { "Nome", "Distancia" }, proxy(S.ItemInfo, { Nome = "Name", Distancia = "Dist" }))
end

do
    local b = newCard(colR, "ESP Gifts", { "GiftESP" }, true)
    addFeature(b, "ESP Gifts", "GiftESP", "Presentes de Natal | Credit: Lzzsnz")
    caption(b, "MOSTRAR NO ESP (OPCIONAL)")
    addChips(b, { "Nome", "Distancia" }, proxy(S.GiftInfo, { Nome = "Name", Distancia = "Dist" }))
end

do
    local b = newCard(colR, "ESP Minions", { "MinionESP" }, true)
    addFeature(b, "ESP Minions", "MinionESP", "Pizza, Zombies e capangas dos killers")
    caption(b, "MOSTRAR NO ESP (OPCIONAL)")
    addChips(b, { "Nome", "Vida", "Distancia" }, proxy(S.MinionInfo, { Nome = "Name", Vida = "Health", Distancia = "Dist" }))
end

do
    local b = newCard(colR, "ESP Objetos", { "ObjectESP" }, true)
    addFeature(b, "ESP Objetos", "ObjectESP", "Sentry, traps, rituais, sombras e trail")
    caption(b, "OBJETOS QUE APARECEM")
    addChips(b, { "Sentry", "Traps Taph", "Traps Azure", "Rituais", "Graffiti", "Sombras", "Trail" }, proxy(S.ObjShow,
        { Sentry = "Sentry", ["Traps Taph"] = "Taph", ["Traps Azure"] = "Azure", Rituais = "Ritual",
          Graffiti = "Graffiti", Sombras = "Shadow", Trail = "Trail" }))
    caption(b, "MOSTRAR NO ESP (OPCIONAL)")
    addChips(b, { "Nome", "Distancia" }, proxy(S.ObjInfo, { Nome = "Name", Distancia = "Dist" }))
end

do
    local b = newCard(colR, "Estilo e cores", { }, false)
    addCycle(b, "Modo", "Mode", { "Outline", "Chams", "Box", "Cantos" })
    addColor(b, "Survivors", "ColSurv")
    addColor(b, "Killer", "ColKill")
    addColor(b, "FakeNoli", "ColFakeNoli")
    addColor(b, "Geradores", "ColGen")
    addColor(b, "Geradores prontos", "ColGenDone")
    addColor(b, "Geradores falsos", "ColGenFake")
    addColor(b, "Itens", "ColItem")
    addColor(b, "Gifts", "ColGift")
    addColor(b, "Minions", "ColMinion")
    addColor(b, "Objetos", "ColObj")
    addColor(b, "Projeteis", "ProjCol")
    addSlider(b, "Distancia maxima (1000 = sem limite)", "MaxDist", 50, 1000, 10, "")
    addSlider(b, "Transparencia (Chams)", "FillTrans", 0, 1, 0.05, "")
    addSlider(b, "Espessura", "Thick", 1, 4, 0.5, "")
end

do
    local b = newCard(colR, "Mundo", { "Fullbright", "NoFog", "NoShadows" }, false)
    addFeature(b, "Fullbright", "Fullbright", "Sem escuridao")
    addFeature(b, "No Fog", "NoFog", "Remove neblina")
    addFeature(b, "Sem sombras", "NoShadows", "Mais FPS")
end

do
    local b = newCard(colL, "FPS Boost", { "FpsBoost" }, true)
    addFeature(b, "FPS Boost", "FpsBoost", "Mesmo botao do menu rapido")
    caption(b, "O QUE REDUZIR (reaplica sozinho)")
    local FMAP = { Materiais = "mats", Texturas = "tex", Sombras = "shadows", Particulas = "parts",
        PosProc = "post", Agua = "water", Qualidade = "qual", Luzes = "lights", Ceu = "sky", ["Modo Batata"] = "potato" }
    local fpsProxy = setmetatable({}, {
        __index = function(_, n) return FpsBoost.cfg[FMAP[n]] end,
        __newindex = function(_, n, v)
            FpsBoost.cfg[FMAP[n]] = v
            task.defer(function() pcall(FpsBoost.reapply) end)
        end,
    })
    addChips(b, { "Materiais", "Texturas", "Sombras", "Particulas", "PosProc", "Agua", "Qualidade", "Luzes", "Ceu", "Modo Batata" }, fpsProxy)
    local st = mk("TextLabel", {
        Size = UDim2.new(1, 0, 0, 18), FontFace = VXFont.Regular, Text = "", TextSize = 9,
        TextColor3 = HOME_MUTED, TextXAlignment = Enum.TextXAlignment.Left,
        LayoutOrder = nextOrder(), ZIndex = 47,
    }, b)
    task.spawn(function()
        while st.Parent do
            st.Text = "Status: " .. FpsBoost.status()
            task.wait(1)
        end
    end)
end

do
    local b = newCard(colL, "Camera", { "FovChanger", "ZoomUnlock" }, false)
    addFeature(b, "Campo de visao", "FovChanger", "Trava o FOV no valor abaixo")
    addSlider(b, "FOV", "Fov", 50, 120, 1, "")
    addFeature(b, "Zoom maximo", "ZoomUnlock", "Afasta mais a camera")
    addSlider(b, "Distancia do zoom", "Zoom", 20, 1000, 10, "")
end

----------------------------------------------------------------
-- Ligacoes com o motor
----------------------------------------------------------------
Visuals.onToggle = function(name, on)
    local setVisual = uiSet[name]
    if setVisual then setVisual(on) end
    refreshBadges()
end

Visuals.onMsg = function(msg)
    msgLabel.Text = tostring(msg)
    msgLabel.TextColor3 = HOME_COLORS.PurpleBright
end

offBtn.MouseButton1Click:Connect(function()
    Visuals.disableAll()
    msgLabel.Text = "Tudo desligado."
    msgLabel.TextColor3 = HOME_MUTED
end)

diagBtn.MouseButton1Click:Connect(function()
    diagBox.Visible = not diagBox.Visible
    if diagBox.Visible then
        local ok, text = pcall(Visuals.diagnose)
        text = ok and text or ("erro no diagnostico: " .. tostring(text))
        diagBox.Text = text
        if type(setclipboard) == "function" then
            pcall(setclipboard, text)
            msgLabel.Text = "Diagnostico copiado para a area de transferencia."
        end
    end
end)

refreshBadges()
end
Visuals.__buildUI()

----------------------------------------------------------------
-- VISIONX SURVIVOR - nucleo (registro de modulos, ligar/desligar, salvar)
-- Cada sub-aba e um "modulo" (sv_*.lua) que se registra aqui.
----------------------------------------------------------------
Survivor = {}
Survivor.__mods = {}     -- funcoes dos modulos (preenchido pelos arquivos sv_*.lua)
Survivor.__names = {}
Survivor.__build = function()
local HttpService2 = game:GetService("HttpService")

local S = { On = {} }
local F = {}
local specs = {}
local diags = {}
Survivor.S, Survivor.F, Survivor.specs = S, F, specs
Survivor.ModErrors = {}

----------------------------------------------------------------
-- Mensagens
----------------------------------------------------------------
local lastWarn = {}
function Survivor.say(msg)
    if Survivor.onMsg then pcall(Survivor.onMsg, msg) end
end
function Survivor.err(name, e)
    local now = os.clock()
    if (lastWarn[name] or 0) + 5 < now then
        lastWarn[name] = now
        warn("[VisionX Survivor] " .. tostring(name) .. ": " .. tostring(e))
    end
end

----------------------------------------------------------------
-- Registro de modulo: { S = padroes, F = recursos, spec = tela, diagnose = fn }
----------------------------------------------------------------
function Survivor.register(mod)
    for k, v in pairs(mod.S or {}) do
        if S[k] ~= nil then
            warn("[VisionX Survivor] chave de configuracao repetida: " .. tostring(k))
        else
            S[k] = v
        end
    end
    for k, f in pairs(mod.F or {}) do
        if F[k] then
            warn("[VisionX Survivor] recurso repetido: " .. tostring(k))
        else
            F[k] = f
        end
    end
    if mod.spec then specs[#specs + 1] = mod.spec end
    if mod.diagnose then diags[#diags + 1] = mod.diagnose end
end

----------------------------------------------------------------
-- Ligar / desligar (cada recurso isolado por pcall)
----------------------------------------------------------------
function Survivor.toggle(name, on)
    on = on and true or false
    local f = F[name]
    if not f then return false end
    if (S.On[name] or false) == on then
        if Survivor.onToggle then pcall(Survivor.onToggle, name, on) end
        return true
    end
    S.On[name] = on
    local failMsg
    local fn = on and f.start or f.stop
    if fn then
        local ok, r1, r2 = pcall(fn)
        if not ok then
            Survivor.err(name, r1)
            failMsg = tostring(r1)
        elseif r1 == false then
            failMsg = tostring(r2 or "indisponivel")
        end
    end
    if on and failMsg then
        S.On[name] = false
        pcall(function() if f.stop then f.stop() end end)
        Survivor.say(name .. ": " .. failMsg)
    end
    if Survivor.onToggle then pcall(Survivor.onToggle, name, S.On[name] or false) end
    return not failMsg
end

function Survivor.disableAll()
    for name in pairs(F) do
        if S.On[name] then Survivor.toggle(name, false) end
    end
end

----------------------------------------------------------------
-- Diagnostico
----------------------------------------------------------------
function Survivor.diagnose()
    local lines = { "VisionX Survivor - diagnostico" }
    local ex = "?"
    pcall(function() ex = tostring((identifyexecutor and identifyexecutor()) or "?") end)
    lines[#lines + 1] = "Executor: " .. ex
    lines[#lines + 1] = "hookfunction: " .. tostring(type(hookfunction) == "function")
    local on = {}
    for k, v in pairs(S.On) do if v then on[#on + 1] = k end end
    table.sort(on)
    lines[#lines + 1] = "Ligados: " .. (#on > 0 and table.concat(on, ", ") or "nenhum")
    for name, e in pairs(Survivor.ModErrors) do
        lines[#lines + 1] = "MODULO COM ERRO [" .. name .. "]: " .. tostring(e)
    end
    for _, d in ipairs(diags) do
        local ok, t = pcall(d)
        lines[#lines + 1] = ok and tostring(t) or ("erro no diagnostico: " .. tostring(t))
    end
    return table.concat(lines, "\n")
end

----------------------------------------------------------------
-- Salvar / carregar (nunca liga recursos sozinho)
----------------------------------------------------------------
local FILE = "VisionX_Survivor.json"
local saveQueued = false
function Survivor.save()
    if saveQueued or type(writefile) ~= "function" then return end
    saveQueued = true
    task.delay(1, function()
        saveQueued = false
        local data = {}
        for k, v in pairs(S) do
            local t = type(v)
            if k ~= "On" and (t == "number" or t == "string" or t == "boolean" or t == "table") then
                data[k] = v
            end
        end
        local ok, json = pcall(function() return HttpService2:JSONEncode(data) end)
        if ok then pcall(writefile, FILE, json) end
    end)
end

function Survivor.load()
    if type(readfile) ~= "function" or type(isfile) ~= "function" then return end
    local okf, exists = pcall(isfile, FILE)
    if not okf or not exists then return end
    local ok, data = pcall(function() return HttpService2:JSONDecode(readfile(FILE)) end)
    if not ok or type(data) ~= "table" then return end
    for k, v in pairs(data) do
        if k ~= "On" and S[k] ~= nil and type(S[k]) == type(v) then
            if type(v) == "table" then
                for kk, vv in pairs(v) do
                    if type(S[k][kk]) == type(vv) then S[k][kk] = vv end
                end
            else
                S[k] = v
            end
        end
    end
end

----------------------------------------------------------------
-- Inicializa todos os modulos (um com erro nao derruba os outros)
----------------------------------------------------------------
function Survivor.init()
    if Survivor.__inited then return end
    Survivor.__inited = true
    for i, fn in ipairs(Survivor.__mods) do
        local name = Survivor.__names[i] or ("modulo" .. i)
        local ok, e = pcall(fn, Survivor)
        if not ok then
            Survivor.ModErrors[name] = e
            warn("[VisionX Survivor] modulo " .. name .. " falhou ao carregar: " .. tostring(e))
            specs[#specs + 1] = {
                tab = name,
                cards = { { title = "Modulo indisponivel", col = 1, items = {
                    { t = "caption", text = "Falhou ao carregar: " .. tostring(e):sub(1, 90) },
                } } },
            }
        end
    end
    Survivor.load()
end

end
Survivor.__build()

Survivor.__names[#Survivor.__names + 1] = "Stamina"
Survivor.__mods[#Survivor.__mods + 1] = function(SV)
    local lp = Players.LocalPlayer
    local RS = game:GetService("ReplicatedStorage")
    local CoreGui = game:GetService("CoreGui")

    local Spr            -- modulo Sprinting do jogo
    local orig = {}      -- stats originais
    local origChar       -- personagem do qual salvamos
    local STATS = { "MaxStamina", "MinStamina", "StaminaGain", "StaminaLoss", "SprintSpeed" }
    local KEYS = { max = "MaxStamina", min = "MinStamina", gain = "StaminaGain", loss = "StaminaLoss", spd = "SprintSpeed", base = "BaseSpeed" }
    local ORDER = { "max", "min", "gain", "loss", "spd", "base" }
    local LABELS = { max = "Max", min = "Min", gain = "Ganho", loss = "Perda", spd = "Sprint", base = "Base" }
    local DEF = {
        sv = { max = 100, min = 0, gain = 20, loss = 10, spd = 26, base = 12 },
        kl = { max = 110, min = 0, gain = 21, loss = 9.5, spd = 28, base = 9 },
    }
    local RANGE = {
        max = { 0, 300, 5 }, min = { 0, 100, 1 }, gain = { 0, 100, 1 },
        loss = { 0, 50, 0.5 }, spd = { 10, 60, 1 }, base = { 4, 40, 1 },
    }

    local S0 = {
        stam_sv_boost = 0, stam_kl_boost = 0,
        stam_manage_pct = 10, stam_legit_pos = false,
        stam_lv_scale = 100, stam_lv_op = 90, stam_lv_hide = false, stam_lv_time = true,
    }
    for _, side in ipairs({ "sv", "kl" }) do
        for _, k in ipairs(ORDER) do
            S0["stam_" .. side .. "_" .. k] = DEF[side][k]
            S0["stam_" .. side .. "_" .. k .. "_on"] = false
        end
    end

    local function lookup()
        local sys = RS:FindFirstChild("Systems")
        local ch = sys and sys:FindFirstChild("Character")
        local gm = ch and ch:FindFirstChild("Game")
        local m = gm and gm:FindFirstChild("Sprinting")
        if not m then return nil end
        local ok, r = pcall(require, m)
        if ok and type(r) == "table" then return r end
        return nil
    end
    local function getSpr()
        if not Spr then Spr = lookup() end
        return Spr
    end

    -- Valores originais sao gravados SO na primeira vez que o recurso mexe numa stat
    -- (antes eram regravados no respawn, ja com o valor alterado, e o "desligar" nao voltava mais).
    local rec, recD = {}, {}
    local function saveOrig() end
    local function applyStat(n, v)
        local sp = getSpr()
        if not sp then return end
        pcall(function()
            if rec[n] == nil then
                rec[n] = sp[n]
                if rec[n] == nil then rec[n] = false end
                if type(sp.DefaultConfig) == "table" then
                    recD[n] = sp.DefaultConfig[n]
                    if recD[n] == nil then recD[n] = false end
                end
            end
            if type(sp.DefaultConfig) == "table" then sp.DefaultConfig[n] = v end
            sp[n] = v
        end)
    end
    local function restoreStat(n)
        local sp = getSpr()
        if not sp or rec[n] == nil then return end
        pcall(function()
            local o = rec[n]
            if o == false then o = nil end
            sp[n] = o
            if type(sp.DefaultConfig) == "table" and recD[n] ~= nil then
                local d = recD[n]
                if d == false then d = nil end
                sp.DefaultConfig[n] = d
            end
        end)
        rec[n] = nil
        recD[n] = nil
    end
    local function forceStopSprint()
        local sp = getSpr()
        if not sp then return end
        pcall(function()
            sp.IsSprinting = false
            if sp.__sprintedEvent then sp.__sprintedEvent:Fire(false) end
        end)
    end
    local function team(char)
        local p = char and char.Parent
        return p and p.Name or ""
    end
    local function needSave() origChar = lp.Character end

    ------------------------------------------------------------------
    -- Stats (Survivor/Killer)
    ------------------------------------------------------------------
    local statsConn, statsT = nil, 0
    local baseOrig, baseChar, baseApplied = nil, nil, false

    local function restoreAllStats()
        for _, n in ipairs(STATS) do restoreStat(n) end
        local ch = lp.Character
        local hum = ch and ch:FindFirstChildOfClass("Humanoid")
        if hum and baseApplied and baseOrig and baseChar == ch then
            pcall(function() hum:SetAttribute("BaseSpeed", baseOrig) end)
        end
        baseApplied = false
    end

    local function updateStats()
        local sp = getSpr()
        local ch = lp.Character
        if not sp or not ch then return end
        needSave()
        local t = team(ch)
        local side = (t == "Survivors" and "sv") or (t == "Killers" and "kl") or nil
        if not side then
            for _, n in ipairs(STATS) do restoreStat(n) end
            return
        end
        local S = SV.S
        for _, k in ipairs(ORDER) do
            local on = S["stam_" .. side .. "_" .. k .. "_on"]
            local name = KEYS[k]
            if k ~= "base" then
                if on then applyStat(name, tonumber(S["stam_" .. side .. "_" .. k])) else restoreStat(name) end
            end
        end
        local hum = ch:FindFirstChildOfClass("Humanoid")
        if hum then
            if baseChar ~= ch then
                baseChar = ch
                baseOrig = nil
                baseApplied = false
            end
            if baseOrig == nil then baseOrig = tonumber(hum:GetAttribute("BaseSpeed")) end
            if baseOrig and S["stam_" .. side .. "_base_on"] then
                pcall(function() hum:SetAttribute("BaseSpeed", tonumber(S["stam_" .. side .. "_base"]) or baseOrig) end)
                baseApplied = true
            elseif baseApplied then
                if baseOrig then pcall(function() hum:SetAttribute("BaseSpeed", baseOrig) end) end
                baseApplied = false
            end
        end
    end

    ------------------------------------------------------------------
    -- Infinite stamina
    ------------------------------------------------------------------
    local infConn, infT = nil, 0
    local infWasOn = false

    ------------------------------------------------------------------
    -- Stamina management
    ------------------------------------------------------------------
    local manConn, manT = nil, 0

    -- Speed boost
    local boostConn, boostT = nil, 0
    local BOOST_NAME = "VisionXSpeedMultiplier"
    local function applyBoost(char)
        char = char or lp.Character
        if not char then return end
        local folder = char:FindFirstChild("SpeedMultipliers")
        if not folder then return end
        local t = team(char)
        local pct = 0
        if t == "Survivors" then pct = SV.S.stam_sv_boost elseif t == "Killers" then pct = SV.S.stam_kl_boost end
        pct = math.clamp(tonumber(pct) or 0, 0, 25)
        local nv = folder:FindFirstChild(BOOST_NAME)
        if not nv then
            nv = VXI("NumberValue")
            nv.Name = BOOST_NAME
            nv.Parent = folder
        end
        nv.Value = 1 + pct / 100
    end
    local function removeBoost()
        local ch = lp.Character
        local folder = ch and ch:FindFirstChild("SpeedMultipliers")
        local nv = folder and folder:FindFirstChild(BOOST_NAME)
        if nv then pcall(function() nv:Destroy() end) end
    end

    SV.register({
        S = S0,
        F = {
            StamStats = {
                start = function()
                    if not getSpr() then return false, "modulo Sprinting nao encontrado" end
                    origChar = nil
                    needSave()
                    statsT = 0
                    statsConn = VXC(RunService.Heartbeat, function(dt)
                        statsT = statsT + dt
                        if statsT < 0.1 then return end
                        statsT = 0
                        local ok, e = pcall(updateStats)
                        if not ok then SV.err("Stamina", e) end
                    end)
                end,
                stop = function()
                    if statsConn then statsConn:Disconnect() statsConn = nil end
                    pcall(restoreAllStats)
                end,
            },
            StamInfinite = {
                start = function()
                    if not getSpr() then return false, "modulo Sprinting nao encontrado" end
                    origChar = nil
                    needSave()
                    infWasOn = true
                    infT = 0
                    infConn = VXC(RunService.Heartbeat, function(dt)
                        infT = infT + dt
                        if infT < 0.1 then return end
                        infT = 0
                        pcall(function()
                            local sp = getSpr()
                            if not sp then return end
                            needSave()
                            applyStat("StaminaLossDisabled", true)
                            sp.Stamina = sp.MaxStamina or 100
                        end)
                    end)
                end,
                stop = function()
                    if infConn then infConn:Disconnect() infConn = nil end
                    if infWasOn then
                        infWasOn = false
                        restoreStat("StaminaLossDisabled")
                    end
                end,
            },
            StamManage = {
                start = function()
                    if not getSpr() then return false, "modulo Sprinting nao encontrado" end
                    manT = 0
                    manConn = VXC(RunService.Heartbeat, function(dt)
                        manT = manT + dt
                        if manT < 0.1 then return end
                        manT = 0
                        pcall(function()
                            local sp = getSpr()
                            if not sp then return end
                            local cur = sp.Stamina or 100
                            local mx = sp.MaxStamina or 100
                            if mx <= 0 then return end
                            if (cur / mx) * 100 <= (tonumber(SV.S.stam_manage_pct) or 20) then
                                applyStat("BindsEnabled", false)
                                forceStopSprint()
                            else
                                applyStat("BindsEnabled", true)
                            end
                        end)
                    end)
                end,
                stop = function()
                    if manConn then manConn:Disconnect() manConn = nil end
                    pcall(function()
                        applyStat("BindsEnabled", true)
                        forceStopSprint()
                    end)
                end,
            },
            StamBoost = {
                start = function()
                    boostT = 0
                    pcall(applyBoost)
                    boostConn = VXC(RunService.Heartbeat, function(dt)
                        boostT = boostT + dt
                        if boostT < 0.25 then return end
                        boostT = 0
                        pcall(applyBoost)
                    end)
                end,
                stop = function()
                    if boostConn then boostConn:Disconnect() boostConn = nil end
                    pcall(removeBoost)
                end,
            },
            StamNoPenalty = (function()
                local conn
                return {
                    start = function()
                        if not getSpr() then return false, "modulo Sprinting nao encontrado" end
                        conn = VXC(RunService.Heartbeat, function()
                            local ch = lp.Character
                            if not ch then return end
                            pcall(function()
                                if ch:GetAttribute("StaminaPenaltyActive") then
                                    ch:SetAttribute("StaminaPenaltyActive", nil)
                                end
                                local sp = getSpr()
                                if sp then sp.timeUntilStaminaRecovers = 0 end
                            end)
                        end)
                    end,
                    stop = function()
                        if conn then conn:Disconnect() conn = nil end
                    end,
                }
            end)(),
            StamToggleSprint = (function()
                local conns = {}
                local held = false
                local origHeld, hooked = nil, false
                local mobileBound = false
                local alive = false

                local function setState(v)
                    held = v == true
                    local sp = getSpr()
                    if not sp then return end
                    if type(sp.IsSprintKeyHeld) == "function" then
                        if not hooked then
                            local o = sp.IsSprintKeyHeld
                            if type(setreadonly) == "function" then pcall(setreadonly, sp, false) end
                            pcall(function()
                                sp.IsSprintKeyHeld = function(...)
                                    if held then return true end
                                    return o(...)
                                end
                            end)
                            if sp.IsSprintKeyHeld ~= o then
                                origHeld = o
                                hooked = true
                            end
                        end
                        if hooked then return end
                    end
                    if type(sp.Toggle) == "function" then
                        pcall(sp.Toggle, sp, held)
                        return
                    end
                    if type(sp.Sprint) == "function" then
                        if pcall(sp.Sprint, sp, held) then return end
                    end
                    pcall(function()
                        sp.IsSprinting = held
                        if sp.__sprintedEvent then sp.__sprintedEvent:Fire(held) end
                    end)
                end
                local function isSprintInput(i)
                    return i.KeyCode == Enum.KeyCode.LeftShift or i.KeyCode == Enum.KeyCode.RightShift
                        or i.KeyCode == Enum.KeyCode.ButtonL3
                end
                local function bindMobile()
                    if mobileBound then return true end
                    local sp = getSpr()
                    local btn = sp and sp.MobileButton
                    if not (btn and btn.Parent) then
                        local pg = lp:FindFirstChild("PlayerGui")
                        btn = pg and pg:FindFirstChild("SprintingButton", true)
                    end
                    if not btn then return false end
                    conns[#conns + 1] = VXC(btn.Activated, function()
                        local nv = not held
                        setState(nv)
                        if not nv then return end
                        task.spawn(function()
                            for _ = 1, 6 do
                                task.wait(0.05)
                                if not alive or not held then return end
                                setState(true)
                            end
                        end)
                    end)
                    mobileBound = true
                    return true
                end
                return {
                    start = function()
                        if not getSpr() then return false, "modulo Sprinting nao encontrado" end
                        alive = true
                        held = false
                        mobileBound = false
                        conns[#conns + 1] = VXC(UserInputService.InputBegan, function(i)
                            if not isSprintInput(i) then return end
                            local nv = not held
                            task.spawn(function() if alive then setState(nv) end end)
                        end)
                        conns[#conns + 1] = VXC(UserInputService.InputEnded, function(i)
                            if not isSprintInput(i) then return end
                            local keep = held
                            task.spawn(function() if alive then setState(keep) end end)
                        end)
                        if not bindMobile() then
                            task.spawn(function()
                                for _ = 1, 60 do
                                    if not alive or mobileBound then return end
                                    if bindMobile() then return end
                                    task.wait(0.5)
                                end
                            end)
                        end
                        conns[#conns + 1] = VXC(lp.CharacterAdded, function()
                            held = false
                            task.spawn(function()
                                task.wait(1)
                                if not alive then return end
                                mobileBound = false
                                bindMobile()
                            end)
                        end)
                    end,
                    stop = function()
                        alive = false
                        for _, c in ipairs(conns) do pcall(function() c:Disconnect() end) end
                        conns = {}
                        held = false
                        local sp = Spr
                        if sp and hooked and origHeld then
                            if type(setreadonly) == "function" then pcall(setreadonly, sp, false) end
                            pcall(function() sp.IsSprintKeyHeld = origHeld end)
                        end
                        hooked, origHeld = false, nil
                        if sp and not hooked then pcall(forceStopSprint) end
                    end,
                }
            end)(),
            StamLegitView = (function()
                -- Visualizador: numero grande sem fundo, linha fina no meio e o tempo exato
                -- para restaurar a stamina completa. Usa os valores ATUAIS (max/ganho/perda),
                -- entao muda quando voce altera as stats.
                local gui, numL, track, fill, timeL, conn, fadeA
                local T, delay, exhausted = 100, 0, false
                local fullFor = 0
                local cG, cY, cR = Color3.fromRGB(125, 255, 166), Color3.fromRGB(255, 209, 102), Color3.fromRGB(255, 93, 120)
                local function destroyUi()
                    if gui then pcall(function() gui:Destroy() end) end
                    gui, numL, track, fill, timeL = nil, nil, nil, nil, nil
                end
                local function txt(parent, name, size, y, bold)
                    local l = Instance.new("TextLabel")
                    l.Name = name
                    l.AnchorPoint = Vector2.new(0.5, 0)
                    l.Position = UDim2.new(0.5, 0, 0, y)
                    l.Size = UDim2.new(1, 0, 0, size + 4)
                    l.BackgroundTransparency = 1
                    l.FontFace = bold and VXFont.ExtraBold or VXFont.Bold
                    l.TextSize = size
                    l.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
                    l.TextStrokeTransparency = 0.35
                    l.TextColor3 = cG
                    l.Parent = parent
                    return l
                end
                local function build(root)
                    destroyUi()
                    gui = VXI("BillboardGui")
                    gui.Name = "VisionXLegitStamina"
                    gui.AlwaysOnTop = true
                    gui.Size = UDim2.fromOffset(140, 90)
                    gui.StudsOffsetWorldSpace = Vector3.new(0, 0, 0)
                    gui.LightInfluence = 0
                    gui.ResetOnSpawn = false
                    gui.Adornee = root
                    numL = txt(gui, "Num", 34, 0, true)
                    track = Instance.new("Frame")
                    track.Name = "Track"
                    track.AnchorPoint = Vector2.new(0.5, 0)
                    track.Position = UDim2.new(0.5, 0, 0, 44)
                    track.Size = UDim2.new(0, 90, 0, 4)
                    track.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
                    track.BackgroundTransparency = 0.6
                    track.BorderSizePixel = 0
                    track.Parent = gui
                    Instance.new("UICorner", track).CornerRadius = UDim.new(1, 0)
                    fill = Instance.new("Frame")
                    fill.Size = UDim2.new(1, 0, 1, 0)
                    fill.BackgroundColor3 = cG
                    fill.BorderSizePixel = 0
                    fill.Parent = track
                    Instance.new("UICorner", fill).CornerRadius = UDim.new(1, 0)
                    timeL = txt(gui, "Time", 13, 52, false)
                    local parent
                    if type(gethui) == "function" then pcall(function() parent = gethui() end) end
                    gui.Parent = parent or CoreGui
                end
                return {
                    start = function()
                        if not getSpr() then return false, "modulo Sprinting nao encontrado" end
                        T, delay, exhausted, fullFor, fadeA = 100, 0, false, 0, nil
                        conn = VXC(RunService.Heartbeat, function(dt)
                            pcall(function()
                                local sp = getSpr()
                                local ch = lp.Character
                                local root = ch and ch.PrimaryPart
                                if not (sp and root) then return end
                                if not gui or gui.Adornee ~= root or not gui.Parent then build(root) end
                                local moving = root.Velocity.Magnitude > 0.4
                                local isKiller = team(ch) == "Killers"
                                local mx = tonumber(sp.MaxStamina) or 100
                                local gain = tonumber(sp.StaminaGain) or 20
                                local loss = tonumber(sp.StaminaLoss) or 10
                                if mx < 1 then mx = 1 end
                                local sprinting = sp.IsSprinting
                                if SV.S.On.StamInfinite then
                                    local allow = true
                                    if isKiller then
                                        allow = false
                                        for _, pl in ipairs(Players:GetPlayers()) do
                                            if pl ~= lp and pl.Character and team(pl.Character) == "Survivors" then
                                                local pp = pl.Character.PrimaryPart
                                                if pp and (pp.Position - root.Position).Magnitude <= 100 then
                                                    allow = true
                                                    break
                                                end
                                            end
                                        end
                                    end
                                    if exhausted then
                                        delay = math.max(0, delay - dt)
                                        if delay <= 0 then
                                            exhausted = false
                                            T = math.clamp(T + gain * dt, 0, mx)
                                        end
                                    elseif sprinting and moving and allow then
                                        T = math.clamp(T - loss * dt, 0, mx)
                                        if T <= 0 then delay = 2 exhausted = true else delay = 0.1 end
                                    else
                                        delay = math.max(0, delay - dt)
                                        if delay <= 0 then T = math.clamp(T + gain * dt, 0, mx) end
                                    end
                                else
                                    T = sp.Stamina or mx
                                    exhausted = false
                                end
                                local S = SV.S
                                T = math.clamp(T, 0, mx)
                                local ratio = T / mx
                                -- tempo exato ate encher: espera do descanso + (faltando / ganho)
                                local resting = exhausted or not (sprinting and moving)
                                local toFull = nil
                                if T < mx - 0.05 and resting and gain > 0 then
                                    toFull = math.max(0, delay) + (mx - T) / gain
                                end
                                -- aparencia
                                local scale = math.clamp((tonumber(S.stam_lv_scale) or 100) / 100, 0.5, 2.5)
                                local op = math.clamp((tonumber(S.stam_lv_op) or 90) / 100, 0.1, 1)
                                gui.Size = UDim2.fromOffset(math.floor(140 * scale), math.floor(90 * scale))
                                numL.TextSize = math.max(10, math.floor(34 * scale))
                                numL.Size = UDim2.new(1, 0, 0, math.floor(38 * scale))
                                track.Position = UDim2.new(0.5, 0, 0, math.floor(44 * scale))
                                track.Size = UDim2.new(0, math.floor(90 * scale), 0, math.max(2, math.floor(4 * scale)))
                                timeL.TextSize = math.max(8, math.floor(13 * scale))
                                timeL.Position = UDim2.new(0.5, 0, 0, math.floor(52 * scale))
                                timeL.Size = UDim2.new(1, 0, 0, math.floor(17 * scale))
                                fill.Size = UDim2.new(ratio, 0, 1, 0)
                                local col = exhausted and cR or (ratio > 0.6 and cG or (ratio > 0.25 and cY or cR))
                                numL.TextColor3, fill.BackgroundColor3 = col, col
                                numL.Text = tostring(math.floor(T))
                                timeL.TextColor3 = exhausted and cR or cG
                                if S.stam_lv_time == false then
                                    timeL.Text = ""
                                elseif not exhausted and sprinting and moving and loss > 0 then
                                    -- gastando: perda por segundo (a que voce configurou) e tempo ate acabar
                                    timeL.TextColor3 = cY
                                    timeL.Text = string.format("-%s/s  acaba em %.1fs", string.format("%g", math.floor(loss * 10 + 0.5) / 10), T / loss)
                                elseif toFull then
                                    timeL.Text = exhausted and string.format("descansando  %.1fs", toFull) or string.format("cheia em %.1fs", toFull)
                                else
                                    timeL.Text = ""
                                end
                                if ratio >= 0.999 and not exhausted then fullFor = fullFor + dt else fullFor = 0 end
                                local hide = S.stam_lv_hide == true and fullFor > 1
                                local target = hide and 1 or (1 - op)
                                fadeA = (fadeA or 1) + (target - (fadeA or 1)) * math.min(1, dt * 8)
                                numL.TextTransparency = fadeA
                                numL.TextStrokeTransparency = math.clamp(0.35 + fadeA * 0.65, 0, 1)
                                timeL.TextTransparency = fadeA
                                timeL.TextStrokeTransparency = math.clamp(0.35 + fadeA * 0.65, 0, 1)
                                track.BackgroundTransparency = math.clamp(0.6 + fadeA * 0.4, 0, 1)
                                fill.BackgroundTransparency = fadeA
                            end)
                        end)
                    end,
                    stop = function()
                        if conn then conn:Disconnect() conn = nil end
                        destroyUi()
                        fadeA = nil
                    end,
                }
            end)(),
        },
        spec = (function()
            local function statsCard(side, title, col, open)
                local items = {}
                local chips = {}
                for _, k in ipairs(ORDER) do
                    chips[#chips + 1] = { LABELS[k], "stam_" .. side .. "_" .. k .. "_on" }
                end
                if side == "sv" then
                    items[#items + 1] = { t = "feature", key = "StamStats", label = "Aplicar stats", desc = "Vale para Survivor e Killer" }
                end
                items[#items + 1] = { t = "caption", text = "ATIVAR VALORES" }
                items[#items + 1] = { t = "chips", options = chips }
                items[#items + 1] = { t = "caption", text = "VALORES" }
                for _, k in ipairs(ORDER) do
                    local r = RANGE[k]
                    items[#items + 1] = { t = "slider", key = "stam_" .. side .. "_" .. k, label = LABELS[k] .. (k == "spd" and " (velocidade)" or ""),
                        min = r[1], max = r[2], step = r[3] }
                end
                return { title = title, col = col, open = open, items = items }
            end
            local function setv(side, k, v) SV.S["stam_" .. side .. "_" .. k] = v end
            local function preset(vals)
                for side, t in pairs(vals) do
                    for k, v in pairs(t) do
                        setv(side, k, v)
                        SV.S["stam_" .. side .. "_" .. k .. "_on"] = true
                    end
                end
            end
            return {
                tab = "Stamina",
                cards = {
                    { title = "Stamina", col = 1, open = true, items = {
                        { t = "feature", key = "StamInfinite", label = "Stamina infinita", desc = "Nunca cansa" },
                        { t = "feature", key = "StamNoPenalty", label = "Sem penalidade", desc = "Remove castigo de stamina" },
                        { t = "feature", key = "StamToggleSprint", label = "Sprint alternavel", desc = "Shift liga/desliga sprint" },
                        { t = "feature", key = "StamLegitView", label = "Ver stamina legit", desc = "Mostra barra simulada" },
                        { t = "slider", key = "stam_lv_scale", label = "Legit: tamanho (%)", min = 50, max = 250, step = 5, suffix = "%" },
                        { t = "slider", key = "stam_lv_op", label = "Legit: opacidade (%)", min = 10, max = 100, step = 5, suffix = "%" },
                        { t = "setting", key = "stam_lv_time", label = "Legit: tempo p/ encher", desc = "Mostra cheia em X s" },
                        { t = "setting", key = "stam_lv_hide", label = "Legit: esconder se cheia", desc = "Some sozinha" },
                    } },
                    { title = "Gerenciar stamina", col = 1, items = {
                        { t = "feature", key = "StamManage", label = "Gerenciar stamina", desc = "Bloqueia sprint em stamina baixa" },
                        { t = "slider", key = "stam_manage_pct", label = "Desligar sprint em", min = 0, max = 100, step = 1, suffix = "%" },
                    } },
                    { title = "Velocidade extra", col = 1, items = {
                        { t = "feature", key = "StamBoost", label = "Speed Boost", desc = "Multiplicador de velocidade" },
                        { t = "slider", key = "stam_sv_boost", label = "Boost Survivor", min = 0, max = 25, step = 1, suffix = "%" },
                        { t = "slider", key = "stam_kl_boost", label = "Boost Killer", min = 0, max = 25, step = 1, suffix = "%" },
                    } },
                    { title = "Presets", col = 2, open = true, items = {
                        { t = "button", label = "Carregar recomendado", fn = function()
                            preset({ sv = { max = 110, gain = 25 }, kl = { max = 120, gain = 28 } })
                            SV.say("Stats recomendados carregados (ative 'Aplicar stats')")
                        end },
                        { t = "button", label = "Carregar blatant", fn = function()
                            preset({ sv = { max = 150, gain = 30, loss = 8, spd = 27 }, kl = { max = 150, gain = 30, loss = 8, spd = 29 } })
                            SV.say("Stats blatant carregados (ative 'Aplicar stats')")
                        end },
                        { t = "button", label = "Resetar valores", fn = function()
                            for _, side in ipairs({ "sv", "kl" }) do
                                for _, k in ipairs(ORDER) do
                                    setv(side, k, DEF[side][k])
                                    SV.S["stam_" .. side .. "_" .. k .. "_on"] = false
                                end
                            end
                            SV.say("Valores de stamina resetados")
                        end },
                    } },
                    statsCard("sv", "Stats Survivor", 2, true),
                    statsCard("kl", "Stats Killer", 2, false),
                },
            }
        end)(),
        diagnose = function()
            local sp = getSpr()
            if not sp then return "modulo Sprinting nao encontrado" end
            return string.format("Sprinting ok | stamina %s/%s | sprint=%s",
                tostring(sp.Stamina), tostring(sp.MaxStamina), tostring(sp.IsSprinting))
        end,
    })
end

Survivor.__names[#Survivor.__names + 1] = "Geradores"
Survivor.__mods[#Survivor.__mods + 1] = function(SV)
    local lp = Players.LocalPlayer
    local RS = game:GetService("ReplicatedStorage")

    local BG_IDS = {
        ["Nino Nakano"] = "rbxassetid://80233106875927",
        ["Ishowspeed"] = "rbxassetid://85159980827707",
        ["Astolfo"] = "rbxassetid://121262699921865",
        ["Nyansaken"] = "rbxassetid://126404850818879",
        ["Random Cosplayer"] = "rbxassetid://74684171596187",
    }

    -- estado interno
    local M = {
        mods = nil,           -- modulos do minigame (require)
        hooked = false,
        orig = {},            -- {tbl=, wrapper=, fn=} por modulo
        lockBoard = nil,
        auto = false,         -- solver liberado (apos Start Delay)
        generation = 0,
        timer = nil,
        conns = {},
        helpers = setmetatable({}, { __mode = "k" }),
        flowCache = setmetatable({}, { __mode = "k" }),
        bgOrig = {},
        bgNext = 0,
        enterHold = nil,      -- {prompt=, untilT=}
        enterNext = 0,
        exitNext = 0,
        exitStop = nil,
    }

    local function S() return SV.S end
    local function On(n) return SV.S.On and SV.S.On[n] end

    local function getPlayerGui()
        return lp and (lp:FindFirstChild("PlayerGui") or lp:FindFirstChildOfClass("PlayerGui"))
    end
    local function getPuzzle()
        local pg = getPlayerGui()
        return pg and pg:FindFirstChild("PuzzleUI")
    end

    local function findPath(root, ...)
        local cur = root
        for _, n in ipairs({ ... }) do
            cur = cur and cur:FindFirstChild(n)
        end
        return cur
    end
    local function safeRequire(m)
        if not m or not m:IsA("ModuleScript") then return nil end
        local ok, r = pcall(require, m)
        return ok and r or nil
    end

    local function loadMods()
        if M.mods then return M.mods end
        local sys = findPath(RS, "Systems", "Player", "Game", "Minigames")
        local mg = findPath(RS, "Modules", "Minigames")
        local t = {
            FlowBoard = safeRequire(mg and mg:FindFirstChild("FlowBoard")),
            LockBoard = safeRequire(mg and mg:FindFirstChild("LockBoard")),
            FlowInput = safeRequire(findPath(sys, "FlowClientMinigame", "FlowInput")),
            GearInput = safeRequire(findPath(sys, "GearClientMinigame", "GearInput")),
            LockInput = safeRequire(findPath(sys, "LockClientMinigame", "LockInput")),
            ConnectInput = safeRequire(findPath(sys, "ConnectClientMinigame", "ConnectInput")),
        }
        if t.FlowBoard and t.LockBoard and t.FlowInput and t.GearInput and t.LockInput and t.ConnectInput then
            M.mods = t
        end
        return M.mods
    end

    ----------------------------------------------------------------
    -- Solver do Flow (caminhos sem cruzamento)
    ----------------------------------------------------------------
    local function copyList(l)
        local r = {}
        for i, v in ipairs(l) do r[i] = v end
        return r
    end

    local function solveFlowBoard(FlowBoard, board)
        local size, pairsT = board.Size, board.Pairs
        local ids, endpoint = {}, {}
        for id, pr in pairs(pairsT) do
            ids[#ids + 1] = id
            endpoint[pr[1]] = id
            endpoint[pr[2]] = id
        end
        local dirs = { { -1, 0 }, { 0, 1 }, { 1, 0 }, { 0, -1 } }

        local function manhattan(id)
            local pr = pairsT[id]
            local r1, c1 = FlowBoard.ToRowCol(size, pr[1])
            local r2, c2 = FlowBoard.ToRowCol(size, pr[2])
            return math.abs(r1 - r2) + math.abs(c1 - c2)
        end

        local function order(attempt)
            local l = copyList(ids)
            if attempt == 1 then
                table.sort(l, function(a, b) return manhattan(a) < manhattan(b) end)
            elseif attempt == 2 then
                table.sort(l, function(a, b) return manhattan(a) > manhattan(b) end)
            else
                local seed = attempt * 1103515245 + size * 12345
                for i = #l, 2, -1 do
                    seed = (seed * 48271) % 2147483647
                    local j = seed % i + 1
                    l[i], l[j] = l[j], l[i]
                end
            end
            return l
        end

        local function bfs(id, used, attempt)
            local pr = pairsT[id]
            local s, e = pr[1], pr[2]
            local queue, qi = { s }, 1
            local prev = { [s] = 0 }
            local rot = (attempt + (tonumber(id) or 0)) % 4
            while qi <= #queue do
                local cur = queue[qi]
                qi = qi + 1
                if cur == e then break end
                local r, c = FlowBoard.ToRowCol(size, cur)
                for k = 1, 4 do
                    local d = dirs[(k + rot - 1) % 4 + 1]
                    local nr, nc = r + d[1], c + d[2]
                    if nr >= 1 and nr <= size and nc >= 1 and nc <= size then
                        local ni = FlowBoard.ToIndex(size, nr, nc)
                        local owner = endpoint[ni]
                        if prev[ni] == nil and not used[ni] and (not owner or (owner == id and ni == e)) then
                            prev[ni] = cur
                            queue[#queue + 1] = ni
                        end
                    end
                end
            end
            if prev[e] == nil then return nil end
            local path, n = {}, e
            while n ~= 0 do
                table.insert(path, 1, n)
                n = prev[n]
            end
            return path
        end

        for attempt = 1, 180 do
            local used, paths, failed = {}, {}, false
            for _, id in ipairs(order(attempt)) do
                local p = bfs(id, used, attempt)
                if not p then failed = true break end
                paths[id] = p
                for _, cell in ipairs(p) do used[cell] = true end
            end
            if not failed then return paths end
            if attempt % 12 == 0 then task.wait() end
        end
        return nil
    end

    local function getFlowSolution(board)
        local c = M.flowCache[board]
        if c then
            while not c.Ready do task.wait() end
            return c.Paths
        end
        c = { Ready = false, Paths = nil }
        M.flowCache[board] = c
        local ok, res = pcall(solveFlowBoard, M.mods.FlowBoard, board)
        c.Paths = ok and res or nil
        c.Ready = true
        return c.Paths
    end

    ----------------------------------------------------------------
    -- Helper visual
    ----------------------------------------------------------------
    local function helperTr() return math.clamp((SV.S.gen_helpertr or 55) / 100, 0, 1) end

    local function destroyHelper(key)
        local h = M.helpers[key]
        if not h then return end
        M.helpers[key] = nil
        if typeof(h) == "Instance" then
            pcall(function() h:Destroy() end)
        elseif type(h) == "table" then
            for _, i in ipairs(h) do pcall(function() i:Destroy() end) end
        end
    end

    local function destroyAllHelpers()
        local keys = {}
        for k in pairs(M.helpers) do keys[#keys + 1] = k end
        for _, k in ipairs(keys) do destroyHelper(k) end
    end

    local function runFlowHelper(input, board, ui)
        task.spawn(function()
            local sol
            while input and not input.Ended do
                if not On("GenHelper") then
                    destroyHelper(input)
                    task.wait(0.1)
                else
                    if not sol then sol = getFlowSolution(board) end
                    if sol and not M.helpers[input] and ui.Grid and ui.Grid.Parent then
                        local folder = VXI("Folder")
                        folder.Name = "VisionXGeneratorHelper"
                        folder.Parent = ui.Grid
                        M.helpers[input] = folder
                        for id, path in pairs(sol) do
                            local color = ui.Colors and ui.Colors[id] or Color3.fromRGB(90, 210, 255)
                            for idx, cellIdx in ipairs(path) do
                                local cell = ui.Cells and ui.Cells[cellIdx]
                                if cell then
                                    local fr = Instance.new("Frame")
                                    fr.Name = "Hint_" .. tostring(id) .. "_" .. tostring(idx)
                                    fr.BackgroundColor3 = color
                                    fr.BackgroundTransparency = helperTr()
                                    fr.BorderSizePixel = 0
                                    fr.Active = false
                                    local btn = cell:FindFirstChild("Button")
                                    fr.ZIndex = math.max(1, (btn and btn.ZIndex or cell.ZIndex or 2) - 1)
                                    local corner = Instance.new("UICorner")
                                    corner.CornerRadius = UDim.new(0.12, 0)
                                    corner.Parent = fr
                                    local r, c = board.ToRowCol and board.ToRowCol(board.Size, cellIdx)
                                    if not r then r, c = M.mods.FlowBoard.ToRowCol(board.Size, cellIdx) end
                                    fr.Size = UDim2.fromScale(1 / board.Size, 1 / board.Size)
                                    fr.Position = UDim2.fromScale((c - 1) / board.Size, (r - 1) / board.Size)
                                    fr.Parent = folder
                                end
                            end
                        end
                    end
                    local f = M.helpers[input]
                    if f and typeof(f) == "Instance" then
                        for _, ch in ipairs(f:GetChildren()) do
                            if ch:IsA("Frame") then ch.BackgroundTransparency = helperTr() end
                        end
                    end
                    task.wait(0.1)
                end
            end
            destroyHelper(input)
        end)
    end

    local function runConnectHelper(input, board, ui)
        task.spawn(function()
            while input and not input.Ended do
                if not On("GenHelper") then
                    destroyHelper(input)
                    task.wait(0.1)
                else
                    if not M.helpers[input] and ui.Grid and ui.Grid.Parent then
                        task.wait(0.75)
                        local stable, lastPos, lastSize = 0, nil, nil
                        while stable < 6 and input and not input.Ended do
                            RunService.RenderStepped:Wait()
                            local pos, size = ui.Grid.AbsolutePosition, ui.Grid.AbsoluteSize
                            if lastPos and (pos - lastPos).Magnitude < 0.1 and (size - lastSize).Magnitude < 0.1 then
                                stable = stable + 1
                            else
                                stable = 0
                            end
                            lastPos, lastSize = pos, size
                        end
                        if not input.Ended and On("GenHelper") then
                            local lines = {}
                            M.helpers[input] = lines
                            for blob in pairs(board.Blobs) do
                                local mate = board:GetMate(blob)
                                if mate and blob < mate then
                                    local a = ui.Blobs and ui.Blobs[blob]
                                    local b = ui.Blobs and ui.Blobs[mate]
                                    if a and b then
                                        local color = ui.Colors[board:GetColor(blob)] or Color3.fromRGB(90, 210, 255)
                                        local line = ui:__newLine(color, helperTr())
                                        line.Name = "VisionXPair_" .. blob .. "_" .. mate
                                        line.Active = false
                                        local pa = a.AbsolutePosition + a.AbsoluteSize / 2
                                        local pb = b.AbsolutePosition + b.AbsoluteSize / 2
                                        local diff = pb - pa
                                        local mid = (pa + pb) / 2 - ui.Grid.AbsolutePosition
                                        line.Position = UDim2.fromOffset(mid.X, mid.Y)
                                        line.Size = UDim2.fromOffset(diff.Magnitude, 6)
                                        line.Rotation = math.deg(math.atan2(diff.Y, diff.X))
                                        lines[#lines + 1] = line
                                    end
                                end
                            end
                        end
                    end
                    local lines = M.helpers[input]
                    if type(lines) == "table" then
                        for _, l in ipairs(lines) do
                            if l.Parent then l.BackgroundTransparency = helperTr() end
                        end
                    end
                    task.wait(0.1)
                end
            end
            destroyHelper(input)
        end)
    end

    ----------------------------------------------------------------
    -- Hooks dos minigames (compartilhados entre GenAuto e GenHelper)
    ----------------------------------------------------------------
    local function solverOn() return M.auto and On("GenAuto") end
    local function solverDelay() return math.max(0.03, (SV.S.gen_flowms or 50) / 1000) end
    local function connectDelay() return math.max(0, (SV.S.gen_connectms or 1000) / 1000) end
    local function stillSolving(input) return solverOn() and input and not input.Ended end
    local function waitForSolver(input)
        while input and not input.Ended and not solverOn() do
            if not (On("GenAuto") or On("GenHelper")) then return false end
            task.wait(0.05)
        end
        return input and not input.Ended and solverOn()
    end

    -- conclui o puzzle: um erro na animacao do jogo nao pode impedir o OnSolved
    local function completePuzzle(input, board, ui, cb)
        if not stillSolving(input) then return end
        if not board:IsSolved() then
            warn("[VisionX Gerador] o jogo nao considerou o puzzle resolvido")
            return
        end
        local okF, eF = pcall(function() ui:__finish() end)
        if not okF then warn("[VisionX Gerador] __finish falhou: " .. tostring(eF)) end
        local okS, eS = pcall(function() cb.OnSolved() end)
        if not okS then warn("[VisionX Gerador] OnSolved falhou: " .. tostring(eS)) end
    end

    local function wrap(tbl, wrapperFn)
        local orig = tbl.new
        local w = wrapperFn(orig)
        tbl.new = w
        M.orig[#M.orig + 1] = { tbl = tbl, wrapper = w, fn = orig }
    end

    local function installHooks()
        if M.hooked then return true end
        local m = loadMods()
        if not m then return false, "minigames nao encontrados" end
        local ok, err = pcall(function()
            wrap(m.LockBoard, function(orig)
                return function(...)
                    local b = orig(...)
                    M.lockBoard = b
                    return b
                end
            end)

            wrap(m.FlowInput, function(orig)
                return function(board, ui, cb)
                    local input = orig(board, ui, cb)
                    runFlowHelper(input, board, ui)
                    task.spawn(function()
                        if not waitForSolver(input) then return end
                        task.wait(solverDelay())
                        local sol = getFlowSolution(board)
                        if not sol then return end
                        for _, path in pairs(sol) do
                            if not stillSolving(input) then return end
                            local tok = board:Begin(path[1])
                            ui:Render()
                            task.wait(solverDelay())
                            for i = 2, #path do
                                if not stillSolving(input) then return end
                                board:Step(tok, path[i], 0)
                                ui:Render()
                                task.wait(solverDelay())
                            end
                            board:Release(tok, true)
                            ui:Render()
                            task.wait(solverDelay())
                        end
                        completePuzzle(input, board, ui, cb)
                    end)
                    return input
                end
            end)

            wrap(m.ConnectInput, function(orig)
                return function(board, ui, cb)
                    local input = orig(board, ui, cb)
                    runConnectHelper(input, board, ui)
                    task.spawn(function()
                        if not waitForSolver(input) then return end
                        task.wait(connectDelay())
                        for blob in pairs(board.Blobs) do
                            if not stillSolving(input) then return end
                            if not board:GetLink(blob) then
                                local mate = board:GetMate(blob)
                                local ba = ui.Blobs and ui.Blobs[blob]
                                local bb = mate and ui.Blobs and ui.Blobs[mate]
                                if ba and bb then
                                    local from = ba.AbsolutePosition + ba.AbsoluteSize / 2
                                    local to = bb.AbsolutePosition + bb.AbsoluteSize / 2
                                    input:__begin(blob, from)
                                    local dur = math.max(0.1, (SV.S.gen_dragms or 650) / 1000)
                                    local t0 = os.clock()
                                    while stillSolving(input) and input.Dragging do
                                        local a = math.clamp((os.clock() - t0) / dur, 0, 1)
                                        local e = a * a * (3 - 2 * a)
                                        input:__drag(from:Lerp(to, e))
                                        if a >= 1 then break end
                                        RunService.RenderStepped:Wait()
                                    end
                                    if stillSolving(input) and input.Dragging then
                                        input:__release(to)
                                    end
                                    task.wait(connectDelay())
                                end
                            end
                        end
                        completePuzzle(input, board, ui, cb)
                    end)
                    return input
                end
            end)

            wrap(m.GearInput, function(orig)
                return function(board, cb, extra)
                    local input = orig(board, cb, extra)
                    task.spawn(function()
                        if not waitForSolver(input) then return end
                        task.wait(math.max(0.55, solverDelay()))
                        for _ = 1, 100 do
                            if not stillSolving(input) then return end
                            cb.OnTurn(90)
                            task.wait(math.max(0, (SV.S.gen_gearms or 30) / 1000))
                        end
                    end)
                    return input
                end
            end)

            wrap(m.LockInput, function(orig)
                return function(board, cb)
                    local input = orig(board, cb)
                    local lock = M.lockBoard
                    task.spawn(function()
                        if not waitForSolver(input) then return end
                        while stillSolving(input) and lock and not lock:IsBroken() do
                            local t = workspace:GetServerTimeNow()
                            if lock:IsOnTarget(lock:AngleAt(t)) then
                                cb.OnPress()
                                task.wait(math.max(0.08, solverDelay()))
                            else
                                RunService.Heartbeat:Wait()
                            end
                        end
                    end)
                    return input
                end
            end)
        end)
        if not ok then
            -- desfaz o que foi instalado
            for i = #M.orig, 1, -1 do
                local o = M.orig[i]
                pcall(function() if o.tbl.new == o.wrapper then o.tbl.new = o.fn end end)
            end
            M.orig = {}
            return false, "falha ao instalar hooks"
        end
        M.hooked = true
        return true
    end

    local function removeHooks()
        if not M.hooked then return end
        for i = #M.orig, 1, -1 do
            local o = M.orig[i]
            pcall(function() if o.tbl.new == o.wrapper then o.tbl.new = o.fn end end)
        end
        M.orig = {}
        M.hooked = false
        M.lockBoard = nil
    end

    local function releaseHooksIfIdle()
        if not On("GenAuto") and not On("GenHelper") then removeHooks() end
    end

    local function disc(name)
        local c = M.conns[name]
        if c then pcall(function() c:Disconnect() end) M.conns[name] = nil end
    end

    ----------------------------------------------------------------
    -- Recursos
    ----------------------------------------------------------------
    local F = {}

    F.GenAuto = {
        start = function()
            if type(task.spawn) ~= "function" then return false, "sem task" end
            local ok, why = installHooks()
            if not ok then return false, why end
            M.auto, M.timer = false, nil
            disc("auto")
            -- espera o Start Delay depois que o puzzle abre
            M.conns.auto = VXC(RunService.Heartbeat, function()
                local ok2, e = pcall(function()
                    if not getPuzzle() then
                        M.auto, M.timer = false, nil
                        return
                    end
                    if not M.auto then
                        if not M.timer then M.timer = os.clock() + (SV.S.gen_start or 1.5) end
                        if os.clock() >= M.timer then
                            M.auto = true
                            M.generation = M.generation + 1
                        end
                    end
                end)
                if not ok2 then SV.err("Geradores", e) end
            end)
            return true
        end,
        stop = function()
            disc("auto")
            M.auto, M.timer = false, nil
            releaseHooksIfIdle()
        end,
    }

    F.GenHelper = {
        start = function()
            local ok, why = installHooks()
            if not ok then return false, why end
            return true
        end,
        stop = function()
            destroyAllHelpers()
            releaseHooksIfIdle()
        end,
    }

    -- Auto Enter / Auto Exit
    local function nearestKiller(pos)
        local pl = workspace:FindFirstChild("Players")
        local kf = pl and pl:FindFirstChild("Killers")
        if not kf then return nil end
        local best, bd
        for _, k in ipairs(kf:GetChildren()) do
            local hrp = k:FindFirstChild("HumanoidRootPart")
            if hrp then
                local d = (hrp.Position - pos).Magnitude
                if not bd or d < bd then best, bd = hrp, d end
            end
        end
        return best, bd
    end

    local function releasePrompt()
        local h = M.enterHold
        M.enterHold = nil
        if h and h.prompt then pcall(function() h.prompt:InputHoldEnd() end) end
    end

    F.GenEnter = {
        start = function()
            local probe = Instance.new("ProximityPrompt")
            if type(probe.InputHoldBegin) ~= "function" and probe.InputHoldBegin == nil and typeof(probe) ~= "Instance" then
                return false, "sem ProximityPrompt"
            end
            M.enterHold, M.enterNext = nil, 0
            disc("enter")
            M.conns.enter = VXC(RunService.Heartbeat, function()
                local ok, e = pcall(function()
                    local now = os.clock()
                    local h = M.enterHold
                    if h then
                        if now >= h.untilT then releasePrompt() end
                        return
                    end
                    if now < M.enterNext then return end
                    M.enterNext = now + 0.2
                    local char = lp.Character
                    local hrp = char and char:FindFirstChild("HumanoidRootPart")
                    if not hrp or getPuzzle() then return end
                    if On("GenExit") then
                        local _, d = nearestKiller(hrp.Position)
                        if d and d < (SV.S.gen_exitdist or 30) then return end
                    end
                    local ingame = workspace:FindFirstChild("Map")
                    ingame = ingame and ingame:FindFirstChild("Ingame")
                    local gens = ingame and ingame:FindFirstChild("Map")
                    if not gens then return end
                    for _, g in ipairs(gens:GetChildren()) do
                        local main = g:FindFirstChild("Main")
                        local prompt = main and (main:FindFirstChildOfClass("ProximityPrompt") or main:FindFirstChild("Prompt"))
                        if prompt and prompt:IsA("ProximityPrompt") and prompt.Enabled
                            and (hrp.Position - main.Position).Magnitude < 11.5 then
                            prompt:InputHoldBegin()
                            M.enterHold = { prompt = prompt, untilT = now + (prompt.HoldDuration or 0) + 0.1 }
                            break
                        end
                    end
                end)
                if not ok then SV.err("Geradores", e) end
            end)
            return true
        end,
        stop = function()
            disc("enter")
            releasePrompt()
        end,
    }

    local function stopMove()
        local st = M.exitStop
        M.exitStop = nil
        if st and st.hum then pcall(function() st.hum:Move(Vector3.new(0, 0, 0)) end) end
    end

    F.GenExit = {
        start = function()
            M.exitNext, M.exitStop = 0, nil
            disc("exit")
            M.conns.exit = VXC(RunService.Heartbeat, function()
                local ok, e = pcall(function()
                    local now = os.clock()
                    if M.exitStop and now >= M.exitStop.untilT then stopMove() end
                    if now < M.exitNext then return end
                    M.exitNext = now + 0.2
                    local char = lp.Character
                    local hrp = char and char:FindFirstChild("HumanoidRootPart")
                    if not hrp or not getPuzzle() then return end
                    local k, d = nearestKiller(hrp.Position)
                    if k and d < (SV.S.gen_exitdist or 30) then
                        local hum = char:FindFirstChildOfClass("Humanoid")
                        if hum then
                            local away = hrp.Position - k.Position
                            local dir = away.Magnitude > 0.1 and away.Unit or Vector3.new(0, 0, 0)
                            hum:Move(Vector3.new(dir.X, 0, dir.Z))
                            M.exitStop = { hum = hum, untilT = now + 0.1 + math.random(2, 5) / 100 }
                        end
                    end
                end)
                if not ok then SV.err("Geradores", e) end
            end)
            return true
        end,
        stop = function()
            disc("exit")
            stopMove()
        end,
    }

    -- Background Changer (imagem de fundo do puzzle)
    local function restoreBG()
        for inst, v in pairs(M.bgOrig) do
            pcall(function()
                if inst.Parent then
                    if v.image ~= nil then inst.Image = v.image end
                    if v.tr ~= nil then inst.BackgroundTransparency = v.tr end
                end
            end)
        end
        M.bgOrig = {}
    end

    local function applyBG(ui)
        local holder = ui:FindFirstChild("Container")
        holder = holder and holder:FindFirstChild("GridHolder")
        if not holder then return end
        local target = BG_IDS[SV.S.gen_bg] or BG_IDS["Nino Nakano"]
        local bg = holder:FindFirstChild("Background")
        if bg and bg:IsA("ImageLabel") and bg.Image ~= target then
            if not M.bgOrig[bg] then M.bgOrig[bg] = { image = bg.Image } end
            bg.Image = target
        end
        local grid = holder:FindFirstChild("Grid")
        if grid then
            for _, cell in ipairs(grid:GetChildren()) do
                local btn = cell:FindFirstChild("Button")
                if btn and btn:IsA("GuiObject") and btn.BackgroundTransparency ~= 0.6 then
                    if not M.bgOrig[btn] then M.bgOrig[btn] = { tr = btn.BackgroundTransparency } end
                    btn.BackgroundTransparency = 0.6
                end
            end
        end
    end

    F.GenBG = {
        start = function()
            M.bgNext = 0
            disc("bg")
            M.conns.bg = VXC(RunService.Heartbeat, function()
                local now = os.clock()
                if now < M.bgNext then return end
                M.bgNext = now + 0.4
                local ok, e = pcall(function()
                    local ui = getPuzzle()
                    if ui then applyBG(ui) end
                end)
                if not ok then SV.err("Geradores", e) end
            end)
            return true
        end,
        stop = function()
            disc("bg")
            restoreBG()
        end,
    }

    SV.register({
        S = {
            gen_start = 1.5,
            gen_flowms = 50,
            gen_connectms = 1000,
            gen_dragms = 650,
            gen_gearms = 30,
            gen_helpertr = 55,
            gen_exitdist = 30,
            gen_bg = "Nino Nakano",
        },
        F = F,
        spec = {
            tab = "Geradores",
            cards = {
                { title = "Auto Gerador", col = 1, open = true, items = {
                    { t = "feature", key = "GenAuto", label = "Auto Gerador", desc = "Resolve o puzzle sozinho" },
                    { t = "slider", key = "gen_start", label = "Atraso inicial", min = 0, max = 10, step = 0.1, suffix = "s" },
                    { t = "slider", key = "gen_flowms", label = "Velocidade Flow", min = 0, max = 250, step = 5, suffix = "ms" },
                    { t = "slider", key = "gen_connectms", label = "Atraso Connect", min = 100, max = 3000, step = 50, suffix = "ms" },
                    { t = "slider", key = "gen_dragms", label = "Tempo de arraste", min = 100, max = 2000, step = 50, suffix = "ms" },
                    { t = "slider", key = "gen_gearms", label = "Velocidade Gear", min = 0, max = 150, step = 5, suffix = "ms" },
                } },
                { title = "Interacao", col = 2, open = true, items = {
                    { t = "feature", key = "GenEnter", label = "Entrar no gerador", desc = "Segura o prompt ao chegar perto" },
                    { t = "feature", key = "GenExit", label = "Sair se killer perto", desc = "Foge com o puzzle aberto" },
                    { t = "slider", key = "gen_exitdist", label = "Distancia de saida", min = 10, max = 100, step = 1, suffix = "" },
                } },
                { title = "Helper do puzzle", col = 2, items = {
                    { t = "feature", key = "GenHelper", label = "Generator Helper", desc = "Mostra caminhos Flow/Connect" },
                    { t = "slider", key = "gen_helpertr", label = "Transparencia", min = 0, max = 100, step = 1, suffix = "%" },
                } },
                { title = "Fundo do puzzle", col = 1, items = {
                    { t = "feature", key = "GenBG", label = "Trocar fundo", desc = "Imagem no fundo do puzzle" },
                    { t = "cycle", key = "gen_bg", label = "Imagem",
                      options = { "Nino Nakano", "Ishowspeed", "Astolfo", "Nyansaken", "Random Cosplayer" } },
                } },
            },
        },
        diagnose = function()
            local m = M.mods and "ok" or "nao carregados"
            return "minigames=" .. m .. " hooks=" .. tostring(M.hooked) .. " solver=" .. tostring(M.auto)
                .. " puzzle=" .. tostring(getPuzzle() ~= nil)
        end,
    })
end

Survivor.__names[#Survivor.__names + 1] = "Block / Parry"
Survivor.__mods[#Survivor.__mods + 1] = function(SV)
    local lp = Players.LocalPlayer
    local WS = workspace
    local RS = game:GetService("ReplicatedStorage")

    local DATA_URL = "https://gist.githubusercontent.com/zxcursedsocute/e19bb9a754745c8f494fc416324febd2/raw/gistfile1.json"

    -- tabelas de dados do jogo (baixadas do gist de referencia)
    local data = { loaded = false, loading = false, punch = {}, block = {}, sounds = {} }
    -- animacoes M1 conhecidas por killer (Slasher): detecta o golpe pela animacao
    local M1_ANIMS = { Slasher = { "Slash", "EnragedSlash" } }
    -- sons ignorados do Slasher (so contam no modo "M")
    local SKIP_SOUND = { Slasher = { ["112809109188560"] = true, ["102228729296384"] = true } }
    -- tamanho do hitbox e deslocamento em Z por killer (valores do script de referencia)
    local HB_SIZE = {
        Noli = { 5, 7, 8 }, Slasher = { 5, 7, 8 }, c00lkidd = { 5, 7, 5.5 }, ["1x1x1x1"] = { 5, 7, 8 },
        JohnDoe = { 5, 7, 8 }, Sixer = { 5, 7, 8 }, Nosferatu = { 5, 7, 8 }, Azure = { 5, 7, 8 },
    }
    local HB_Z = { Noli = -1.7, Slasher = -2.1, c00lkidd = -0.3, ["1x1x1x1"] = -2, JohnDoe = -2.5, Sixer = 0, Nosferatu = -2 }
    local COLORS = {
        Vermelho = { 1, 0, 0 }, Verde = { 0, 1, 0 }, Azul = { 0, 0, 1 },
        Branco = { 1, 1, 1 }, Amarelo = { 1, 1, 0 }, Roxo = { 0.6, 0.2, 1 },
    }
    local WINDOW, RETRIGGER, WALL_EVERY, EXCL_EVERY = 0.55, 0.12, 0.04, 0.25
    local SPIN_THRESH, SPIN_HOLD, ANG_CLAMP, SMOOTH, FACE_SOON, MIN_ANG = 4, 0.30, 14, 0.35, 0.30, 2.0

    local S = {
        blk_mode = "Normal", blk_char = "Guest1337", blk_radius = 12, blk_vis_radius = false,
        blk_face = false, blk_delay = 0,
        blk_speedpred = false, blk_speedmult = 0.15, blk_wall = false, blk_facing = false, blk_antispin = false,
        blk_override = false, blk_sx = 4.5, blk_sy = 6, blk_sz = 7.5, blk_color = "Vermelho",
        blk_drag_speed = 10, blk_drag_delay = 0,
        blk_parry_studs = 15, blk_parry_delay = 0,
        blk_ping_move = false, blk_ping_scale = 100, blk_ping_px = -1, blk_ping_py = -1,
    }

    local function on(name) return SV.S.On and SV.S.On[name] == true end
    local function cfg(k) return SV.S[k] end
    local function root(ch) return ch and ch:FindFirstChild("HumanoidRootPart") end
    local function killersFolder()
        local p = WS:FindFirstChild("Players")
        return p and p:FindFirstChild("Killers")
    end
    local function colorOf(name)
        local c = COLORS[name] or COLORS.Vermelho
        return Color3.new(c[1], c[2], c[3])
    end
    local function numId(s) return s and VXAnimNum(s) end

    -- ------------------------------------------------------------ dados / remote
    local function loadData()
        if data.loaded or data.loading then return end
        if type(game.HttpGet) ~= "function" then return end
        data.loading = true
        task.spawn(function()
            local ok, e = pcall(function()
                local HttpService = game:GetService("HttpService")
                local j = HttpService:JSONDecode(game:HttpGet(DATA_URL))
                for k, v in pairs(j.e or {}) do data.punch[k] = v end
                for k, v in pairs(j.f or {}) do data.block[k] = v end
                for k, v in pairs(j.g or {}) do data.sounds[k] = v end
            end)
            data.loading = false
            if ok then data.loaded = true else SV.err("Block / Parry", e) end
        end)
    end

    local remote
    local function getRemote()
        if remote and remote.Parent then return remote end
        pcall(function()
            local mods = RS:FindFirstChild("Modules")
            remote = mods and (mods:FindFirstChild("RemoteEvent", true))
        end)
        return remote
    end

    local function fireAbility(name)
        local re = getRemote()
        if not re or type(buffer) ~= "table" or not buffer.fromstring then return false end
        return (pcall(function()
            re:FireServer("UseActorAbility", { buffer.fromstring(string.pack("<Bi4", 3, #name) .. name) })
        end))
    end

    local function myHum()
        local ch = lp.Character
        return ch and ch:FindFirstChildOfClass("Humanoid")
    end

    local function nearestKiller()
        local r0 = root(lp.Character)
        local kf = killersFolder()
        if not r0 or not kf then return nil end
        local best, bd
        for _, k in ipairs(kf:GetChildren()) do
            local kr = root(k)
            if kr then
                local d = (kr.Position - r0.Position).Magnitude
                if not bd or d < bd then best, bd = k, d end
            end
        end
        return best, bd
    end

    local function anyKillerWithin(studs)
        local r0 = root(lp.Character)
        local kf = killersFolder()
        if not r0 or not kf then return false end
        for _, k in ipairs(kf:GetChildren()) do
            local kr = root(k)
            if kr and (kr.Position - r0.Position).Magnitude < studs then return true end
        end
        return false
    end

    -- ------------------------------------------------------------ AUTO BLOCK
    local AB = {
        conns = {}, hb = nil, ks = {}, pend = {}, boxes = {}, m1ids = {}, soundConns = {},
        radiusPart = nil, wallParams = nil, overlap = nil, lastExcl = 0, lastChar = nil,
        lastT = nil, fired = 0,
    }

    local function facingDot(look, dx, dz)
        local m = math.sqrt(dx * dx + dz * dz)
        if m < 1e-4 then return nil end
        local l = math.sqrt(look.X * look.X + look.Z * look.Z)
        if l < 1e-4 then return nil end
        return (look.X * dx + look.Z * dz) / (l * m)
    end

    local function clamp1(x) return x > 1 and 1 or (x < -1 and -1 or x) end

    local function willFaceSoon(st, dotNow, need)
        if not dotNow then return true end
        if dotNow >= need then return true end
        if not st then return false end
        local av = st.AngVel or 0
        if av < MIN_ANG or (st.DotRate or 0) <= 0 then return false end
        local diff = math.acos(clamp1(dotNow)) - math.acos(clamp1(need))
        if diff <= 0 then return true end
        return diff / av <= FACE_SOON
    end

    local function newState(k)
        return {
            LastPos = nil, LastLX = nil, LastLZ = nil, LastDot = nil, Speed = 0, AngVel = 0, DotRate = 0,
            SpinUntil = 0, Spinning = false, ZOff = HB_Z[k.Name] or 0, WallAt = 0, Walled = false,
            Animators = nil, AnimAt = 0, LastTrack = nil, LastTrackT = 0,
        }
    end

    local function wallExcludes(myChar)
        local ex = { myChar }
        local cam = WS.CurrentCamera
        if cam then ex[#ex + 1] = cam end
        local kf = killersFolder()
        if kf then for _, k in ipairs(kf:GetChildren()) do ex[#ex + 1] = k end end
        for _, pl in ipairs(Players:GetPlayers()) do
            if pl ~= lp and pl.Character then ex[#ex + 1] = pl.Character end
        end
        AB.wallParams.FilterDescendantsInstances = ex
    end

    local function walledBetween(a, b)
        local o = a.Position + Vector3.new(0, 1.5, 0)
        local d = (b.Position + Vector3.new(0, 1.5, 0)) - o
        if d.X * d.X + d.Y * d.Y + d.Z * d.Z < 0.01 then return false end
        local r = WS:Raycast(o, d, AB.wallParams)
        return (r and r.Instance and r.Instance.CanCollide == true and r.Instance.Transparency < 0.8) or false
    end

    local function baseSize(k)
        if cfg("blk_override") then return Vector3.new(cfg("blk_sx"), cfg("blk_sy"), cfg("blk_sz")) end
        local t = HB_SIZE[k.Name]
        if t then return Vector3.new(t[1], t[2], t[3]) end
        return Vector3.new(cfg("blk_sx"), cfg("blk_sy"), cfg("blk_sz"))
    end

    local function makeBox(k)
        local old = k:FindFirstChild("VisionXSV_AttackHitbox")
        if old then old:Destroy() end
        local p = VXI("Part")
        p.Name = "VisionXSV_AttackHitbox"
        p.CanCollide, p.Massless, p.Anchored = false, true, true
        p.Material = Enum.Material.ForceField
        p.CastShadow, p.Transparency = false, 1
        p.Size = baseSize(k)
        local h = VXI("Highlight")
        h.Name = "HitboxHighlight"
        h.FillTransparency, h.OutlineTransparency = 1, 0
        h.OutlineColor = colorOf(cfg("blk_color"))
        h.Parent = p
        p.Parent = k
        AB.boxes[k] = p
        return p
    end

    local function dropBox(k)
        local b = AB.boxes[k]
        if b then pcall(function() b:Destroy() end) end
        AB.boxes[k] = nil
    end

    local function fireBlock(p)
        p.blocked = true
        AB.fired = AB.fired + 1
        local nm = (cfg("blk_char") == "Guest1337") and "Block" or "Clone"
        local d = (cfg("blk_delay") or 0) / 1000
        if d > 0 then
            task.delay(d, function() if on("BlkAutoBlock") then fireAbility(nm) end end)
        else
            fireAbility(nm)
        end
    end

    local function shouldBlock(anti, st, dx, dz, spin, walled, inBox, faceOk)
        if not anti then
            local r = cfg("blk_radius") or 12
            if cfg("blk_antispin") and spin then r = r + (st and st.Speed or 0) * 0.15 + 3 end
            if dx * dx + dz * dz > r * r then return false end
            if cfg("blk_wall") and walled then return false end
            return faceOk
        end
        return inBox and faceOk and not (cfg("blk_wall") and walled)
    end

    local function overlapHit(box)
        local ch = lp.Character
        if not ch then return false end
        AB.overlap.FilterDescendantsInstances = { ch }
        return #WS:GetPartsInPart(box, AB.overlap) > 0
    end

    local function tryBlockNow(k)
        local p = AB.pend[k]
        if not p or p.blocked then return end
        local mine = lp.Character
        local mr, kr = root(mine), root(k)
        if not (mr and kr) then return end
        local st = AB.ks[k]
        local dx, dz = mr.Position.X - kr.Position.X, mr.Position.Z - kr.Position.Z
        local dot = facingDot(kr.CFrame.LookVector, dx, dz)
        local spin = st and st.Spinning or false
        local anti = cfg("blk_mode") == "Anti Bait"
        local inBox, faceOk = false, true
        if anti then
            local box = AB.boxes[k]
            if not box then return end
            inBox = overlapHit(box)
            if cfg("blk_facing") and not (cfg("blk_antispin") and spin) then faceOk = willFaceSoon(st, dot, 0.2) end
        elseif cfg("blk_face") then
            faceOk = willFaceSoon(st, dot, (cfg("blk_antispin") and spin) and -0.2 or 0.05)
        end
        local walled = cfg("blk_wall") and walledBetween(kr, mr) or false
        if shouldBlock(anti, st, dx, dz, spin, walled, inBox, faceOk) then fireBlock(p) end
    end

    local function attempt(k)
        local now = os.clock()
        local p = AB.pend[k]
        if p and (now - p.createdAt) < RETRIGGER then
            p.endTime = now + WINDOW
            return
        end
        AB.pend[k] = { createdAt = now, endTime = now + WINDOW, blocked = false }
    end

    local function collectM1(name)
        local ids = {}
        pcall(function()
            local assets = RS:FindFirstChild("Assets")
            if not assets then return end
            local srcs = {}
            local kf = assets:FindFirstChild("Killers")
            local a = kf and kf:FindFirstChild(name)
            if a then srcs[#srcs + 1] = a end
            local sk = assets:FindFirstChild("Skins")
            sk = sk and sk:FindFirstChild("Killers")
            sk = sk and sk:FindFirstChild(name)
            if sk then for _, c in ipairs(sk:GetChildren()) do srcs[#srcs + 1] = c end end
            for _, s in ipairs(srcs) do
                local m = s:FindFirstChild("Config") or s:FindFirstChildWhichIsA("ModuleScript")
                if m then
                    local ok, cfgT = pcall(require, m)
                    if ok and type(cfgT) == "table" and type(cfgT.Animations) == "table" then
                        for _, an in ipairs(M1_ANIMS[name]) do
                            local v = cfgT.Animations[an]
                            if type(v) == "string" and v:match("%d+") then
                                ids[v:match("%d+")] = true
                            elseif type(v) == "table" then
                                for _, x in pairs(v) do
                                    local i = type(x) == "string" and x:match("%d+")
                                    if i then ids[i] = true end
                                end
                            end
                        end
                    end
                end
            end
        end)
        return ids
    end

    local function pollAnims(k, st, now)
        local ids = AB.m1ids[k.Name]
        if not ids then return end
        local list = st.Animators
        if not list or now - st.AnimAt > 1 then
            list = {}
            for _, d in ipairs(k:GetDescendants()) do
                if d:IsA("Animator") then list[#list + 1] = d end
            end
            st.Animators, st.AnimAt = list, now
        end
        for i = 1, #list do
            local tracks = list[i]:GetPlayingAnimationTracks()
            for j = 1, #tracks do
                local tr = tracks[j]
                local an = tr.Animation
                if an and tr.TimePosition <= 0.2 then
                    local id = numId(an.AnimationId)
                    if id and ids[id] and (st.LastTrack ~= tr or now - st.LastTrackT > RETRIGGER) then
                        st.LastTrack, st.LastTrackT = tr, now
                        attempt(k)
                        pcall(tryBlockNow, k)
                    end
                end
            end
        end
    end

    local function onSound(snd)
        if not on("BlkAutoBlock") or not snd or not snd.IsPlaying then return end
        local id = numId(snd.SoundId)
        if not id or not data.sounds[id] then return end
        local model = snd:FindFirstAncestorOfClass("Model")
        if not (model and model.Parent and model.Parent.Name == "Killers") then return end
        local skip = SKIP_SOUND[model.Name]
        if skip and skip[id] then return end
        attempt(model)
        pcall(tryBlockNow, model)
    end

    local function wireSound(snd)
        if not snd:IsA("Sound") then return end
        AB.soundConns[#AB.soundConns + 1] = VXC(snd.Played, function() onSound(snd) end)
        AB.soundConns[#AB.soundConns + 1] = VXC(snd:GetPropertyChangedSignal("IsPlaying"), function()
            if snd.IsPlaying then onSound(snd) end
        end)
    end

    local function setupKiller(k)
        if M1_ANIMS[k.Name] and not AB.m1ids[k.Name] then
            task.spawn(function() AB.m1ids[k.Name] = collectM1(k.Name) end)
        end
        for _, d in ipairs(k:GetDescendants()) do pcall(wireSound, d) end
        pcall(function()
            AB.conns[#AB.conns + 1] = VXC(k.DescendantAdded, function(d) pcall(wireSound, d) end)
        end)
    end

    local function abHeartbeat()
        local now = os.clock()
        local dt = now - (AB.lastT or now)
        if dt <= 0 then dt = 1 / 60 end
        AB.lastT = now
        local mine = lp.Character
        local mr = root(mine)
        local kf = killersFolder()
        if not mr or not kf then return end

        if AB.lastChar ~= mine or now - AB.lastExcl >= EXCL_EVERY then
            AB.lastChar, AB.lastExcl = mine, now
            wallExcludes(mine)
        end

        if cfg("blk_vis_radius") then
            if not AB.radiusPart then
                local p = VXI("Part")
                p.Name = "VisionXSV_BlockRadius"
                p.Shape, p.Material = Enum.PartType.Cylinder, Enum.Material.Neon
                p.Color, p.Transparency = Color3.new(1, 0, 0), 0.8
                p.Anchored, p.CanCollide, p.CastShadow = true, false, false
                p.Parent = WS
                AB.radiusPart = p
            end
            local r = cfg("blk_radius") or 12
            AB.radiusPart.Size = Vector3.new(0.1, r * 2, r * 2)
            AB.radiusPart.CFrame = mr.CFrame * CFrame.new(0, -2.5, 0) * CFrame.Angles(0, 0, math.rad(90))
        elseif AB.radiusPart then
            AB.radiusPart:Destroy()
            AB.radiusPart = nil
        end

        local anti = cfg("blk_mode") == "Anti Bait"
        local spinOn = cfg("blk_antispin")
        local useWall = cfg("blk_wall")
        local facing = cfg("blk_facing")
        local predict = cfg("blk_speedpred")
        local mult = cfg("blk_speedmult") or 0.15
        local normalFace = cfg("blk_face")
        local outline = colorOf(cfg("blk_color"))
        local kids = kf:GetChildren()

        if not anti then
            for k in pairs(AB.boxes) do dropBox(k) end
        end

        for _, k in ipairs(kids) do
            local kr = root(k)
            if kr then
                local st = AB.ks[k]
                if not st then st = newState(k); AB.ks[k] = st end
                if M1_ANIMS[k.Name] then pollAnims(k, st, now) end

                local pos = kr.Position
                if st.LastPos then
                    local dx0, dz0 = pos.X - st.LastPos.X, pos.Z - st.LastPos.Z
                    local sp = math.sqrt(dx0 * dx0 + dz0 * dz0) / dt
                    if sp > 120 then sp = st.Speed end
                    st.Speed = st.Speed * 0.5 + sp * 0.5
                end
                st.LastPos = pos

                local look = kr.CFrame.LookVector
                local lx, lz = look.X, look.Z
                if st.LastLX then
                    local m1, m0 = math.sqrt(lx * lx + lz * lz), math.sqrt(st.LastLX ^ 2 + st.LastLZ ^ 2)
                    if m1 > 1e-4 and m0 > 1e-4 then
                        local nx, nz = lx / m1, lz / m1
                        local ox, oz = st.LastLX / m0, st.LastLZ / m0
                        local w = math.acos(clamp1(nx * ox + nz * oz)) / dt
                        if oz * nx - ox * nz < 0 then w = -w end
                        if spinOn and (w >= SPIN_THRESH or w <= -SPIN_THRESH) then st.SpinUntil = now + SPIN_HOLD end
                        if w > ANG_CLAMP then w = ANG_CLAMP elseif w < -ANG_CLAMP then w = -ANG_CLAMP end
                        st.AngVel = st.AngVel * (1 - SMOOTH) + math.abs(w) * SMOOTH
                    end
                end
                st.LastLX, st.LastLZ = lx, lz
                local spin = (spinOn and now < st.SpinUntil) or false
                st.Spinning = spin

                local dx, dz = mr.Position.X - pos.X, mr.Position.Z - pos.Z
                local dot = facingDot(look, dx, dz)
                if dot and st.LastDot then
                    local r = (dot - st.LastDot) / dt
                    if r > 30 then r = 30 elseif r < -30 then r = -30 end
                    st.DotRate = st.DotRate * (1 - SMOOTH) + r * SMOOTH
                elseif not dot then
                    st.DotRate = 0
                end
                st.LastDot = dot

                local p = AB.pend[k]
                local walled = false
                if useWall and p and not p.blocked then
                    if now - st.WallAt >= WALL_EVERY then
                        st.WallAt = now
                        st.Walled = walledBetween(kr, mr)
                    end
                    walled = st.Walled
                end

                local inBox, faceOk = false, true
                if anti then
                    local box = AB.boxes[k] or makeBox(k)
                    local bs = box:GetAttribute("BaseSize") or baseSize(k)
                    local bx, bz = bs.X, bs.Z
                    if predict then bz = bz + st.Speed * mult end
                    local off
                    if spinOn and spin then
                        bx, bz = bx + 12, bz + 4
                        off = st.ZOff * 0.2 + bz * 0.15
                    else
                        off = st.ZOff + bz * 0.5
                        if facing and not willFaceSoon(st, dot, 0.2) then faceOk = false end
                    end
                    box.Size = Vector3.new(bx, bs.Y, bz)
                    box.CFrame = CFrame.lookAt(pos + look * off, pos + look * (off + 1))
                    local hl = box:FindFirstChild("HitboxHighlight")
                    if hl then hl.OutlineColor = outline end
                    if p and not p.blocked then inBox = overlapHit(box) end
                    box.Transparency = 0.5
                    box.Color = inBox and Color3.new(0, 1, 0) or outline
                end

                if p then
                    if now > p.endTime then
                        AB.pend[k] = nil
                    elseif not p.blocked then
                        local ok2 = true
                        if anti then
                            ok2 = faceOk
                        elseif normalFace then
                            ok2 = willFaceSoon(st, dot, (spinOn and spin) and -0.2 or 0.05)
                        end
                        if shouldBlock(anti, st, dx, dz, spin, walled, inBox, ok2) then fireBlock(p) end
                    end
                end
            end
        end
    end

    -- ------------------------------------------------------------ FAKE BLOCK
    local function fakeBlock()
        local ch = lp.Character
        if not ch then return end
        local animId = "rbxassetid://72722244508749"
        pcall(function()
            if ch.Name == "Guest1337" and ch:GetAttribute("SkinNameDisplay") and ch:GetAttribute("SkinNameDisplay") ~= "" then
                local disp = ch:GetAttribute("SkinNameDisplay")
                local a = RS:FindFirstChild("Assets")
                local sk = a and a:FindFirstChild("Skins")
                sk = sk and sk:FindFirstChild("Survivors")
                sk = sk and sk:FindFirstChild("Guest1337")
                if sk then
                    for _, s in ipairs(sk:GetChildren()) do
                        local m = s:FindFirstChild("Config")
                        if m then
                            local ok, c = pcall(require, m)
                            if ok and type(c) == "table" and c.DisplayName == disp and c.Animations and c.Animations.Block then
                                animId = c.Animations.Block
                                break
                            end
                        end
                    end
                end
            end
        end)
        pcall(function()
            local hum = ch:FindFirstChildOfClass("Humanoid")
            local animator = hum and hum:FindFirstChildOfClass("Animator")
            if not animator then return end
            local an = Instance.new("Animation")
            an.AnimationId = animId
            local tr = animator:LoadAnimation(an)
            if tr then tr:Play() end
        end)
    end

    -- botao flutuante simples
    local function makeFloatButton(guiName, text, pos, color, fn)
        local gui = VXI("ScreenGui")
        gui.Name = guiName
        gui.ResetOnSpawn = false
        local btn = Instance.new("TextButton")
        btn.Size = UDim2.new(0, 100, 0, 40)
        btn.Position = pos
        btn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
        btn.BorderColor3 = color
        btn.BorderSizePixel = 2
        btn.Text = text
        btn.TextColor3 = Color3.fromRGB(255, 255, 255)
        btn.TextSize = 17
        btn.FontFace = VXFont.Bold
        btn.Active = true
        btn.Draggable = true
        btn.Parent = gui
        pcall(function() btn.MouseButton1Click:Connect(fn) end)
        local ok = pcall(function() gui.Parent = game:GetService("CoreGui") end)
        if not ok or not gui.Parent then
            local pg = lp:FindFirstChildOfClass("PlayerGui") or lp:FindFirstChild("PlayerGui")
            gui.Parent = pg
        end
        return gui
    end

    local fakeGui
    -- ------------------------------------------------------------ HITBOX DRAGGING
    local DR = { conn = nil, animConn = nil, charConn = nil, animator = nil, active = false, gen = 0 }

    local function stopDragging()
        DR.active = false
        DR.gen = DR.gen + 1
    end

    local function startDragKiller(k)
        if DR.active or not k or not k.Parent then return end
        local ch = lp.Character
        local hrp = root(ch)
        local hum = ch and ch:FindFirstChildOfClass("Humanoid")
        local kr = root(k)
        if not (hrp and hum and kr) then return end
        DR.active = true
        DR.gen = DR.gen + 1
        local gen = DR.gen
        local ws0, jp0, ps0, ar0 = hum.WalkSpeed, hum.JumpPower, hum.PlatformStand, hum.AutoRotate
        hum.WalkSpeed, hum.JumpPower, hum.PlatformStand, hum.AutoRotate = 0, 0, false, false
        local bv = VXI("BodyVelocity")
        bv.MaxForce = Vector3.new(1e5, 0, 1e5)
        bv.Velocity = Vector3.zero
        bv.Parent = hrp
        local c
        local function finish()
            if c then c:Disconnect(); c = nil end
            if bv and bv.Parent then bv:Destroy() end
            if hum and hum.Parent then
                hum.WalkSpeed, hum.JumpPower, hum.PlatformStand, hum.AutoRotate = ws0, jp0, ps0, ar0
            end
            if DR.gen == gen then DR.active = false end
        end
        c = VXC(RunService.Heartbeat, function()
            if DR.gen ~= gen or not DR.active or not on("BlkDrag") or not (ch.Parent and k.Parent) then
                finish()
                return
            end
            local r2 = root(k)
            if not r2 then finish() return end
            local a, b = hrp.Position, r2.Position
            local dx, dz = b.X - a.X, b.Z - a.Z
            local m2 = dx * dx + dz * dz
            if m2 > 0.0001 then
                local m = math.sqrt(m2)
                local sp = cfg("blk_drag_speed") or 10
                bv.Velocity = Vector3.new(dx / m * sp, 0, dz / m * sp)
                hrp.CFrame = CFrame.lookAt(a, Vector3.new(b.X, a.Y, b.Z))
            else
                bv.Velocity = Vector3.zero
            end
            if (b - a).Magnitude <= 2.0 then finish() end
        end)
        task.delay(0.4, function()
            if DR.gen == gen then DR.gen = DR.gen + 1; DR.active = false end
        end)
    end

    local function hookDragAnimator()
        if DR.animConn then DR.animConn:Disconnect(); DR.animConn = nil end
        local hum = myHum()
        local an = hum and hum:FindFirstChildOfClass("Animator")
        DR.animator = an
        if not an then return end
        DR.animConn = VXC(an.AnimationPlayed, function(track)
            if not on("BlkDrag") or DR.active then return end
            local id = track.Animation and numId(track.Animation.AnimationId)
            if id and data.block[id] then
                local k = nearestKiller()
                if k then
                    task.spawn(function()
                        local d = cfg("blk_drag_delay") or 0
                        if d > 0 then task.wait(d) end
                        if on("BlkDrag") then startDragKiller(k) end
                    end)
                end
            end
        end)
    end

    -- ------------------------------------------------------------ AUTO PARRY
    local PA = { conn = nil, last = 0, gui = nil, pendingAt = nil, punchGui = nil }

    local function punchReady()
        local pg = lp:FindFirstChild("PlayerGui")
        local main = pg and pg:FindFirstChild("MainUI")
        local cont = main and main:FindFirstChild("AbilityContainer")
        local ab = cont and cont:FindFirstChild("Punch")
        local nm = ab and ab:FindFirstChild("AbilityName")
        local cd = ab and ab:FindFirstChild("CooldownTime")
        if not (ab and nm and cd) then return false end
        return cd.Text == "" and nm:FindFirstChildOfClass("UIStroke") ~= nil
    end

    -- ------------------------------------------------------------ SUPER PUNCH
    local SP = { animConn = nil, charConn = nil, lunge = nil, gen = 0 }

    local function stopLunge()
        if SP.lunge then
            local l = SP.lunge
            SP.lunge = nil
            if l.conn then l.conn:Disconnect() end
            if l.lv and l.lv.Parent then l.lv:Destroy() end
        end
    end

    local function startLunge(ch)
        stopLunge()
        local hrp = root(ch)
        local att = hrp and (hrp:FindFirstChild("RootAttachment") or hrp:FindFirstChildWhichIsA("Attachment"))
        if not hrp or not att then return end
        local lv = VXI("LinearVelocity")
        lv.Name = "VisionXSV_SuperPunch"
        lv.Attachment0 = att
        lv.RelativeTo = Enum.ActuatorRelativeTo.World
        lv.VelocityConstraintMode = Enum.VelocityConstraintMode.Plane
        lv.PrimaryTangentAxis = Vector3.xAxis
        lv.SecondaryTangentAxis = Vector3.zAxis
        lv.MaxForce = math.huge
        lv.Parent = hrp
        local untilT = os.clock() + 0.22
        local l = { lv = lv }
        l.conn = VXC(RunService.Heartbeat, function()
            if not on("BlkSuperPunch") or os.clock() >= untilT or not lv.Parent then
                if SP.lunge == l then stopLunge() end
                return
            end
            local lk = hrp.CFrame.LookVector
            lv.PlaneVelocity = Vector2.new(lk.X, lk.Z) * 100
        end)
        SP.lunge = l
    end

    local function hookPunchAnimator(ch)
        if SP.animConn then SP.animConn:Disconnect(); SP.animConn = nil end
        if not ch or ch.Name ~= "Guest1337" then return end
        local hum = ch:FindFirstChildOfClass("Humanoid")
        local an = hum and hum:FindFirstChildOfClass("Animator")
        if not an then return end
        SP.animConn = VXC(an.AnimationPlayed, function(track)
            if not on("BlkSuperPunch") then return end
            local id = track.Animation and numId(track.Animation.AnimationId)
            if not id or not data.punch[id] then return end
            task.delay(0.62, function()
                if on("BlkSuperPunch") and lp.Character == ch then startLunge(ch) end
            end)
        end)
    end

    -- ------------------------------------------------------------ ATTACK VISUALIZER
    local VZ = { hb = nil, conns = {}, boxes = {}, hot = {}, sndConns = {} }

    local function vzSound(snd)
        if not snd:IsA("Sound") then return end
        local function fire()
            if not snd.IsPlaying then return end
            local id = numId(snd.SoundId)
            if id and data.sounds[id] then
                local m = snd:FindFirstAncestorOfClass("Model")
                if m and m.Parent and m.Parent.Name == "Killers" then VZ.hot[m] = os.clock() + 0.55 end
            end
        end
        VZ.sndConns[#VZ.sndConns + 1] = VXC(snd.Played, fire)
        VZ.sndConns[#VZ.sndConns + 1] = VXC(snd:GetPropertyChangedSignal("IsPlaying"), fire)
    end

    local function vzStop()
        if VZ.hb then VZ.hb:Disconnect(); VZ.hb = nil end
        for _, c in ipairs(VZ.conns) do pcall(function() c:Disconnect() end) end
        for _, c in ipairs(VZ.sndConns) do pcall(function() c:Disconnect() end) end
        VZ.conns, VZ.sndConns = {}, {}
        for _, b in pairs(VZ.boxes) do pcall(function() b:Destroy() end) end
        VZ.boxes, VZ.hot = {}, {}
    end

    -- ------------------------------------------------------------ PING
    local PG = { gui = nil, conn = nil }

    local function pingStop()
        if PG.conn then PG.conn:Disconnect(); PG.conn = nil end
        for _, c in ipairs(PG.conns or {}) do c:Disconnect() end
        PG.conns = nil
        if PG.gui then PG.gui:Destroy(); PG.gui = nil end
    end

    -- ------------------------------------------------------------ RECURSOS
    local F = {}

    F.BlkAutoBlock = {
        start = function()
            if AB.hb then return true end
            loadData()
            AB.wallParams = RaycastParams.new()
            AB.wallParams.FilterType = Enum.RaycastFilterType.Exclude
            if type(OverlapParams) ~= "table" then return false, "executor sem OverlapParams" end
            AB.overlap = OverlapParams.new()
            AB.overlap.FilterType = Enum.RaycastFilterType.Include
            AB.lastT, AB.lastExcl, AB.lastChar = nil, 0, nil
            AB.hb = VXC(RunService.Heartbeat, function()
                local ok, e = pcall(abHeartbeat)
                if not ok then SV.err("Block / Parry", e) end
            end)
            local kf = killersFolder()
            if kf then
                for _, k in ipairs(kf:GetChildren()) do setupKiller(k) end
                pcall(function()
                    AB.conns[#AB.conns + 1] = VXC(kf.ChildAdded, setupKiller)
                    AB.conns[#AB.conns + 1] = VXC(kf.ChildRemoved, function(k)
                        AB.pend[k], AB.ks[k] = nil, nil
                        dropBox(k)
                    end)
                end)
            end
            return true
        end,
        stop = function()
            if AB.hb then AB.hb:Disconnect(); AB.hb = nil end
            for _, c in ipairs(AB.conns) do pcall(function() c:Disconnect() end) end
            for _, c in ipairs(AB.soundConns) do pcall(function() c:Disconnect() end) end
            AB.conns, AB.soundConns = {}, {}
            for k in pairs(AB.boxes) do dropBox(k) end
            if AB.radiusPart then AB.radiusPart:Destroy(); AB.radiusPart = nil end
            AB.ks, AB.pend, AB.boxes, AB.m1ids = {}, {}, {}, {}
        end,
    }

    F.BlkFakeButton = {
        start = function()
            if fakeGui then return true end
            fakeGui = makeFloatButton("VisionXSV_FakeBlock", "BLOCK", UDim2.new(0.8, 0, 0.6, 0),
                Color3.fromRGB(255, 120, 0), function() pcall(fakeBlock) end)
            return true
        end,
        stop = function()
            if fakeGui then fakeGui:Destroy(); fakeGui = nil end
        end,
    }

    F.BlkDrag = {
        start = function()
            loadData()
            hookDragAnimator()
            DR.charConn = VXC(lp.CharacterAdded, function()
                task.wait(0.5)
                if on("BlkDrag") then hookDragAnimator() end
            end)
            DR.conn = VXC(RunService.Heartbeat, function()
                if on("BlkDrag") and (not DR.animator or not DR.animator:IsDescendantOf(WS)) then
                    hookDragAnimator()
                end
            end)
            return true
        end,
        stop = function()
            stopDragging()
            if DR.conn then DR.conn:Disconnect(); DR.conn = nil end
            if DR.animConn then DR.animConn:Disconnect(); DR.animConn = nil end
            if DR.charConn then DR.charConn:Disconnect(); DR.charConn = nil end
            DR.animator = nil
        end,
    }

    F.BlkAutoParry = {
        start = function()
            if PA.conn then return true end
            PA.last, PA.pendingAt = 0, nil
            PA.conn = VXC(RunService.Heartbeat, function()
                local now = os.clock()
                if PA.pendingAt then
                    if now >= PA.pendingAt then
                        PA.pendingAt = nil
                        if anyKillerWithin(cfg("blk_parry_studs") or 15) then
                            fireAbility("Punch")
                            PA.last = now + 0.5
                        end
                    end
                    return
                end
                if now - PA.last < 0.1 then return end
                PA.last = now
                if lp.Character and punchReady() and anyKillerWithin(cfg("blk_parry_studs") or 15) then
                    PA.pendingAt = now + (cfg("blk_parry_delay") or 0) / 1000
                end
            end)
            return true
        end,
        stop = function()
            if PA.conn then PA.conn:Disconnect(); PA.conn = nil end
            PA.pendingAt = nil
        end,
    }

    F.BlkSuperPunch = {
        start = function()
            loadData()
            hookPunchAnimator(lp.Character)
            SP.charConn = VXC(lp.CharacterAdded, function(ch)
                task.wait(0.5)
                if on("BlkSuperPunch") then hookPunchAnimator(ch) end
            end)
            return true
        end,
        stop = function()
            if SP.animConn then SP.animConn:Disconnect(); SP.animConn = nil end
            if SP.charConn then SP.charConn:Disconnect(); SP.charConn = nil end
            stopLunge()
        end,
    }

    F.BlkAttackVis = {
        start = function()
            if VZ.hb then return true end
            loadData()
            local kf = killersFolder()
            if kf then
                for _, d in ipairs(kf:GetDescendants()) do pcall(vzSound, d) end
                pcall(function()
                    VZ.conns[#VZ.conns + 1] = VXC(kf.DescendantAdded, function(d) pcall(vzSound, d) end)
                end)
                pcall(function()
                    VZ.conns[#VZ.conns + 1] = VXC(kf.ChildRemoved, function(k)
                        if VZ.boxes[k] then pcall(function() VZ.boxes[k]:Destroy() end); VZ.boxes[k] = nil end
                        VZ.hot[k] = nil
                    end)
                end)
            end
            VZ.hb = VXC(RunService.Heartbeat, function()
                local folder = killersFolder()
                if not folder then return end
                for _, k in ipairs(folder:GetChildren()) do
                    local kr = root(k)
                    if kr then
                        local b = VZ.boxes[k]
                        if b and not b.Parent then VZ.boxes[k] = nil; b = nil end
                        if not b then
                            b = VXI("Part")
                            b.Name = "VisionXSV_VisHitbox"
                            b.CanCollide, b.Massless, b.Anchored = false, true, true
                            b.Material, b.CastShadow, b.Transparency = Enum.Material.ForceField, false, 0.6
                            local h = VXI("Highlight")
                            h.Name = "VisHighlight"
                            h.FillTransparency, h.OutlineTransparency = 1, 0
                            h.Parent = b
                            b.Parent = k
                            VZ.boxes[k] = b
                        end
                        pcall(function()
                            local t = HB_SIZE[k.Name] or { 4.5, 6, 7.5 }
                            b.Size = Vector3.new(t[1], t[2], t[3])
                            local off = (HB_Z[k.Name] or 0) + t[3] / 2
                            local lk = kr.CFrame.LookVector
                            b.CFrame = CFrame.lookAt(kr.Position + lk * off, kr.Position + lk * (off + 1))
                            local hot = VZ.hot[k] and os.clock() < VZ.hot[k]
                            local col = hot and Color3.new(0, 1, 0) or Color3.new(1, 0, 0)
                            b.Color = col
                            local hl = b:FindFirstChild("VisHighlight")
                            if hl then hl.OutlineColor = col end
                        end)
                    end
                end
            end)
            return true
        end,
        stop = vzStop,
    }

    F.BlkPing = {
        start = function()
            if PG.gui then return true end
            local gui = VXI("ScreenGui")
            gui.Name, gui.ResetOnSpawn = "VisionXSV_Ping", false
            local fr = Instance.new("Frame")
            fr.Size = UDim2.new(0, 100, 0, 38)
            fr.AnchorPoint = Vector2.new(1, 0)
            local px, py = tonumber(cfg("blk_ping_px")) or -1, tonumber(cfg("blk_ping_py")) or -1
            if px >= 0 and py >= 0 then
                fr.Position = UDim2.fromScale(px, py)
            else
                fr.Position = UDim2.new(1, -16, 0, 20)
            end
            fr.BackgroundColor3 = Color3.fromRGB(11, 6, 20)
            fr.BackgroundTransparency = 1
            fr.BorderSizePixel = 0
            fr.Parent = gui
            Instance.new("UICorner", fr).CornerRadius = UDim.new(0, 9)
            local st = Instance.new("UIStroke")
            st.Color = Color3.fromRGB(155, 100, 255)
            st.Transparency = 1
            st.Thickness = 1
            st.Parent = fr

            -- barras de sinal
            local OFF = Color3.fromRGB(58, 47, 79)
            local bars = {}
            for i = 1, 4 do
                local b = Instance.new("Frame")
                b.AnchorPoint = Vector2.new(0, 1)
                b.Position = UDim2.new(0, 10 + (i - 1) * 6, 0, 29)
                b.Size = UDim2.new(0, 4, 0, 2 + i * 4)
                b.BackgroundColor3 = OFF
                b.BorderSizePixel = 0
                b.Parent = fr
                Instance.new("UICorner", b).CornerRadius = UDim.new(0, 2)
                bars[i] = b
            end

            local function label(y, h, size)
                local t = Instance.new("TextLabel")
                t.Position = UDim2.new(0, 40, 0, y)
                t.Size = UDim2.new(1, -44, 0, h)
                t.BackgroundTransparency = 1
                t.FontFace = VXFont.Bold
                t.TextSize = size
                t.TextStrokeTransparency = 0.5
                t.TextXAlignment = Enum.TextXAlignment.Left
                t.Parent = fr
                return t
            end
            local num = label(4, 18, 16)
            num.RichText = true
            num.TextColor3 = Color3.fromRGB(255, 255, 255)
            num.Text = "..."
            local word = label(22, 12, 10)
            word.Text = ""

            local ok = pcall(function() gui.Parent = game:GetService("CoreGui") end)
            if not ok or not gui.Parent then
                gui.Parent = lp:FindFirstChild("PlayerGui")
            end
            PG.gui = gui

            local scl = Instance.new("UIScale")
            scl.Parent = fr

            -- arrastar (so com o Modo mover ligado)
            local dragging, dragInput, startPos, startUi = false, nil, nil, nil
            local function isPress(i)
                return i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch
            end
            local function savePos()
                local area, size, p = gui.AbsoluteSize, fr.AbsoluteSize, fr.Position
                if area.X <= 0 or area.Y <= 0 then return end
                local x = p.X.Scale + p.X.Offset / area.X
                local y = p.Y.Scale + p.Y.Offset / area.Y
                SV.S.blk_ping_px = math.clamp(x, math.min(size.X / area.X, 1), 1)
                SV.S.blk_ping_py = math.clamp(y, 0, math.max(1 - size.Y / area.Y, 0))
                fr.Position = UDim2.fromScale(SV.S.blk_ping_px, SV.S.blk_ping_py)
                if SV.save then SV.save() end
            end
            PG.conns = {
                fr.InputBegan:Connect(function(i)
                    if not cfg("blk_ping_move") or not isPress(i) then return end
                    dragging, dragInput, startPos, startUi = true, i, i.Position, fr.Position
                end),
                VXC(UserInputService.InputChanged, function(i)
                    if not dragging then return end
                    local mouse = i.UserInputType == Enum.UserInputType.MouseMovement
                    if not mouse and i ~= dragInput then return end
                    local d = i.Position - startPos
                    fr.Position = UDim2.new(startUi.X.Scale, startUi.X.Offset + d.X, startUi.Y.Scale, startUi.Y.Offset + d.Y)
                end),
                VXC(UserInputService.InputEnded, function(i)
                    if not dragging or not isPress(i) then return end
                    if i.UserInputType == Enum.UserInputType.Touch and i ~= dragInput then return end
                    dragging = false
                    savePos()
                end),
            }
            local last = 0
            PG.conn = VXC(RunService.Heartbeat, function()
                -- aplica tamanho e modo mover na hora
                local moving = cfg("blk_ping_move") == true
                scl.Scale = math.clamp((tonumber(cfg("blk_ping_scale")) or 100) / 100, 0.5, 2)
                fr.Active = moving
                st.Color = moving and Color3.fromRGB(255, 224, 102) or Color3.fromRGB(155, 100, 255)
                st.Transparency = moving and 0 or 1
                if dragging and not moving then
                    dragging = false
                    savePos()
                end
                local now = os.clock()
                if now - last >= 1 then
                    last = now
                    local ok2, v = pcall(function() return math.round(lp:GetNetworkPing() * 1000) end)
                    if not ok2 then return end
                    local n, color, state = 1, Color3.fromRGB(255, 77, 106), "Ruim"
                    if v < 80 then
                        n, color, state = 4, Color3.fromRGB(46, 230, 138), "Bom"
                    elseif v < 150 then
                        n, color, state = 3, Color3.fromRGB(255, 211, 77), "Médio"
                    end
                    for i, b in ipairs(bars) do
                        b.BackgroundColor3 = i <= n and color or OFF
                    end
                    num.Text = v .. '<font size="9" color="#b8aecf"> ms</font>'
                    word.Text, word.TextColor3 = state, color
                end
            end)
            return true
        end,
        stop = pingStop,
    }

    -- ------------------------------------------------------------ spec
    SV.register({
        S = S,
        F = F,
        spec = {
            tab = "Block / Parry",
            cards = {
                { title = "Auto Block", col = 1, open = true, items = {
                    { t = "feature", key = "BlkAutoBlock", label = "Auto Block", desc = "Bloqueia o golpe do killer" },
                    { t = "cycle", key = "blk_mode", label = "Modo", options = { "Normal", "Anti Bait" } },
                    { t = "cycle", key = "blk_char", label = "Personagem", options = { "Guest1337", "007n7" } },
                    { t = "slider", key = "blk_radius", label = "Raio (studs)", min = 5, max = 20, step = 1 },
                    { t = "slider", key = "blk_delay", label = "Atraso global", min = 0, max = 200, step = 5, suffix = " ms" },
                    { t = "setting", key = "blk_vis_radius", label = "Mostrar raio", desc = "Cilindro vermelho no chao" },
                    { t = "setting", key = "blk_face", label = "Checar direcao (Normal)", desc = "So bloqueia se olhar p/ voce" },
                } },
                { title = "Anti Bait", col = 1, items = {
                    { t = "setting", key = "blk_speedpred", label = "Prever velocidade", desc = "Estica o hitbox em Z" },
                    { t = "slider", key = "blk_speedmult", label = "Multiplicador", min = 0.1, max = 2, step = 0.05 },
                    { t = "setting", key = "blk_wall", label = "Checar parede", desc = "Ignora golpe atras de parede" },
                    { t = "setting", key = "blk_facing", label = "Checar direcao", desc = "Killer precisa estar virado" },
                    { t = "setting", key = "blk_antispin", label = "Anti Spin", desc = "Alarga a area se girar" },
                } },
                { title = "Hitbox", col = 1, items = {
                    { t = "setting", key = "blk_override", label = "Tamanhos manuais", desc = "Ignora tamanhos padrao" },
                    { t = "slider", key = "blk_sx", label = "Largura (X)", min = 1, max = 20, step = 0.5 },
                    { t = "slider", key = "blk_sy", label = "Altura (Y)", min = 1, max = 20, step = 0.5 },
                    { t = "slider", key = "blk_sz", label = "Comprimento (Z)", min = 1, max = 20, step = 0.5 },
                    { t = "cycle", key = "blk_color", label = "Cor do contorno",
                      options = { "Vermelho", "Verde", "Azul", "Branco", "Amarelo", "Roxo" } },
                } },
                { title = "Fake Block", col = 2, open = true, items = {
                    { t = "button", label = "Fake Block", fn = function() pcall(fakeBlock) end },
                    { t = "feature", key = "BlkFakeButton", label = "Botao BLOCK flutuante", desc = "Botao arrastavel (mobile)" },
                } },
                { title = "Auto Parry", col = 2, open = true, items = {
                    { t = "feature", key = "BlkAutoParry", label = "Auto Parry", desc = "Soco quando killer perto" },
                    { t = "slider", key = "blk_parry_studs", label = "Distancia (studs)", min = 5, max = 20, step = 1 },
                    { t = "slider", key = "blk_parry_delay", label = "Atraso do parry", min = 0, max = 1000, step = 10, suffix = " ms" },
                    { t = "feature", key = "BlkSuperPunch", label = "Super Punch", desc = "Avanco no soco do Guest" },
                } },
                { title = "Hitbox Dragging", col = 2, items = {
                    { t = "feature", key = "BlkDrag", label = "Hitbox Dragging", desc = "Puxa ate o killer ao bloquear" },
                    { t = "slider", key = "blk_drag_speed", label = "Velocidade", min = 5, max = 20, step = 1 },
                    { t = "slider", key = "blk_drag_delay", label = "Atraso inicial", min = 0, max = 2, step = 0.1, suffix = " s" },
                } },
                { title = "Visual / Ping", col = 2, items = {
                    { t = "feature", key = "BlkAttackVis", label = "Visualizador de ataque", desc = "Hitbox do killer (legit)" },
                    { t = "feature", key = "BlkPing", label = "Mostrar ping", desc = "Contador de ping na tela" },
                    { t = "setting", key = "blk_ping_move", label = "Mover ping", desc = "Arraste; desligue p/ travar" },
                    { t = "slider", key = "blk_ping_scale", label = "Tamanho do ping", min = 50, max = 200, step = 5, suffix = "%" },
                } },
            },
        },
        diagnose = function()
            return string.format("dados:%s | remote:%s | blocos:%d | auto:%s",
                data.loaded and "ok" or (data.loading and "baixando" or "nao"),
                (remote and remote.Parent) and "ok" or "?", AB.fired, on("BlkAutoBlock") and "on" or "off")
        end,
    })
end

Survivor.__names[#Survivor.__names + 1] = "PersonagensA"
Survivor.__mods[#Survivor.__mods + 1] = function(SV)
    local lp = Players.LocalPlayer
    local RS = game:GetService("ReplicatedStorage")
    local WS = workspace

    local function on(name) return SV.S.On and SV.S.On[name] == true end
    local function cfg(k) return SV.S[k] end
    local function root(ch) return ch and ch:FindFirstChild("HumanoidRootPart") end
    local function charName()
        local ch = lp.Character
        return ch and ch.Name
    end
    local function playersFolder(name)
        local p = WS:FindFirstChild("Players")
        return p and p:FindFirstChild(name)
    end
    local function disc(c) if c then pcall(function() c:Disconnect() end) end end

    -- ------------------------------------------------------------ rede / habilidades
    local remote
    local function getRemote()
        if remote and remote.Parent then return remote end
        pcall(function()
            local mods = RS:FindFirstChild("Modules")
            remote = mods and mods:FindFirstChild("RemoteEvent", true)
        end)
        return remote
    end

    local function fireAbility(name)
        local re = getRemote()
        if not re or type(buffer) ~= "table" or not buffer.fromstring then return false end
        return (pcall(function()
            re:FireServer("UseActorAbility", { buffer.fromstring(string.pack("<Bi4", 3, #name) .. name) })
        end))
    end

    local function getNet()
        local g = (getgenv and getgenv()) or _G
        if type(g.__CURSEDSAKEN_NETWORK_LIBRARY) == "table" then return g.__CURSEDSAKEN_NETWORK_LIBRARY end
        local lib
        pcall(function()
            local mods = RS:FindFirstChild("Modules")
            local n = mods and mods:FindFirstChild("Network")
            if n and not n:IsA("ModuleScript") then n = n:FindFirstChild("Network") end
            if n and n:IsA("ModuleScript") then
                local r = require(n)
                if type(r) == "table" then lib = r end
            end
        end)
        return lib
    end

    local function getBehavior(surv)
        local res
        pcall(function()
            local a = RS:FindFirstChild("Assets")
            local sf = a and a:FindFirstChild("Survivors")
            local f = sf and sf:FindFirstChild(surv)
            local b = f and f:FindFirstChild("Behavior")
            if b then
                local r = require(b)
                if type(r) == "table" then res = r end
            end
        end)
        return res
    end

    -- ------------------------------------------------------------ hooks compartilhados
    -- Um unico hookfunction por habilidade; cada recurso registra/remove um "pre" (roda antes do original).
    local hooks = {}
    local function ensureHook(key, surv, ability, id, pre)
        if type(hookfunction) ~= "function" then return false, "executor sem hookfunction" end
        local h = hooks[key]
        if not h then
            local beh = getBehavior(surv)
            local ab = beh and type(beh.Abilities) == "table" and beh.Abilities[ability]
            local cb = ab and ab.Callback
            if type(cb) ~= "function" then return false, "habilidade " .. ability .. " nao encontrada" end
            h = { pres = {} }
            local orig
            orig = hookfunction(cb, function(self, ...)
                for _, p in pairs(h.pres) do
                    local ok, e = pcall(p, self, ...)
                    if not ok then SV.err("PersonagensA", e) end
                end
                if type(orig) == "function" then return orig(self, ...) end
            end)
            if type(orig) ~= "function" then return false, "hook falhou" end
            hooks[key] = h
        end
        h.pres[id] = pre
        return true
    end
    local function dropPre(key, id)
        local h = hooks[key]
        if h then h.pres[id] = nil end
    end

    -- ------------------------------------------------------------ Ghost (animacoes fantasma)
    local DUMMY = { Play = function() end, Stop = function() end, AdjustSpeed = function() end, Length = 1 }
    local ghostSeen = {}   -- feature -> tabela fraca de behaviors tocados
    local function ghostApply(self, names)
        if type(self) ~= "table" or type(self.Animations) ~= "table" then return end
        if not self._realAnims then
            self._realAnims = {}
            for k, v in pairs(self.Animations) do self._realAnims[k] = v end
        end
        for _, n in ipairs(names) do
            if self.Animations[n] then self.Animations[n] = DUMMY end
        end
    end
    local function ghostRestore(feat, names)
        local seen = ghostSeen[feat]
        if not seen then return end
        for self in pairs(seen) do
            if type(self) == "table" and self._realAnims and type(self.Animations) == "table" then
                for _, n in ipairs(names) do
                    if self._realAnims[n] ~= nil then self.Animations[n] = self._realAnims[n] end
                end
            end
        end
        ghostSeen[feat] = nil
    end
    local function makeGhost(feat, key, surv, ability, names)
        return {
            start = function()
                ghostSeen[feat] = setmetatable({}, { __mode = "k" })
                local ok, why = ensureHook(key, surv, ability, feat, function(self)
                    if on(feat) then
                        local seen = ghostSeen[feat]
                        if seen then seen[self] = true end
                        ghostApply(self, names)
                    end
                end)
                if not ok then ghostSeen[feat] = nil return false, why end
            end,
            stop = function()
                dropPre(key, feat)
                ghostRestore(feat, names)
            end,
        }
    end

    -- ------------------------------------------------------------ Jane Doe: Crystal
    local janeCfgs = setmetatable({}, { __mode = "k" })   -- Config.Crystal -> valores originais
    local function janeRefresh()
        for c, o in pairs(janeCfgs) do
            if type(c) == "table" then
                c.MaximumHoldTime = on("ChAJaneInfHold") and math.huge or o.hold
                local mc = on("ChAJaneMaxCharge")
                c.MaxChargeTime = mc and 0.01 or o.max
                c.MinChargeTime = mc and 0.01 or o.min
            end
        end
    end
    local function janePre(self)
        local c = type(self) == "table" and type(self.Config) == "table" and self.Config.Crystal
        if type(c) ~= "table" then return end
        if not janeCfgs[c] then
            janeCfgs[c] = {
                hold = c.MaximumHoldTime or 3, max = c.MaxChargeTime or 2, min = c.MinChargeTime or 0.5,
            }
        end
        janeRefresh()
    end
    local function makeJane(feat)
        return {
            start = function()
                return ensureHook("JaneDoe:Crystal", "JaneDoe", "Crystal", feat, janePre)
            end,
            stop = function()
                dropPre("JaneDoe:Crystal", feat)
                janeRefresh()
            end,
        }
    end

    -- ------------------------------------------------------------ 007n7 / Noob: LMS auto ability
    local lmsConns = {}
    local function lmsCheck()
        if not on("ChALMS") then return end
        local f = playersFolder("Survivors")
        if not f then return end
        local kids = f:GetChildren()
        if #kids ~= 1 then return end
        local me = kids[1]
        if me ~= lp.Character then return end
        if me.Name == "007n7" then
            fireAbility(cfg("cha_007ability"))
        elseif me.Name == "Noob" then
            fireAbility("Ghostburger")
        end
    end
    local function lmsStop()
        for k, c in pairs(lmsConns) do disc(c) lmsConns[k] = nil end
    end

    -- ------------------------------------------------------------ Auto invisivel (rage)
    local inv = { saved = setmetatable({}, { __mode = "k" }), track = nil, anim = nil, conns = {} }
    local INV_PARTS = { "Torso", "UpperTorso", "LowerTorso", "HumanoidRootPart", "Head" }
    local function setInvis(state)
        local ch = lp.Character
        if not ch then return end
        if not state then
            for _, n in ipairs(INV_PARTS) do
                local p = ch:FindFirstChild(n)
                if p and inv.saved[p] ~= nil then
                    p.CanCollide = inv.saved[p]
                    inv.saved[p] = nil
                end
            end
            if inv.track then pcall(function() inv.track:Stop() end) inv.track = nil end
        else
            for _, n in ipairs(INV_PARTS) do
                local p = ch:FindFirstChild(n)
                if p then
                    if inv.saved[p] == nil then inv.saved[p] = p.CanCollide end
                    p.CanCollide = false
                end
            end
            local hum = ch:FindFirstChildOfClass("Humanoid")
            local an = hum and hum:FindFirstChildOfClass("Animator")
            if an then
                if not inv.anim then
                    inv.anim = Instance.new("Animation")
                    inv.anim.AnimationId = "rbxassetid://75804462760596"
                end
                if inv.track then pcall(function() inv.track:Stop() end) end
                inv.track = an:LoadAnimation(inv.anim)
                inv.track:Play()
                inv.track:AdjustSpeed(0)
            end
        end
    end
    local function invHandle(ch)
        if not ch then return end
        disc(inv.conns.attr)
        local okc, ec = true, nil
        if ch.GetAttributeChangedSignal then okc, ec = pcall(function()
            inv.conns.attr = VXC(ch:GetAttributeChangedSignal("Undetectable"), function()
                if not on("ChAAutoInvis") then return end
                if ch.Parent and ch.Parent.Name == "Killers" then return end
                pcall(setInvis, ch:GetAttribute("Undetectable") == true)
            end)
        end) end
        if not okc then SV.err("PersonagensA", ec) end
        if ch.Parent and ch.Parent.Name ~= "Killers" then
            pcall(setInvis, ch:GetAttribute("Undetectable") == true)
        end
    end

    -- ------------------------------------------------------------ 007n7: botoes c00lgui
    local c00 = { conns = {}, cont = nil, hb = nil, busy = false }
    local sprMod
    local function getSpr()
        if sprMod then return sprMod end
        pcall(function()
            local sys = RS:FindFirstChild("Systems")
            local ch = sys and sys:FindFirstChild("Character")
            local gm = ch and ch:FindFirstChild("Game")
            local m = gm and gm:FindFirstChild("Sprinting")
            if m then
                local r = require(m)
                if type(r) == "table" then sprMod = r end
            end
        end)
        return sprMod
    end
    local function playerGui() return lp:FindFirstChild("PlayerGui") end

    local function clearC00Buttons()
        local pg = playerGui()
        if not pg then return end
        for _, n in ipairs({ "VisionXTr0llGui", "VisionXC00lCancel" }) do
            local g = pg:FindFirstChild(n, true)
            if g then pcall(function() g:Destroy() end) end
        end
    end

    local function preventTeleport(cancelUi)
        if c00.busy then return end
        c00.busy = true
        local t0 = os.clock()
        local lastCF
        disc(c00.hb)
        c00.hb = VXC(RunService.Heartbeat, function()
            local function finish()
                disc(c00.hb)
                c00.hb = nil
                c00.busy = false
            end
            local ch = lp.Character
            local hum = ch and ch:FindFirstChildOfClass("Humanoid")
            local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
            if not hrp or not hum or hum.Health <= 0 or os.clock() - t0 > 7 then finish() return end
            local ab = ch:FindFirstChild("c00lgui")
            if ab and cancelUi then
                local pg = playerGui()
                local tu = pg and pg:FindFirstChild("TemporaryUI", true)
                local bar = tu and tu:FindFirstChild("ProgressBar")
                if bar then bar:Destroy() end
                local sm = ch:FindFirstChild("SpeedMultipliers")
                local sp = sm and sm:FindFirstChild("c00lgui")
                if sp then sp:Destroy() end
                local an = hum:FindFirstChildOfClass("Animator")
                if an then
                    for _, tr in ipairs(an:GetPlayingAnimationTracks()) do
                        local a = tr.Animation
                        if tr.Name:lower():find("c00lgui", 1, true) or (a and a.Name:lower():find("c00lgui", 1, true)) then
                            tr:Stop()
                        end
                    end
                end
                local sprint = getSpr()
                if sprint then sprint.CanSprint = true end
                cancelUi = false
            end
            if not lastCF then lastCF = hrp.CFrame end
            if lastCF and (hrp.Position - lastCF.Position).Magnitude >= 40 then
                hrp.CFrame = lastCF
                finish()
            elseif ab then
                lastCF = hrp.CFrame
            end
        end)
    end

    local refreshC00
    local function ensureC00Conns()
        if not c00.conns.char then
            c00.conns.char = VXC(lp.CharacterAdded, function()
                task.delay(1, function()
                    if on("ChATrollC00l") or on("ChACancelC00l") then refreshC00() end
                end)
            end)
        end
        local pg = playerGui()
        local mu = pg and pg:FindFirstChild("MainUI")
        local cont = mu and mu:FindFirstChild("AbilityContainer")
        if cont and cont ~= c00.cont then
            disc(c00.conns.cont)
            c00.cont = cont
            c00.conns.cont = VXC(cont.ChildAdded, function(ch)
                if ch.Name == "c00lgui" then
                    task.delay(0, function()
                        if on("ChATrollC00l") or on("ChACancelC00l") then refreshC00() end
                    end)
                end
            end)
        end
        return cont
    end

    refreshC00 = function()
        clearC00Buttons()
        if not (on("ChATrollC00l") or on("ChACancelC00l")) then return end
        local ch = lp.Character
        if not ch or ch.Name ~= "007n7" then return end
        local cont = ensureC00Conns()
        local btn = cont and cont:FindFirstChild("c00lgui")
        if not btn then return end
        if on("ChATrollC00l") then
            local cl = btn:Clone()
            cl.Name = "VisionXTr0llGui"
            local nm = cl:FindFirstChild("AbilityName")
            if nm then nm.Text = "tr0llgui" end
            local kb = cl:FindFirstChild("KeybindName")
            if kb then kb:Destroy() end
            local db = cl:FindFirstChild("DropButton")
            if db then db:Destroy() end
            cl.Parent = cont
            cl.MouseButton1Click:Connect(function()
                local net = getNet()
                if net and type(net.FireServerConnection) == "function" then
                    net:FireServerConnection("UseActorAbility", "REMOTE_EVENT", "c00lgui")
                    preventTeleport(false)
                end
            end)
        end
        if on("ChACancelC00l") then
            local drop = RS:FindFirstChild("DropButton", true)
            if drop and drop:IsA("GuiButton") then
                local cl = drop:Clone()
                cl.Name = "VisionXC00lCancel"
                cl.Parent = btn
                cl.MouseButton1Click:Connect(function()
                    if lp.Character and lp.Character:FindFirstChild("c00lgui") then preventTeleport(true) end
                end)
            end
        end
    end

    local function c00Start()
        ensureC00Conns()
        refreshC00()
    end
    local function c00Stop()
        if on("ChATrollC00l") or on("ChACancelC00l") then
            refreshC00()
            return
        end
        for k, c in pairs(c00.conns) do disc(c) c00.conns[k] = nil end
        c00.cont = nil
        disc(c00.hb)
        c00.hb = nil
        c00.busy = false
        clearC00Buttons()
    end

    -- ------------------------------------------------------------ 007n7: BodyBlock (redireciona o mouse)
    local mouseOrig, mouseFn
    local function entities(folderName)
        local out = {}
        local f = playersFolder(folderName)
        if f then
            for _, e in ipairs(f:GetChildren()) do
                local hum = e:FindFirstChild("Humanoid")
                if root(e) and hum and hum.Health > 0 then out[#out + 1] = e end
            end
        end
        return out
    end
    local function bbTarget()
        local t = cfg("cha_bb_target")
        if t == "Yourself" then return lp.Character end
        if t == "Killer" then return entities("Killers")[1] end
        local sv = entities("Survivors")
        if t == "Survivor" then return sv[1] end
        if t == "Nearest Survivor" then
            local r0 = root(lp.Character)
            if not r0 then return nil end
            local best, bd
            for _, e in ipairs(sv) do
                if e ~= lp.Character then
                    local d = (root(e).Position - r0.Position).Magnitude
                    if not bd or d < bd then best, bd = e, d end
                end
            end
            return best
        end
        if t == "Lowest HP" then
            local best, bh
            for _, e in ipairs(sv) do
                local h = e.Humanoid.Health
                if not bh or h < bh then best, bh = e, h end
            end
            return best
        end
        return nil
    end
    local function bbPosition(e)
        local hrp = root(e)
        if not hrp then return nil end
        local vel = hrp.AssemblyLinearVelocity
        local dir = vel.Magnitude > 1 and vel.Unit or hrp.CFrame.LookVector
        local base = hrp.Position + vel * (cfg("cha_bb_pred") / 100)
        local dist = cfg("cha_bb_dist")
        local b = cfg("cha_bb_behavior")
        local t = os.clock()
        if b == "Front" then return base + dir * dist end
        if b == "Back" then return base - dir * dist end
        if b == "Orbit" then
            return base + Vector3.new(math.sin(t * 4) * dist, 0, math.cos(t * 4) * dist)
        end
        if b == "Strafe" then
            local right = hrp.CFrame.RightVector
            return base + dir * dist + right * (math.sin(t * 6) * (dist / 1.5))
        end
        if b == "Run Away" then
            local mine = root(lp.Character)
            if mine then return mine.Position + mine.CFrame.LookVector * (dist * 1.5) end
        end
        return base
    end

    -- ------------------------------------------------------------ Elliot: Inf Rush Hour
    local rushRun = 0
    local function mkStr(s) return string.pack("<Bi4", 3, #s) .. s end
    local function mkNum(n) return string.pack("<Bd", 2, n) end
    local function rushMeta()
        local B = buffer.fromstring
        return {
            NoStack = { B(mkStr("HitSpeedBonus")) },
            MaxLevel = B(mkNum(10)),
            Description = B(mkStr("Increases your movement speed.\nEvery level of this status increases speed by 10%.")),
            Duration = B(mkNum(3)),
            Stackable = B("\1\0"),
            Level = B(mkNum(3)),
        }
    end
    local function rushApply(ch)
        local B = buffer.fromstring
        local re = getRemote()
        if not re then return end
        firesignal(re.OnClientEvent, 3, {
            B(mkStr("Speed")),
            {
                Removed = B("\0"),
                Data = rushMeta(),
                Character = ch,
                Player = lp,
                TimePast = B(mkNum(0)),
                Applied = B("\0"),
                Level = B(mkNum(3)),
                AppliedFrom = B(mkStr("None")),
                TimeRequired = B(mkNum(3)),
            },
            rushMeta(),
        })
    end

    -- ------------------------------------------------------------ registro
    SV.register({
        S = {
            cha_007ability = "c00lgui",
            cha_rushrate = 3,
            cha_bb_target = "Killer",
            cha_bb_behavior = "Normal",
            cha_bb_dist = 7,
            cha_bb_pred = 15,
        },
        F = {
            ChALMS = {
                start = function()
                    local f = playersFolder("Survivors")
                    if not f then return false, "pasta Survivors nao achada" end
                    if not getRemote() then return false, "remoto do jogo nao achado" end
                    lmsStop()
                    lmsConns.added = VXC(f.ChildAdded, lmsCheck)
                    lmsConns.removed = VXC(f.ChildRemoved, lmsCheck)
                    lmsCheck()
                end,
                stop = lmsStop,
            },
            ChAAutoInvis = {
                start = function()
                    disc(inv.conns.char)
                    if lp.Character then invHandle(lp.Character) end
                    inv.conns.char = VXC(lp.CharacterAdded, invHandle)
                end,
                stop = function()
                    for k, c in pairs(inv.conns) do disc(c) inv.conns[k] = nil end
                    pcall(setInvis, false)
                    if inv.anim then pcall(function() inv.anim:Destroy() end) inv.anim = nil end
                end,
            },
            ChAGhostPunch = makeGhost("ChAGhostPunch", "Guest1337:Punch", "Guest1337", "Punch", { "Punch", "ParryPunch" }),
            ChAGhostBlock = makeGhost("ChAGhostBlock", "Guest1337:Block", "Guest1337", "Block", { "Block" }),
            ChAGhostCrystal = makeGhost("ChAGhostCrystal", "JaneDoe:Crystal", "JaneDoe", "Crystal", { "CrystalThrowCharge", "CrystalThrow" }),
            ChAGhostHatchet = makeGhost("ChAGhostHatchet", "JaneDoe:Axe", "JaneDoe", "Axe", { "Axe" }),
            ChAGhostShoot = makeGhost("ChAGhostShoot", "Chance:Shoot", "Chance", "Shoot", { "AimGun", "GunFire", "GunExplode", "GunFail" }),
            ChAJaneInfHold = makeJane("ChAJaneInfHold"),
            ChAJaneMaxCharge = makeJane("ChAJaneMaxCharge"),
            ChATrollC00l = { start = c00Start, stop = c00Stop },
            ChACancelC00l = { start = c00Start, stop = c00Stop },
            ChABodyBlock = {
                start = function()
                    if type(hookfunction) ~= "function" then return false, "executor sem hookfunction" end
                    if mouseOrig then return end
                    local fn
                    pcall(function()
                        fn = require(RS.Systems.Player.Miscellaneous.GetPlayerMousePosition).GetMousePos
                    end)
                    if type(fn) ~= "function" then return false, "GetMousePos nao achado" end
                    mouseFn = fn
                    mouseOrig = hookfunction(fn, function(...)
                        if on("ChABodyBlock") and charName() == "007n7" then
                            local ok, pos = pcall(function()
                                local t = bbTarget()
                                return t and bbPosition(t)
                            end)
                            if ok and pos then return pos end
                        end
                        return mouseOrig(...)
                    end)
                    if type(mouseOrig) ~= "function" then
                        mouseOrig = nil
                        return false, "hook falhou"
                    end
                end,
                stop = function() end,   -- o hook fica passivo (sem efeito) quando desligado
            },
            ChARushHour = {
                start = function()
                    if type(buffer) ~= "table" or not buffer.fromstring then return false, "executor sem buffer" end
                    if type(firesignal) ~= "function" then return false, "executor sem firesignal" end
                    if not getRemote() then return false, "remoto do jogo nao achado" end
                    rushRun = rushRun + 1
                    local me = rushRun
                    task.spawn(function()
                        while on("ChARushHour") and rushRun == me do
                            local ch = lp.Character
                            if ch and ch.Name == "Elliot" then
                                local ok, e = pcall(rushApply, ch)
                                if not ok then SV.err("PersonagensA", e) end
                            end
                            local r = cfg("cha_rushrate")
                            task.wait(r > 0 and r or 3)
                        end
                    end)
                end,
                stop = function() rushRun = rushRun + 1 end,
            },
        },
        spec = {
            tab = "Personagens",
            cards = {
                { title = "007n7", col = 1, open = true, items = {
                    { t = "feature", key = "ChALMS", label = "LMS auto habilidade", desc = "007n7/Noob quando sobra 1" },
                    { t = "cycle", key = "cha_007ability", label = "Habilidade do 007n7", options = { "Clone", "c00lgui" } },
                    { t = "feature", key = "ChACancelC00l", label = "Cancelar c00lgui", desc = "Botao para cancelar a hab." },
                    { t = "caption", text = "ARRISCADO" },
                    { t = "feature", key = "ChAAutoInvis", label = "Auto invis (rage)", desc = "Invisivel ao ficar indetectavel" },
                    { t = "feature", key = "ChATrollC00l", label = "Troll c00lgui (rage)", desc = "Botao tr0llgui sem teleporte" },
                } },
                { title = "Jane Doe", col = 2, open = true, items = {
                    { t = "feature", key = "ChAJaneInfHold", label = "Cristal: segurar infinito", desc = "Sem limite de tempo" },
                    { t = "feature", key = "ChAJaneMaxCharge", label = "Cristal: carga max.", desc = "Carga instantanea" },
                    { t = "feature", key = "ChAGhostCrystal", label = "Ghost Crystal Pitch", desc = "Sem animacao ao jogar" },
                    { t = "feature", key = "ChAGhostHatchet", label = "Ghost Hatchet", desc = "Sem animacao do machado" },
                } },
                { title = "Elliot", col = 1, items = {
                    { t = "feature", key = "ChARushHour", label = "Inf Rush Hour (local)", desc = "Buff de velocidade local" },
                    { t = "slider", key = "cha_rushrate", label = "Intervalo do buff", min = 0.5, max = 10, step = 0.5, suffix = "s" },
                } },
                { title = "Guest 1337", col = 2, items = {
                    { t = "feature", key = "ChAGhostPunch", label = "Ghost Punch", desc = "Soco sem animacao" },
                    { t = "feature", key = "ChAGhostBlock", label = "Ghost Block", desc = "Bloqueio sem animacao" },
                } },
                { title = "Chance", col = 1, items = {
                    { t = "feature", key = "ChAGhostShoot", label = "Ghost Shoot", desc = "Tiro sem animacao" },
                } },
                { title = "007n7 BodyBlock", col = 2, items = {
                    { t = "feature", key = "ChABodyBlock", label = "BodyBlock", desc = "Mouse vai ate o alvo escolhido" },
                    { t = "cycle", key = "cha_bb_target", label = "Alvo", options = { "Yourself", "Killer", "Survivor", "Nearest Survivor", "Lowest HP" } },
                    { t = "cycle", key = "cha_bb_behavior", label = "Comportamento", options = { "Normal", "Orbit", "Front", "Back", "Run Away", "Strafe" } },
                    { t = "slider", key = "cha_bb_dist", label = "Distancia", min = 2, max = 20, step = 1, suffix = " st" },
                    { t = "slider", key = "cha_bb_pred", label = "Predicao", min = 0, max = 30, step = 1 },
                } },
            },
        },
        diagnose = function()
            local n = 0
            for _ in pairs(hooks) do n = n + 1 end
            local act = {}
            for _, k in ipairs({ "ChALMS", "ChAAutoInvis", "ChARushHour", "ChABodyBlock", "ChATrollC00l", "ChACancelC00l" }) do
                if on(k) then act[#act + 1] = k end
            end
            return "PersonagensA: hooks=" .. n .. " mouseHook=" .. tostring(mouseOrig ~= nil)
                .. " ativos=" .. (#act > 0 and table.concat(act, ",") or "nenhum")
        end,
    })
end

Survivor.__names[#Survivor.__names + 1] = "PersonagensB"
Survivor.__mods[#Survivor.__mods + 1] = function(SV)
    local lp = Players.LocalPlayer
    local RS = game:GetService("ReplicatedStorage")
    local WS = workspace

    local function on(name) return SV.S.On and SV.S.On[name] == true end
    local function cfg(k) return SV.S[k] end
    local function root(ch) return ch and ch:FindFirstChild("HumanoidRootPart") end
    local function charName()
        local ch = lp.Character
        return ch and ch.Name
    end
    local function playersFolder(name)
        local p = WS:FindFirstChild("Players")
        return p and p:FindFirstChild(name)
    end
    local function disc(c) if c then pcall(function() c:Disconnect() end) end end

    -- ------------------------------------------------------------ rede / habilidades
    local remote
    local function getRemote()
        if remote and remote.Parent then return remote end
        pcall(function()
            local mods = RS:FindFirstChild("Modules")
            remote = mods and mods:FindFirstChild("RemoteEvent", true)
        end)
        return remote
    end

    local function fireAbility(name)
        local re = getRemote()
        if not re or type(buffer) ~= "table" or not buffer.fromstring then return false end
        return (pcall(function()
            re:FireServer("UseActorAbility", { buffer.fromstring(string.pack("<Bi4", 3, #name) .. name) })
        end))
    end

    local function getNet()
        local g = (getgenv and getgenv()) or _G
        if type(g.__CURSEDSAKEN_NETWORK_LIBRARY) == "table" then return g.__CURSEDSAKEN_NETWORK_LIBRARY end
        local lib
        pcall(function()
            local mods = RS:FindFirstChild("Modules")
            local n = mods and mods:FindFirstChild("Network")
            if n and not n:IsA("ModuleScript") then n = n:FindFirstChild("Network") end
            if n and n:IsA("ModuleScript") then
                local r = require(n)
                if type(r) == "table" then lib = r end
            end
        end)
        return lib
    end

    -- Behavior (ModuleScript) e modulo carregado de um sobrevivente
    local function getBehaviorInst(surv)
        local a = RS:FindFirstChild("Assets")
        local sf = a and a:FindFirstChild("Survivors")
        local f = sf and sf:FindFirstChild(surv)
        return f and f:FindFirstChild("Behavior")
    end
    local function getBehavior(surv)
        local res
        pcall(function()
            local b = getBehaviorInst(surv)
            if b then
                local r = require(b)
                if type(r) == "table" then res = r end
            end
        end)
        return res
    end
    local function getUtil()
        local res
        pcall(function()
            local m = RS:FindFirstChild("Modules")
            local u = m and m:FindFirstChild("Utilities")
            local ut = u and u:FindFirstChild("Util")
            if ut then res = require(ut) end
        end)
        return res
    end
    local Spr
    local function getSpr()
        if Spr then return Spr end
        pcall(function()
            local s = RS:FindFirstChild("Systems")
            local c = s and s:FindFirstChild("Character")
            local g = c and c:FindFirstChild("Game")
            local m = g and g:FindFirstChild("Sprinting")
            if m then Spr = require(m) end
        end)
        return Spr
    end

    -- ------------------------------------------------------------ infra: loops e conexoes
    local loops, conns = {}, {}
    local function startLoop(name, wait, fn)
        local id = {}
        loops[name] = id
        local acc, busy = wait, false   -- executa ja no primeiro frame
        disc(conns["L_" .. name])
        conns["L_" .. name] = VXC(RunService.Heartbeat, function(dt)
            if loops[name] ~= id or not on(name) then return end
            acc = acc + (dt or 0)
            if busy or acc < wait then return end
            acc = 0
            busy = true
            local ok, e = pcall(fn)
            busy = false
            if not ok then SV.err("PersonagensB", e) end
        end)
    end
    local function stopLoop(name)
        loops[name] = nil
        disc(conns["L_" .. name])
        conns["L_" .. name] = nil
    end
    local function startConn(name, fn)
        disc(conns[name])
        conns[name] = VXC(RunService.Heartbeat, function(dt)
            local ok, e = pcall(fn, dt)
            if not ok then SV.err("PersonagensB", e) end
        end)
    end
    local function stopConn(name)
        disc(conns[name])
        conns[name] = nil
    end

    -- ------------------------------------------------------------ hook de __namecall (Anti Rebound / Chance Storing)
    local nc = { installed = false, storing = false }
    local function ensureNamecall()
        if nc.installed then return true end
        if type(hookmetamethod) ~= "function" or type(getnamecallmethod) ~= "function" then
            return false, "executor sem hookmetamethod"
        end
        local old
        local function handler(self, ...)
            local reb, sto = on("ChBAntiRebound"), on("ChBChanceStore")
            if (reb or sto) and not nc.storing and self == remote and getnamecallmethod() == "FireServer" then
                local args = { ... }
                local a1 = args[1]
                local me = lp.Name
                if reb and type(a1) == "string" then
                    if a1 == me .. "SkateRebound" then return end
                    if a1 == me .. "StopSkate" and type(args[2]) == "table" then
                        for _, v in ipairs(args[2]) do
                            if typeof(v) == "Instance" then
                                nc.storing = true
                                pcall(function()
                                    remote:FireServer(me .. "StopSkate", { buffer.fromstring("\"Manual\"") })
                                end)
                                nc.storing = false
                                return
                            end
                        end
                    end
                end
                if sto and type(a1) == "string" and a1 == me .. "ChanceFireShot" then
                    task.delay(tonumber(cfg("chb_store_delay")) or 2, function()
                        local rt = root(lp.Character)
                        if rt and remote then
                            local look = rt.CFrame.LookVector
                            nc.storing = true
                            pcall(function() remote:FireServer(a1, { Vector3.new(look.X, look.Y, look.Z) }) end)
                            nc.storing = false
                        end
                    end)
                    return
                end
            end
            return old(self, ...)
        end
        getRemote()
        old = hookmetamethod(game, "__namecall", (type(newcclosure) == "function" and newcclosure(handler)) or handler)
        if type(old) ~= "function" then return false, "hook falhou" end
        nc.installed = true
        return true
    end

    -- ------------------------------------------------------------ hook de habilidade (pre-callbacks)
    local hooks = {}
    local function ensureHook(key, surv, ability, id, pre)
        if type(hookfunction) ~= "function" then return false, "executor sem hookfunction" end
        local h = hooks[key]
        if not h then
            local beh = getBehavior(surv)
            local ab = beh and type(beh.Abilities) == "table" and beh.Abilities[ability]
            local cb = ab and ab.Callback
            if type(cb) ~= "function" then return false, "habilidade " .. ability .. " nao encontrada" end
            h = { pres = {} }
            local orig
            orig = hookfunction(cb, function(self, ...)
                for _, p in pairs(h.pres) do
                    local ok, e = pcall(p, self, ...)
                    if not ok then SV.err("PersonagensB", e) end
                end
                if type(orig) == "function" then return orig(self, ...) end
            end)
            if type(orig) ~= "function" then return false, "hook falhou" end
            hooks[key] = h
        end
        h.pres[id] = pre
        return true
    end
    local function dropPre(key, id)
        local h = hooks[key]
        if h then h.pres[id] = nil end
    end

    local function nearestIn(folder, from, maxDist)
        local best, bd
        if not folder then return nil end
        for _, m in ipairs(folder:GetChildren()) do
            local r = m:FindFirstChild("HumanoidRootPart")
            local h = m:FindFirstChildWhichIsA("Humanoid")
            if r and h and h.Health > 0 and m ~= lp.Character then
                local d = (from - r.Position).Magnitude
                if d <= (bd or maxDist) then best, bd = m, d end
            end
        end
        return best, bd
    end

    -- ============================================================ VEERONICA
    local gcCache = {}
    local function applyGc(vals, byKey)
        local beh = getBehavior("Veeronica")
        if beh then for k, v in pairs(vals) do beh[k] = v end end
        if type(getgc) ~= "function" then return end
        -- getgc(true) trava o jogo: guarda as tabelas achadas por alguns segundos
        local keys = {}
        for k in pairs(vals) do keys[#keys + 1] = k end
        table.sort(keys)
        local id = "gc:" .. (byKey and table.concat(keys, "|") or "veeronica") -- nunca igual a um nome de atributo
        local hit = gcCache[id]
        if not hit or os.clock() - hit.at > 5 then
            hit = { at = os.clock(), list = setmetatable({}, { __mode = "v" }) }
            for _, t in pairs(getgc(true)) do
                if type(t) == "table" and t ~= gcCache and t ~= vals then
                    local match = (not byKey) and rawget(t, "DisplayName") == "Veeronica"
                    if byKey then
                        for _, k in ipairs(keys) do
                            if rawget(t, k) then match = true break end
                        end
                    end
                    if match then hit.list[#hit.list + 1] = t end
                end
            end
            gcCache[id] = hit
        end
        for _, t in pairs(hit.list) do
            for k, v in pairs(vals) do
                if not byKey or rawget(t, k) then t[k] = v end
            end
        end
    end

    local autoTrickDown = false
    local function performTrick()
        if not UserInputService.TouchEnabled or UserInputService.MouseEnabled then
            local vim = game:GetService("VirtualInputManager")
            vim:SendKeyEvent(true, Enum.KeyCode.Space, false, game)
            task.wait(0.05)
            vim:SendKeyEvent(false, Enum.KeyCode.Space, false, game)
        elseif type(getconnections) == "function" then
            local pg = lp:FindFirstChild("PlayerGui")
            local mu = pg and pg:FindFirstChild("MainUI")
            local btn = mu and mu:FindFirstChild("SprintingButton")
            if btn then
                for _, c in pairs(getconnections(btn.MouseButton1Down)) do pcall(function() c:Fire() end) end
                task.wait(0.05)
                for _, c in pairs(getconnections(btn.MouseButton1Up)) do pcall(function() c:Fire() end) end
                for _, c in pairs(getconnections(btn.Activated)) do pcall(function() c:Fire() end) end
            end
        end
    end

    local F_AutoTrick = {
        start = function()
            startLoop("ChBAutoTrick", 0, function()
                local ch = lp.Character
                if ch and ch.Name == "Veeronica" then
                    local bi = getBehaviorInst("Veeronica")
                    local hl = bi and bi:FindFirstChild("Highlight")
                    if hl and hl.Adornee == ch then
                        performTrick()
                        task.wait(0.1)
                    end
                end
            end)
        end,
        stop = function() stopLoop("ChBAutoTrick") end,
    }

    local F_SkateControl = {
        start = function()
            if not getBehavior("Veeronica") then return false, "Veeronica nao encontrada" end
            applyGc({ Sk8TurnControl = 6.5 }, true)
        end,
        stop = function() pcall(applyGc, { Sk8TurnControl = 0.65 }, true) end,
    }

    local F_AntiRebound = {
        start = function()
            getRemote()
            if not remote then return false, "remote nao encontrado" end
            return ensureNamecall()
        end,
        stop = function() end, -- o hook fica passivo (flag desligada)
    }

    local F_UnlimSk8 = {
        start = function()
            startConn("ChBUnlimSk8", function()
                local rt = root(lp.Character)
                if rt and rt:FindFirstChild("SkatePointer") then
                    local sp = getSpr()
                    if sp and sp.MaxStamina then sp.Stamina = sp.MaxStamina end
                end
            end)
        end,
        stop = function() stopConn("ChBUnlimSk8") end,
    }

    local F_AutoFarm = {
        start = function()
            if not getRemote() then return false, "remote nao encontrado" end
            startLoop("ChBAutoFarmSk8", 0.5, function()
                local re = getRemote()
                if re then re:FireServer(lp.Name .. "SkateTrick", {}) end
            end)
        end,
        stop = function() stopLoop("ChBAutoFarmSk8") end,
    }

    local STAT_DEFAULT = {
        Sk8Speed = 1.15, Sk8SpeedExhaust = 1.15, Sk8TrickAirborneSpeed = 1.42,
        Sk8BumpPower = 11.9, Sk8BumpChargedPower = 15,
        Sk8TrickStamina = 10, Sk8TrickStaminaNerfed = 4, Sk8TrickCooldown = 1,
    }
    local function statValues()
        local sp, air, bump = cfg("chb_sk8_speed"), cfg("chb_sk8_air"), cfg("chb_sk8_bump")
        local st, cd = cfg("chb_sk8_stam"), cfg("chb_sk8_cd")
        return {
            Sk8Speed = sp, Sk8SpeedExhaust = sp, Sk8TrickAirborneSpeed = air,
            Sk8BumpPower = bump, Sk8BumpChargedPower = bump,
            Sk8TrickStamina = st, Sk8TrickStaminaNerfed = st, Sk8TrickCooldown = cd,
        }
    end
    local F_CustomStats = {
        start = function()
            if not getBehavior("Veeronica") then return false, "Veeronica nao encontrada" end
            local lastSig
            startLoop("ChBCustomStats", 0.5, function()
                local v = statValues()
                local sig = table.concat({ v.Sk8Speed, v.Sk8TrickAirborneSpeed, v.Sk8BumpPower,
                    v.Sk8TrickStamina, v.Sk8TrickCooldown }, "|")
                if sig ~= lastSig then
                    lastSig = sig
                    applyGc(v, false)
                end
            end)
        end,
        stop = function()
            stopLoop("ChBCustomStats")
            pcall(applyGc, STAT_DEFAULT, false)
        end,
    }

    -- Sk8 em qualquer lugar (rage)
    local function sk8Hook(abs)
        if type(abs) ~= "table" then return end
        local ab = abs.Sk8
        if type(ab) ~= "table" or ab.__bypassed then return end
        local cb = ab.Callback
        if type(cb) ~= "function" then return end
        ab.__origCallback = cb
        ab.__bypassed = true
        ab.Callback = function(self, arg)
            if arg == "BAD" then arg = nil end
            return cb(self, arg)
        end
    end
    local function sk8Unhook(abs)
        if type(abs) ~= "table" then return end
        local ab = abs.Sk8
        if type(ab) ~= "table" or not ab.__bypassed then return end
        if ab.__origCallback then
            ab.Callback = ab.__origCallback
            ab.__origCallback = nil
        end
        ab.__bypassed = nil
    end
    local function sk8Actor(util)
        if not util or type(util.GetActor) ~= "function" then return nil end
        local ok, a = pcall(util.GetActor, util, lp)
        if ok and type(a) == "table" then return a end
        return nil
    end
    local function sk8Tick()
        local beh, util = getBehavior("Veeronica"), getUtil()
        if beh and beh.Abilities then sk8Hook(beh.Abilities) end
        local a = sk8Actor(util)
        if a then
            if a.Behavior and a.Behavior.Abilities then sk8Hook(a.Behavior.Abilities) end
            if a.State then a.State.InZone = true end
        end
        if util and type(util.ToggleLockForAbilityIcon) == "function" then
            pcall(function() util:ToggleLockForAbilityIcon("Sk8", "NoCharges", false) end)
        end
    end
    local F_Sk8Everywhere = {
        start = function()
            if not getBehavior("Veeronica") then return false, "Veeronica nao encontrada" end
            startLoop("ChBSk8Everywhere", 0.5, sk8Tick)
        end,
        stop = function()
            stopLoop("ChBSk8Everywhere")
            local beh, util = getBehavior("Veeronica"), getUtil()
            if beh and beh.Abilities then sk8Unhook(beh.Abilities) end
            local a = sk8Actor(util)
            if a and a.Behavior and a.Behavior.Abilities then sk8Unhook(a.Behavior.Abilities) end
        end,
    }

    local F_AutoPhase = {
        start = function()
            if not getNet() then return false, "Network nao encontrada" end
            startLoop("ChBAutoPhase", 0.5, function()
                local net = getNet()
                local ch = lp.Character
                local kf = playersFolder("Killers")
                if net and ch and ch.Name == "Veeronica" and kf then
                    for _, k in ipairs(kf:GetChildren()) do
                        if not on("ChBAutoPhase") then break end
                        local h = k:FindFirstChildOfClass("Humanoid")
                        if h and h.Health > 0 then
                            pcall(function()
                                net:FireServerConnection(lp.Name .. "SkatePhase", "REMOTE_EVENT", k)
                            end)
                            local beh = getBehavior("Veeronica")
                            task.wait(((beh and beh.Sk8PhaseTime) or 3) + 0.6)
                        end
                    end
                end
            end)
        end,
        stop = function() stopLoop("ChBAutoPhase") end,
    }

    -- ============================================================ TWO TIME (Auto Backstab / GlideStab)
    local bs = { busy = false, last = 0, atk = nil, trk = {}, noclipped = {}, killerAnimId = "89448354637442" }

    local function abilityReady(name)
        local pg = lp:FindFirstChild("PlayerGui")
        local mu = pg and pg:FindFirstChild("MainUI")
        local ac = mu and mu:FindFirstChild("AbilityContainer")
        local ab = ac and ac:FindFirstChild(name)
        local cd = ab and ab:FindFirstChild("CooldownTime")
        return cd and (cd.Text == "" or cd.Text == " ") or false
    end
    local function playingGlide(ch)
        local h = ch:FindFirstChildWhichIsA("Humanoid")
        if not h then return false end
        for _, tr in ipairs(h:GetPlayingAnimationTracks()) do
            if tr.Animation and string.find(tostring(tr.Animation.AnimationId), bs.killerAnimId) then
                return true
            end
        end
        return false
    end
    local function inRange(me, tgt)
        local d = (me.Position - tgt.Position).Magnitude
        return d <= (tonumber(cfg("chb_bs_dist")) or 8)
    end
    local function updateTracker()
        local kf = playersFolder("Killers")
        if not kf then return end
        local now = os.clock()
        for _, m in ipairs(kf:GetChildren()) do
            local r = m:FindFirstChild("HumanoidRootPart")
            if r then
                local old = bs.trk[r]
                local pos, look = r.Position, r.CFrame.LookVector
                if old and old.t and old.pos then
                    local dt = now - old.t
                    if dt > 0 then
                        local v = (pos - old.pos) / dt
                        local vel = old.vel and old.vel:Lerp(v, math.clamp(dt * 10, 0, 1)) or v
                        bs.trk[r] = { pos = pos, look = look, vel = vel, t = now, prevLook = old.look }
                    else
                        bs.trk[r] = { pos = pos, look = look, vel = Vector3.new(0, 0, 0), t = now, prevLook = old.look }
                    end
                else
                    bs.trk[r] = { pos = pos, look = look, vel = Vector3.new(0, 0, 0), t = now, prevLook = look }
                end
            end
        end
    end
    local function desiredCFrame(tgt)
        local c = tgt.CFrame
        local p = c.Position - (c.LookVector.Unit * 1.7)
        p = Vector3.new(p.X, c.Position.Y, p.Z)
        if not cfg("chb_bs_pred") then
            return CFrame.new(p, p + c.LookVector.Unit)
        end
        local tr = bs.trk[tgt]
        local vel = (tr and tr.vel) or tgt.Velocity or Vector3.new(0, 0, 0)
        local flat = Vector3.new(vel.X, 0, vel.Z)
        local off = flat * 0.12 * 0.6
        local fwd, rgt = c.LookVector, c.RightVector
        local a = fwd * (off:Dot(fwd))
        local b = rgt * (off:Dot(rgt))
        local turn = Vector3.new(0, 0, 0)
        if tr and tr.prevLook then
            local dl = fwd - tr.prevLook
            turn = rgt * (dl:Dot(rgt) * 3.0 * 0.6)
        end
        local o = a + b + turn
        local np = p + Vector3.new(o.X, 0, o.Z)
        return CFrame.new(np, np + c.LookVector.Unit)
    end
    local function endAttack(ch)
        disc(bs.atk)
        bs.atk = nil
        bs.busy = false
        local h = ch and ch:FindFirstChildOfClass("Humanoid")
        if h then h.AutoRotate = true end
    end
    local function execAttack(ch, me, tgt)
        bs.busy = true
        local hum = ch:FindFirstChildOfClass("Humanoid")
        if hum then hum.AutoRotate = false end
        task.spawn(function()
            task.wait(0.08)
            if on("ChBAutoBackstab") then fireAbility("Dagger") end
        end)
        local t0 = os.clock()
        disc(bs.atk)
        bs.atk = VXC(RunService.Heartbeat, function()
            if os.clock() - t0 >= 0.7 or not me.Parent or not tgt.Parent or not on("ChBAutoBackstab") then
                endAttack(ch)
                return
            end
            local mode = cfg("chb_bs_type")
            if mode == "Auto stab" then
                local p = me.Position
                me.CFrame = CFrame.new(p, p + tgt.CFrame.LookVector)
            else
                local cf = desiredCFrame(tgt)
                if mode == "Lerp" then me.CFrame = me.CFrame:Lerp(cf, 0.37) else me.CFrame = cf end
            end
        end)
    end
    local function restoreNoclip()
        for part, v in pairs(bs.noclipped) do
            if part and part.Parent then pcall(function() part.CanCollide = v end) end
            bs.noclipped[part] = nil
        end
    end
    local function bsMain()
        if bs.busy then return end
        local ch = lp.Character
        local me = root(ch)
        if not me then return end
        local kf = playersFolder("Killers")
        local target, td = nil, tonumber(cfg("chb_bs_dist")) or 8
        if kf then
            for _, k in ipairs(kf:GetChildren()) do
                local r = k:FindFirstChild("HumanoidRootPart")
                local h = k:FindFirstChildWhichIsA("Humanoid")
                if r and h and h.Health > 0 and inRange(me, r) then
                    local d = (me.Position - r.Position).Magnitude
                    if d <= td then td, target = d, k end
                end
            end
        end
        if not target then
            if next(bs.noclipped) then restoreNoclip() end
            return
        end
        local tr = target:FindFirstChild("HumanoidRootPart")
        if cfg("chb_bs_noclip") then
            for _, p in ipairs(target:GetDescendants()) do
                if p:IsA("BasePart") then
                    if bs.noclipped[p] == nil then bs.noclipped[p] = p.CanCollide end
                    p.CanCollide = false
                end
            end
        elseif next(bs.noclipped) then
            restoreNoclip()
        end
        if on("ChBGlideStab") and playingGlide(ch) then
            if cfg("chb_glide_type") == "Teleport" then
                me.CFrame = desiredCFrame(tr)
            else
                me.CFrame = CFrame.lookAt(me.Position, tr.Position)
            end
            return
        end
        if on("ChBAutoBackstab") and abilityReady("Dagger") then
            if os.clock() - bs.last < 5 then return end
            bs.last = os.clock()
            execAttack(ch, me, tr)
        end
    end
    local function bsUpdate()
        local need = on("ChBAutoBackstab") or on("ChBGlideStab")
        if need and not conns.ChBBsMain then
            startConn("ChBBsTrack", updateTracker)
            startConn("ChBBsMain", bsMain)
        elseif not need and conns.ChBBsMain then
            stopConn("ChBBsTrack")
            stopConn("ChBBsMain")
            bs.trk = {}
            restoreNoclip()
            endAttack(lp.Character)
        end
    end
    local F_AutoBackstab = {
        start = function() bsUpdate() end,
        stop = function() bsUpdate() end,
    }
    local F_GlideStab = {
        start = function() bsUpdate() end,
        stop = function() bsUpdate() end,
    }

    -- ============================================================ CHANCE
    local F_CoinFlip = {
        start = function()
            startLoop("ChBCoinFlip", 1.85, function()
                local ch = lp.Character
                if ch and ch.Name == "Chance" then
                    local lbl
                    pcall(function()
                        lbl = lp.PlayerGui.MainUI.AbilityContainer.Shoot.Charges
                    end)
                    if lbl and lbl.Text ~= "3" then fireAbility("CoinFlip") end
                end
            end)
        end,
        stop = function() stopLoop("ChBCoinFlip") end,
    }

    local F_Store = {
        start = function()
            getRemote()
            if not remote then return false, "remote nao encontrado" end
            return ensureNamecall()
        end,
        stop = function() end,
    }

    local function spinRoot(dur)
        local rt = root(lp.Character)
        if not rt then return end
        local t0 = tick()
        local c
        c = VXC(RunService.RenderStepped, function()
            if not rt.Parent then disc(c) return end
            local el = tick() - t0
            if el <= dur then
                rt.CFrame = CFrame.new(rt.Position) * CFrame.Angles(0, math.rad(360 * (el / dur)), 0)
            else
                disc(c)
            end
        end)
    end

    local shoot = { anim = nil, added = nil, ids = {} }
    local function shootIds()
        local ids = {}
        pcall(function()
            local a = RS:FindFirstChild("Assets")
            local sv = a and a:FindFirstChild("Survivors")
            local ch = sv and sv:FindFirstChild("Chance")
            local cf = ch and ch:FindFirstChild("Config")
            if cf then
                local c = require(cf)
                if c and c.Animations and c.Animations.AimGun then ids[#ids + 1] = c.Animations.AimGun end
            end
            local sk = a and a:FindFirstChild("Skins")
            local ss = sk and sk:FindFirstChild("Survivors")
            local cs = ss and ss:FindFirstChild("Chance")
            if cs then
                for _, v in ipairs(cs:GetChildren()) do
                    local c2 = v:FindFirstChild("Config")
                    if c2 then
                        local c = require(c2)
                        if c and c.Animations and c.Animations.AimGun then ids[#ids + 1] = c.Animations.AimGun end
                    end
                end
            end
        end)
        return ids
    end
    local function shootConnect()
        disc(shoot.anim)
        shoot.anim = nil
        local h = lp.Character and lp.Character:FindFirstChild("Humanoid")
        if not h then return end
        shoot.anim = VXC(h.AnimationPlayed, function(tr)
            if on("ChBShoot360") and tr.Animation and table.find(shoot.ids, tr.Animation.AnimationId) then
                spinRoot(0.5)
            end
        end)
    end
    local F_Shoot360 = {
        start = function()
            shoot.ids = shootIds()
            if #shoot.ids == 0 then return false, "animacao de Chance nao encontrada" end
            shootConnect()
            disc(shoot.added)
            shoot.added = VXC(lp.CharacterAdded, function()
                task.wait(1)
                if on("ChBShoot360") then shootConnect() end
            end)
        end,
        stop = function()
            disc(shoot.anim)
            disc(shoot.added)
            shoot.anim, shoot.added = nil, nil
        end,
    }

    -- ============================================================ SHEDLETSKY
    local sl = { busy = false, last = 0 }
    local F_AutoSlash = {
        start = function()
            sl.busy, sl.last = false, 0
            startConn("ChBAutoSlash", function()
                if sl.busy then return end
                local ch = lp.Character
                if not ch or ch.Name ~= "Shedletsky" then return end
                local me = root(ch)
                if not me then return end
                local lbl
                pcall(function() lbl = lp.PlayerGui.MainUI.AbilityContainer.Slash.CooldownTime end)
                if lbl and lbl.Text ~= "" then return end
                if tick() - sl.last < (tonumber(cfg("chb_slash_delay")) or 0.1) then return end
                local tgt = nearestIn(playersFolder("Killers"), me.Position, tonumber(cfg("chb_slash_dist")) or 10)
                local tr = tgt and tgt:FindFirstChild("HumanoidRootPart")
                if not tr then return end
                sl.busy = true
                sl.last = tick()
                if cfg("chb_slash_tp") then
                    local vel = tr.AssemblyLinearVelocity
                    if vel.Magnitude > 100 then vel = Vector3.zero end
                    local aim = tr.Position + vel * 0.12
                    local pos = aim - tr.CFrame.LookVector * (tonumber(cfg("chb_slash_tpd")) or 3.5)
                    me.CFrame = CFrame.lookAt(pos, aim)
                end
                fireAbility("Slash")
                task.delay(1, function() sl.busy = false end)
            end)
        end,
        stop = function()
            stopConn("ChBAutoSlash")
            sl.busy = false
        end,
    }

    -- Slash 360 / Lunge: o script de referencia chamava uma funcao que nao existia;
    -- aqui o efeito dispara quando a habilidade Slash e usada.
    local function slashPre(self)
        local ch = lp.Character
        if not ch or ch.Name ~= "Shedletsky" then return end
        if on("ChBSlash360") then
            task.delay(tonumber(cfg("chb_s360_delay")) or 0.55, function()
                if on("ChBSlash360") then spinRoot(tonumber(cfg("chb_s360_dur")) or 0.35) end
            end)
        end
        if on("ChBSlashLunge") then
            task.spawn(function()
                task.wait(0.1)
                local rt = root(lp.Character)
                if rt and on("ChBSlashLunge") then
                    local look = rt.CFrame.LookVector
                    local p = tonumber(cfg("chb_lunge_power")) or 45
                    rt.AssemblyLinearVelocity = Vector3.new(look.X * p, rt.AssemblyLinearVelocity.Y, look.Z * p)
                end
            end)
        end
    end
    local function makeSlashFx(feat)
        return {
            start = function() return ensureHook("Shedletsky:Slash", "Shedletsky", "Slash", feat, slashPre) end,
            stop = function() dropPre("Shedletsky:Slash", feat) end,
        }
    end

    local F_OverrideTP = {
        start = function()
            local last, nextT = 0, 0
            startConn("ChBOverrideTP", function()
                local now = os.clock()
                if now < nextT then return end
                nextT = now + 0.1
                local ch = lp.Character
                local hum = ch and ch:FindFirstChildOfClass("Humanoid")
                local rt = root(ch)
                if not rt or not hum or hum.Health <= 0 then return end
                local kf = playersFolder("Killers")
                if not kf or ch.Parent ~= kf then return end
                if now - last < 0.35 then return end
                if hum.WalkSpeed < (tonumber(cfg("chb_ovr_speed")) or 45) then return end
                local tgt = nearestIn(playersFolder("Survivors"), rt.Position, tonumber(cfg("chb_ovr_range")) or 30)
                local tr = tgt and tgt:FindFirstChild("HumanoidRootPart")
                if not tr then return end
                last = now
                local p = tr.Position - tr.CFrame.LookVector * 3
                rt.CFrame = CFrame.lookAt(Vector3.new(p.X, rt.Position.Y, p.Z), tr.Position)
            end)
        end,
        stop = function() stopConn("ChBOverrideTP") end,
    }

    -- ============================================================ registro
    SV.register({
        S = {
            chb_sk8_speed = 1.15, chb_sk8_air = 1.42, chb_sk8_bump = 11.9, chb_sk8_stam = 4, chb_sk8_cd = 1,
            chb_bs_type = "Teleport", chb_bs_dist = 8, chb_bs_pred = false, chb_bs_noclip = false,
            chb_glide_type = "Legit",
            chb_store_delay = 2,
            chb_slash_delay = 0.1, chb_slash_dist = 10, chb_slash_tp = false, chb_slash_tpd = 3.5,
            chb_s360_dur = 0.35, chb_s360_delay = 0.55, chb_lunge_power = 45,
            chb_ovr_range = 30, chb_ovr_speed = 45,
        },
        F = {
            ChBAutoTrick = F_AutoTrick,
            ChBSkateControl = F_SkateControl,
            ChBAntiRebound = F_AntiRebound,
            ChBUnlimSk8 = F_UnlimSk8,
            ChBAutoFarmSk8 = F_AutoFarm,
            ChBCustomStats = F_CustomStats,
            ChBSk8Everywhere = F_Sk8Everywhere,
            ChBAutoPhase = F_AutoPhase,
            ChBAutoBackstab = F_AutoBackstab,
            ChBGlideStab = F_GlideStab,
            ChBCoinFlip = F_CoinFlip,
            ChBChanceStore = F_Store,
            ChBShoot360 = F_Shoot360,
            ChBAutoSlash = F_AutoSlash,
            ChBSlash360 = makeSlashFx("ChBSlash360"),
            ChBSlashLunge = makeSlashFx("ChBSlashLunge"),
            ChBOverrideTP = F_OverrideTP,
        },
        spec = {
            tab = "Personagens",
            cards = {
                { title = "Veeronica", col = 1, open = true, items = {
                    { t = "feature", key = "ChBAutoTrick", label = "Auto Trick", desc = "Faz o truque sozinho" },
                    { t = "feature", key = "ChBSkateControl", label = "Controle do skate", desc = "Curva mais firme" },
                    { t = "feature", key = "ChBAntiRebound", label = "Anti Rebound", desc = "Bloqueia o rebote do skate" },
                    { t = "feature", key = "ChBUnlimSk8", label = "Skate ilimitado", desc = "Stamina cheia no skate" },
                    { t = "feature", key = "ChBAutoPhase", label = "Auto Phase", desc = "Atravessa assassinos" },
                    { t = "feature", key = "ChBCustomStats", label = "Stats customizados", desc = "Usa os sliders abaixo" },
                    { t = "slider", key = "chb_sk8_speed", label = "Velocidade do skate", min = 1, max = 10, step = 0.05 },
                    { t = "slider", key = "chb_sk8_air", label = "Velocidade no truque", min = 1, max = 15, step = 0.05 },
                    { t = "slider", key = "chb_sk8_bump", label = "Forca do empurrao", min = 10, max = 150, step = 0.5 },
                    { t = "slider", key = "chb_sk8_stam", label = "Stamina por truque", min = 0, max = 100, step = 1 },
                    { t = "slider", key = "chb_sk8_cd", label = "Cooldown do truque", min = 0, max = 5, step = 0.1, suffix = "s" },
                    { t = "caption", text = "ARRISCADO" },
                    { t = "feature", key = "ChBAutoFarmSk8", label = "Auto Farm sk8 (rage)", desc = "Spamma truques no servidor" },
                    { t = "feature", key = "ChBSk8Everywhere", label = "Sk8 em todo lugar (rage)", desc = "Ban 100% segundo o script" },
                } },
                { title = "Two Time", col = 2, open = true, items = {
                    { t = "feature", key = "ChBAutoBackstab", label = "Auto Backstab", desc = "Teleporta e esfaqueia" },
                    { t = "cycle", key = "chb_bs_type", label = "Tipo de backstab", options = { "Teleport", "Lerp", "Auto stab" } },
                    { t = "slider", key = "chb_bs_dist", label = "Distancia de disparo", min = 3, max = 30, step = 1, suffix = " st" },
                    { t = "setting", key = "chb_bs_pred", label = "Previsao de movimento", desc = "Antecipa o assassino" },
                    { t = "setting", key = "chb_bs_noclip", label = "Killer Noclip", desc = "Assassino sem colisao" },
                    { t = "feature", key = "ChBGlideStab", label = "GlideStab", desc = "Gruda no alvo no glide" },
                    { t = "cycle", key = "chb_glide_type", label = "Modo do GlideStab", options = { "Legit", "Teleport" } },
                } },
                { title = "Chance", col = 1, items = {
                    { t = "feature", key = "ChBCoinFlip", label = "Auto Coin Flip", desc = "Joga a moeda sozinho" },
                    { t = "feature", key = "ChBChanceStore", label = "Hitbox Storing", desc = "Atrasa o tiro guardado" },
                    { t = "slider", key = "chb_store_delay", label = "Atraso do Storing", min = 0.5, max = 5, step = 0.1, suffix = "s" },
                    { t = "feature", key = "ChBShoot360", label = "Shoot 360 Spin", desc = "Gira ao mirar a arma" },
                } },
                { title = "Shedletsky", col = 2, items = {
                    { t = "feature", key = "ChBAutoSlash", label = "Auto Slash", desc = "Corta quem estiver perto" },
                    { t = "slider", key = "chb_slash_delay", label = "Atraso do Auto Slash", min = 0, max = 3, step = 0.05, suffix = "s" },
                    { t = "slider", key = "chb_slash_dist", label = "Distancia do Slash", min = 1, max = 30, step = 1, suffix = " st" },
                    { t = "setting", key = "chb_slash_tp", label = "TP Slash", desc = "Teleporta atras do alvo" },
                    { t = "slider", key = "chb_slash_tpd", label = "Distancia atras", min = 1, max = 10, step = 0.5, suffix = " st" },
                    { t = "feature", key = "ChBSlash360", label = "Auto Slash 360", desc = "Gira ao usar o Slash" },
                    { t = "slider", key = "chb_s360_dur", label = "Duracao do 360", min = 0.1, max = 1.5, step = 0.05, suffix = "s" },
                    { t = "slider", key = "chb_s360_delay", label = "Atraso do 360", min = 0, max = 1.5, step = 0.05, suffix = "s" },
                    { t = "feature", key = "ChBSlashLunge", label = "Slash Lunge", desc = "Avanca ao usar o Slash" },
                    { t = "slider", key = "chb_lunge_power", label = "Forca do Lunge", min = 10, max = 120, step = 1 },
                    { t = "caption", text = "ARRISCADO" },
                    { t = "feature", key = "ChBOverrideTP", label = "Override TP Hit (rage)", desc = "So assassino: pula atras" },
                    { t = "slider", key = "chb_ovr_range", label = "Alcance do TP", min = 5, max = 60, step = 1, suffix = " st" },
                    { t = "slider", key = "chb_ovr_speed", label = "Velocidade minima", min = 20, max = 120, step = 1 },
                } },
            },
        },
        diagnose = function()
            local n = 0
            for k, v in pairs(SV.S.On) do
                if v and string.sub(k, 1, 3) == "ChB" then n = n + 1 end
            end
            return "PersonagensB: " .. n .. " ligado(s), namecall=" .. tostring(nc.installed)
                .. ", Veeronica=" .. tostring(getBehaviorInst("Veeronica") ~= nil)
        end,
    })
end

Survivor.__names[#Survivor.__names + 1] = "Antis"
Survivor.__mods[#Survivor.__mods + 1] = function(SV)
    local lp = Players.LocalPlayer
    local WS = workspace
    local RS = game:GetService("ReplicatedStorage")

    local DEBUFFS = {
        { "Bleeding", "Bleeding" }, { "Nausea", "Nausea" }, { "Blindness", "Blindness" },
        { "Confusion", "Confusion" }, { "Hacked", "Hacked" }, { "Glitched", "Glitched" },
        { "Corrupted", "Corrupted" }, { "Hallucination", "Hallucination" }, { "Oblivious", "Oblivious" },
        { "Subspaced", "Subspaced" }, { "Exhausted", "Exhausted" }, { "Fatigue", "Fatigue" },
        { "Slateskin", "Slateskin" }, { "Burning", "Burning" }, { "Slowness", "Slowness" },
        { "Stunned", "Stunned" },
    }

    local S = {}
    local chips = {}
    for _, d in ipairs(DEBUFFS) do
        local key = "anti_deb_" .. d[1]:lower()
        S[key] = false
        chips[#chips + 1] = { d[2], key }
    end

    -- ---------------------------------------------------------------- helpers
    local function ingame()
        local m = WS:FindFirstChild("Map")
        return m and m:FindFirstChild("Ingame")
    end

    local function char() return lp.Character end

    -- conecta a um sinal se existir (senao devolve conexao vazia)
    local function hook(obj, ev, fn)
        local sg = obj and obj[ev]
        if sg and type(sg.Connect) == "function" then return VXC(sg, fn) end
        return { Disconnect = function() end }
    end

    local function effectsFolder()
        local mods = RS:FindFirstChild("Modules")
        local sch = mods and mods:FindFirstChild("Schematics")
        return sch and sch:FindFirstChild("StatusEffects")
    end

    local function findEffect(folder, id)
        local m = folder:FindFirstChild(id)
        if m then return m end
        for _, sub in ipairs({ "KillerExclusive", "SurvivorExclusive", "EventExclusive" }) do
            local f = folder:FindFirstChild(sub)
            local mm = f and f:FindFirstChild(id)
            if mm then return mm end
        end
        return nil
    end

    -- ---------------------------------------------------------- status effect hooks
    local active = { deb = false, up = false }
    local wrapped = {} -- [tbl] = { [name] = original }
    local EXTRA = { "Slowness", "Stunned", "Upsidedown" }

    local function isBlocked(id)
        if id == "Upsidedown" then return active.up end
        if not active.deb then return false end
        local k = "anti_deb_" .. id:lower()
        return SV.S[k] == true
    end

    local function wrapEffect(id)
        local folder = effectsFolder()
        if not folder then return end
        local m = findEffect(folder, id)
        if not m then return end
        local ok, t = pcall(require, m)
        if not ok or type(t) ~= "table" or wrapped[t] then return end
        local saved = {}
        for name, fn in pairs(t) do
            if type(fn) == "function" then
                saved[name] = fn
                t[name] = function(...)
                    if isBlocked(id) then return end
                    return fn(...)
                end
            end
        end
        wrapped[t] = saved
    end

    local function wrapAll()
        for _, d in ipairs(DEBUFFS) do pcall(wrapEffect, d[1]) end
        pcall(wrapEffect, "Upsidedown")
    end

    local function unwrapAll()
        for t, saved in pairs(wrapped) do
            for name, fn in pairs(saved) do pcall(function() t[name] = fn end) end
        end
        wrapped = {}
    end

    local function maybeUnwrap()
        if not active.deb and not active.up then unwrapAll() end
    end

    -- ---------------------------------------------------------------- connection pool
    local pools = {}
    local function pool(name)
        pools[name] = pools[name] or {}
        return pools[name]
    end
    local function clear(name)
        local p = pools[name]
        if not p then return end
        for _, c in ipairs(p) do pcall(function() c:Disconnect() end) end
        pools[name] = {}
    end

    local function reveal(ch)
        if not ch or ch:GetAttribute("InvisibilityTransparency") == nil then return end
        for _, v in ipairs(ch:GetDescendants()) do
            if v:IsA("BasePart") then
                if v.Name ~= "HumanoidRootPart" and v.Transparency < 1 then
                    v.Transparency = 0
                    v.CastShadow = true
                end
            elseif (v:IsA("Decal") or v:IsA("Texture")) and v.Transparency < 1 then
                v.Transparency = 0
            end
        end
    end

    -- Destroi instancias de `root` que casam com pred; reaplica em novas. Retorna conexao.
    local function watchDestroy(root, deep, pred, name)
        local list = deep and root:GetDescendants() or root:GetChildren()
        for _, o in ipairs(list) do
            if pred(o) then pcall(function() o:Destroy() end) end
        end
        return hook(root, deep and "DescendantAdded" or "ChildAdded", function(o)
            if pred(o) then
                task.wait()
                if o and o.Parent then pcall(function() o:Destroy() end) end
            end
        end)
    end

    -- liga watchDestroy na pasta Ingame (re-resolvida); falha se nao houver mapa
    local function ingameWatch(poolName, deep, pred)
        local root = ingame()
        if not root then return false, "mapa (Ingame) nao encontrado" end
        local p = pool(poolName)
        p[#p + 1] = watchDestroy(root, deep, pred)
        return true
    end

    local F = {}

    -- ---------------------------------------------------------------- Debuffs
    F.AntiDebuffs = {
        start = function()
            if not effectsFolder() then return false, "StatusEffects nao encontrado" end
            active.deb = true
            wrapAll()
        end,
        stop = function()
            active.deb = false
            maybeUnwrap()
        end,
    }

    F.AntiUpsidedown = {
        start = function()
            if not effectsFolder() then return false, "StatusEffects nao encontrado" end
            active.up = true
            wrapAll()
            local ctrl
            pcall(function()
                ctrl = require(lp:WaitForChild("PlayerScripts", 5):WaitForChild("PlayerModule", 5)):GetControls()
            end)
            local p = pool("up")
            p[#p + 1] = VXC(RunService.RenderStepped, function()
                if ctrl and ctrl.moveFunction ~= lp.Move then ctrl.moveFunction = lp.Move end
            end)
        end,
        stop = function()
            active.up = false
            clear("up")
            maybeUnwrap()
        end,
    }

    F.AntiInvisible = {
        start = function()
            local function watchPlayer(pl)
                if pl == lp then return end
                local function watchChar(ch)
                    local p = pool("invis")
                    p[#p + 1] = VXC(ch:GetAttributeChangedSignal("InvisibilityTransparency"), function()
                        reveal(ch)
                    end)
                    reveal(ch)
                end
                if pl.Character then watchChar(pl.Character) end
                local p = pool("invis")
                p[#p + 1] = hook(pl, "CharacterAdded", watchChar)
            end
            for _, pl in ipairs(Players.GetPlayers and Players:GetPlayers() or {}) do watchPlayer(pl) end
            local p = pool("invis")
            p[#p + 1] = hook(Players, "PlayerAdded", watchPlayer)
        end,
        stop = function() clear("invis") end,
    }

    -- ---------------------------------------------------------------- Movimento
    local fallOrig
    F.AntiFallSlow = {
        start = function()
            local acc = 1
            local ch0 = char()
            fallOrig = ch0 and ch0:GetAttribute("NoFallSlow")
            local p = pool("fall")
            p[#p + 1] = VXC(RunService.Heartbeat, function(dt)
                acc = acc + dt
                if acc < 1 then return end
                acc = 0
                local ch = char()
                if ch and ch:GetAttribute("NoFallSlow") ~= true then ch:SetAttribute("NoFallSlow", true) end
            end)
        end,
        stop = function()
            clear("fall")
            local ch = char()
            if ch then pcall(function() ch:SetAttribute("NoFallSlow", fallOrig == true) end) end
        end,
    }

    local dirMod, dirOff, dirOn
    local DIR_OFF = { "Destroy", "Stop", "Disable", "Cleanup", "Deactivate" }
    local DIR_ON = { "Start", "Enable", "Init", "Activate" }
    local function dirCandidates()
        local out, seen = {}, {}
        local function scan(root)
            if not root then return end
            for _, o in ipairs(root:GetDescendants()) do
                if o:IsA("ModuleScript") and not seen[o] then
                    local n = string.lower(o.Name)
                    if n:find("directional", 1, true) and n:find("speed", 1, true) then
                        seen[o] = true
                        out[#out + 1] = o
                    end
                end
            end
        end
        scan(RS)
        scan(lp:FindFirstChild("PlayerScripts"))
        scan(game:GetService("StarterPlayer"))
        if type(getloadedmodules) == "function" then
            local ok, list = pcall(getloadedmodules)
            if ok and type(list) == "table" then
                for _, o in ipairs(list) do
                    if typeof(o) == "Instance" and not seen[o] then
                        local n = string.lower(o.Name)
                        if n:find("directional", 1, true) and n:find("speed", 1, true) then
                            seen[o] = true
                            out[#out + 1] = o
                        end
                    end
                end
            end
        end
        return out
    end
    F.AntiNoDirSpeed = {
        start = function()
            local cands = dirCandidates()
            if #cands == 0 then return false, "DirectionalSpeed nao encontrado" end
            local lastErr
            for _, m in ipairs(cands) do
                local ok, t = pcall(require, m)
                if ok and type(t) == "table" then
                    local offName
                    for _, n in ipairs(DIR_OFF) do
                        if type(t[n]) == "function" then offName = n break end
                    end
                    if offName then
                        local onName
                        for _, n in ipairs(DIR_ON) do
                            if type(t[n]) == "function" then onName = n break end
                        end
                        local okOff, errOff = pcall(t[offName], t)
                        if okOff then
                            dirMod, dirOff, dirOn = t, offName, onName
                            return
                        end
                        lastErr = tostring(errOff)
                    else
                        local keys = {}
                        for k in pairs(t) do keys[#keys + 1] = tostring(k) end
                        lastErr = "sem funcao de desligar (campos: " .. table.concat(keys, ", ") .. ")"
                    end
                else
                    lastErr = ok and ("retornou " .. typeof(t)) or tostring(t)
                end
            end
            return false, "DirectionalSpeed: " .. tostring(lastErr)
        end,
        stop = function()
            if dirMod and dirOn then pcall(function() dirMod[dirOn](dirMod) end) end
            dirMod, dirOff, dirOn = nil, nil, nil
        end,
    }

    F.AntiNoDirMove = {
        start = function()
            local acc = 1
            local p = pool("dirmove")
            p[#p + 1] = VXC(RunService.Heartbeat, function(dt)
                acc = acc + dt
                if acc < 0.2 then return end
                acc = 0
                local ch = char()
                if ch then ch:SetAttribute("DirectionalMovementDisabled", true) end
            end)
        end,
        stop = function()
            clear("dirmove")
            local ch = char()
            if ch then pcall(function() ch:SetAttribute("DirectionalMovementDisabled", false) end) end
        end,
    }

    F.AntiNoSlowAbility = {
        start = function()
            local function scrub(ch)
                if not ch then return end
                for _, name in ipairs({ "SpeedMultipliers", "SpeedCapMultipliers" }) do
                    local f = ch:FindFirstChild(name)
                    for _, v in ipairs(f and f:GetChildren() or {}) do
                        if v:IsA("NumberValue") and v.Value < 1 then v.Value = 1 end
                    end
                end
            end
            local acc = 0
            local p = pool("noslow")
            p[#p + 1] = VXC(RunService.Heartbeat, function(dt)
                acc = acc + dt
                if acc < 0.2 then return end
                acc = 0
                scrub(char())
            end)
            scrub(char())
        end,
        stop = function() clear("noslow") end,
    }

    local function isMover(o)
        if o.Name == "CursedsakenLunge" then return false end
        return o:IsA("BodyVelocity") or o:IsA("BodyAngularVelocity") or o:IsA("BodyPosition")
    end

    F.AntiKnockback = {
        start = function()
            local function bind(ch)
                if not ch then return end
                local root = ch:WaitForChild("HumanoidRootPart", 5)
                if not root then return end
                local p = pool("kb")
                p[#p + 1] = hook(root, "ChildAdded", function(o)
                    task.wait()
                    if o.Parent and isMover(o) then pcall(function() o:Destroy() end) end
                end)
            end
            task.spawn(bind, char())
            local p = pool("kb")
            p[#p + 1] = hook(lp, "CharacterAdded", bind)
        end,
        stop = function() clear("kb") end,
    }

    local function isPull(o)
        if not o:IsA("BodyPosition") then return false end
        return o.MaxForce == Vector3.new(10000, 7000, 10000) or o.D == 1250
    end

    F.AntiPull = {
        start = function()
            local function bind(ch)
                if not ch then return end
                local root = ch:WaitForChild("HumanoidRootPart", 5)
                if not root then return end
                if ch.Parent and ch.Parent.Name == "Killers" then return end
                for _, o in ipairs(root:GetChildren()) do
                    if isPull(o) then pcall(function() o:Destroy() end) end
                end
                local p = pool("pull")
                p[#p + 1] = hook(root, "ChildAdded", function(o)
                    task.wait()
                    if o and o.Parent and isPull(o) then pcall(function() o:Destroy() end) end
                end)
            end
            task.spawn(bind, char())
            local p = pool("pull")
            p[#p + 1] = hook(lp, "CharacterAdded", bind)
        end,
        stop = function() clear("pull") end,
    }

    -- ---------------------------------------------------------------- Mapa / Killer
    local doorOrig = {}
    local function doorFolders(map)
        local b = map and map:FindFirstChild("MapBoundaries")
        if not b then return nil end
        return b:FindFirstChild("KillerDoors"), b:FindFirstChild("KillerOnly"), b
    end
    local function setupMap(map)
        local a, c, b = doorFolders(map)
        if not b then return end
        for _, f in ipairs({ a, c }) do
            if f then
                for _, v in ipairs(f:GetDescendants()) do
                    if v:IsA("BasePart") then
                        if doorOrig[v] == nil then doorOrig[v] = v.CanCollide end
                        v.CanCollide = false
                    end
                end
            end
        end
        local p = pool("door")
        p[#p + 1] = hook(b, "DescendantAdded", function(v)
            if v:IsA("BasePart") and ((a and v:IsDescendantOf(a)) or (c and v:IsDescendantOf(c))) then
                if doorOrig[v] == nil then doorOrig[v] = v.CanCollide end
                v.CanCollide = false
            end
        end)
    end

    F.AntiKillerDoors = {
        start = function()
            setupMap(WS:FindFirstChild("Map"))
            local p = pool("door")
            p[#p + 1] = hook(WS, "ChildAdded", function(o)
                if o.Name == "Map" then setupMap(o) end
            end)
        end,
        stop = function()
            clear("door")
            for part, v in pairs(doorOrig) do
                pcall(function() part.CanCollide = v end)
            end
            doorOrig = {}
        end,
    }

    F.AntiDeleteTrail = {
        start = function()
            return ingameWatch("trail", false, function(o) return string.sub(o.Name, -12) == "JohnDoeTrail" end)
        end,
        stop = function() clear("trail") end,
    }

    F.AntiDeleteSpikes = {
        start = function()
            return ingameWatch("spikes", false, function(o) return o.Name == "Spike" or o.Name == "SpikeCollision" end)
        end,
        stop = function() clear("spikes") end,
    }

    local puddles = {}
    local function isPuddle(o)
        return o:IsA("BasePart") and (o.Name == "Shadow" or string.sub(o.Name, -6) == "Puddle")
    end
    local function setPuddle(o)
        if puddles[o] == nil then puddles[o] = o.CanTouch end
        o.CanTouch = false
    end
    F.AntiWalkPuddle = {
        start = function()
            local root = ingame()
            if not root then return false, "mapa (Ingame) nao encontrado" end
            for _, o in ipairs(root:GetDescendants()) do
                if isPuddle(o) then setPuddle(o) end
            end
            local p = pool("puddle")
            p[#p + 1] = hook(root, "DescendantAdded", function(o)
                if isPuddle(o) then
                    task.wait()
                    if o.Parent then setPuddle(o) end
                end
            end)
        end,
        stop = function()
            clear("puddle")
            for o, v in pairs(puddles) do pcall(function() o.CanTouch = v end) end
            puddles = {}
        end,
    }

    F.AntiFakeGens = {
        start = function()
            return ingameWatch("fakegen", true, function(o)
                return o.Name == "FakeGenerator" or o.Name == "Fake Generator"
            end)
        end,
        stop = function() clear("fakegen") end,
    }

    -- Anti Fake Noli: esconde o clone falso do Noli (em qualquer lugar do workspace) e
    -- devolve tudo ao lugar original quando desativa.
    F.AntiFakeNoli = (function()
        local hidden = {}   -- [instancia] = pai original
        local function norm(n) return (string.lower(n):gsub("[%s_%-%.]", "")) end
        local function ownedByPlayer(m)
            if m == lp.Character then return true end
            local ok, pl = pcall(Players.GetPlayerFromCharacter, Players, m)
            return ok and pl ~= nil
        end
        local function isFake(o)
            if not o:IsA("Model") or hidden[o] then return false end
            local n = norm(o.Name)
            if n:find("fake", 1, true) and n:find("noli", 1, true) then return true end
            if o:GetAttribute("Fake") == true or o:GetAttribute("IsFake") == true then
                if n:find("noli", 1, true) then return true end
            end
            -- boneco do Noli que nao pertence a nenhum jogador = clone
            local cn = string.lower(tostring(o:GetAttribute("CharacterName") or ""))
            if (n:find("noli", 1, true) or cn:find("noli", 1, true))
                and (o:FindFirstChildOfClass("Humanoid") or o:FindFirstChild("HumanoidRootPart"))
                and not ownedByPlayer(o) then
                return true
            end
            -- clone com o nome do jogador que esta de Noli
            local pl = Players:FindFirstChild(o.Name)
            local pc = pl and pl:IsA("Player") and pl.Character
            if pc and pc ~= o and not ownedByPlayer(o)
                and string.lower(tostring(pc:GetAttribute("CharacterName") or pc.Name)):find("noli", 1, true)
                and (o:FindFirstChildOfClass("Humanoid") or o:FindFirstChild("HumanoidRootPart")) then
                return true
            end
            return false
        end
        local function hide(o)
            if hidden[o] or not o.Parent then return end
            hidden[o] = o.Parent
            pcall(function() o.Parent = nil end)
        end
        local function check(o, delay)
            if delay then task.wait(delay) end
            if o and o.Parent and isFake(o) then hide(o) end
        end
        local function sweep()
            for _, o in ipairs(WS:GetDescendants()) do
                if o:IsA("Model") and isFake(o) then hide(o) end
            end
        end
        return {
            start = function()
                sweep()
                local p = pool("fakenoli")
                p[#p + 1] = hook(WS, "DescendantAdded", function(o)
                    if o:IsA("Model") then task.spawn(check, o, 0.35) end
                end)
                -- garantia: re-varre de tempos em tempos (cobre clones que mudam de nome/pai)
                local alive = true
                p[#p + 1] = { Disconnect = function() alive = false end }
                task.spawn(function()
                    while alive do
                        task.wait(1.5)
                        if alive then pcall(sweep) end
                    end
                end)
            end,
            stop = function()
                clear("fakenoli")
                for o, parent in pairs(hidden) do
                    pcall(function()
                        if parent and parent.Parent then o.Parent = parent end
                    end)
                end
                hidden = {}
            end,
        }
    end)()

    F.AntiClone007 = {
        start = function()
            return ingameWatch("clone", false, function(o) return o.Name == "007n7" end)
        end,
        stop = function() clear("clone") end,
    }

    -- ---------------------------------------------------------------- spec
    SV.register({
        S = S,
        F = F,
        spec = {
            tab = "Antis",
            cards = {
                { title = "Debuffs", col = 1, open = true, items = {
                    { t = "feature", key = "AntiDebuffs", label = "Anti Debuffs", desc = "Bloqueia os efeitos marcados" },
                    { t = "chips", options = chips },
                    { t = "feature", key = "AntiInvisible", label = "Anti Invisible Players", desc = "Revela jogadores invisiveis" },
                    { t = "feature", key = "AntiUpsidedown", label = "Anti Upsidedown", desc = "Bloqueia o efeito de virar" },
                } },
                { title = "Movimento", col = 2, open = true, items = {
                    { t = "feature", key = "AntiKnockback", label = "Anti Knockback", desc = "Remove o empurrao" },
                    { t = "feature", key = "AntiPull", label = "Anti Pull", desc = "Bloodhook, Void Star, tentaculos" },
                    { t = "feature", key = "AntiNoSlowAbility", label = "Sem lentidao de habil.", desc = "Anula multiplicadores < 1x" },
                    { t = "feature", key = "AntiFallSlow", label = "Anti fall slowness", desc = "Sem lentidao ao cair" },
                    { t = "feature", key = "AntiNoDirSpeed", label = "Sem directional speed", desc = "Desliga velocidade direcional" },
                    { t = "feature", key = "AntiNoDirMove", label = "Sem directional movement", desc = "Desativa movimento direcional" },
                } },
                { title = "Mapa / Killer", col = 1, items = {
                    { t = "feature", key = "AntiKillerDoors", label = "Sem colisao porta killer", desc = "Atravessa portas do killer" },
                    { t = "feature", key = "AntiDeleteTrail", label = "Apagar Trail", desc = "Trail do John Doe" },
                    { t = "feature", key = "AntiDeleteSpikes", label = "Apagar Spikes", desc = "Remove espinhos" },
                    { t = "feature", key = "AntiWalkPuddle", label = "Poca andavel", desc = "John Doe e Nosferatu" },
                    { t = "feature", key = "AntiFakeGens", label = "Anti Fake Generators", desc = "Remove geradores falsos" },
                    { t = "feature", key = "AntiFakeNoli", label = "Anti Fake Noli", desc = "Remove Noli falso" },
                    { t = "feature", key = "AntiClone007", label = "Anti Clone 007n7", desc = "Remove clones 007n7" },
                } },
            },
        },
        diagnose = function()
            local n = 0
            for _ in pairs(wrapped) do n = n + 1 end
            return ("efeitos hookados: %d | debuffs=%s upside=%s"):format(n, tostring(active.deb), tostring(active.up))
        end,
    })
end

Survivor.__names[#Survivor.__names + 1] = "Itens"
Survivor.__mods[#Survivor.__mods + 1] = function(SV)
    local lp = Players.LocalPlayer
    local RS = game:GetService("ReplicatedStorage")

    local st = {
        pick = false, inf = false, conns = {}, items = setmetatable({}, { __mode = "k" }),
        last = setmetatable({}, { __mode = "k" }), acc = 0,
        reach = { conns = {}, orig = setmetatable({}, { __mode = "k" }) },
        fling = nil, flingNext = 0, flingScan = 0, dupeAt = 0, dupeBlock = {},
        mapConns = {}, bound = nil, scanAt = 0, scanTok = 0, scanBusy = false,
        firing = setmetatable({}, { __mode = "k" }),
    }

    local function ingame()
        local m = workspace:FindFirstChild("Map")
        return m and m:FindFirstChild("Ingame")
    end

    local function discAll(t)
        for i = #t, 1, -1 do
            pcall(function() t[i]:Disconnect() end)
            t[i] = nil
        end
    end

    local function holdsItem(n)
        local bp = lp:FindFirstChild("Backpack")
        if bp and bp:FindFirstChild(n) then return true end
        local ch = lp.Character
        return ch ~= nil and ch:FindFirstChild(n) ~= nil
    end

    local function invCount(n)
        local c = 0
        local bp = lp:FindFirstChild("Backpack")
        if bp then for _, x in ipairs(bp:GetChildren()) do if x.Name == n then c = c + 1 end end end
        local ch = lp.Character
        if ch then for _, x in ipairs(ch:GetChildren()) do if x.Name == n then c = c + 1 end end end
        return c
    end

    local function dropItem(tool)
        local ok, net = pcall(function() return require(RS.Modules.Network.Network) end)
        if not ok or not net then return false end
        return (pcall(function() net:FireServerConnection("DropItem", "REMOTE_EVENT", tool) end))
    end

    local function dupe(name)
        local now = os.clock()
        if now - st.dupeAt < 1.2 then return end
        st.dupeAt = now
        if (st.dupeBlock[name] or 0) > now then return end
        task.spawn(function()
            local ch = lp.Character
            local bp = lp:FindFirstChild("Backpack")
            if not ch or not bp then return end
            local list = {}
            for _, x in ipairs(bp:GetChildren()) do if x.Name == name then list[#list + 1] = x end end
            if #list == 0 then return end
            local before = #list
            for _, x in ipairs(list) do dropItem(x) end
            task.wait(0.1)
            local ig = ingame()
            local hrp = ch:FindFirstChild("HumanoidRootPart")
            if not ig or not hrp or type(fireproximityprompt) ~= "function" then return end
            for _, it in ipairs(ig:GetChildren()) do
                if it.Name == name and it:IsA("Tool") then
                    local pp = it:FindFirstChildWhichIsA("ProximityPrompt", true)
                    local rt = it:FindFirstChild("ItemRoot") or it:FindFirstChildWhichIsA("BasePart", true)
                    if pp and rt and rt.Parent and (hrp.Position - rt.Position).Magnitude <= (pp.MaxActivationDistance or 12) then
                        pcall(fireproximityprompt, pp, 1)
                    end
                end
            end
            task.wait(0.25)
            if invCount(name) <= before then st.dupeBlock[name] = os.clock() + 10 end
        end)
    end

    local KNOWN_ITEMS = { BloxyCola = true, Medkit = true, Fruit = true, SlateskinPotion = true, Ghostburger = true }

    -- item preso em personagem (nao e item solto no mapa)
    local function heldByCharacter(v)
        local a = v.Parent
        while a and a ~= workspace do
            if a:IsA("Model") and a:FindFirstChildOfClass("Humanoid") then return true end
            a = a.Parent
        end
        return false
    end

    local function pickupData(v)
        if not v or not v.Parent then return nil end
        if v:IsA("Tool") then
            -- qualquer Tool solta no mapa que tenha ItemRoot (ou seja item conhecido) + prompt
            if heldByCharacter(v) then return nil end
            local r = v:FindFirstChild("ItemRoot")
            if not r and KNOWN_ITEMS[v.Name] then r = v:FindFirstChildWhichIsA("BasePart", true) end
            local p = r and (r:FindFirstChildOfClass("ProximityPrompt") or v:FindFirstChildWhichIsA("ProximityPrompt", true))
            if r and p then return r, p end
        elseif v:IsA("BasePart") and v.Name:lower():find("gift", 1, true) then
            local p = v:FindFirstChildOfClass("ProximityPrompt") or (v.Parent and v.Parent:FindFirstChildOfClass("ProximityPrompt"))
            if p then return v, p end
        elseif v:IsA("Model") and v.Name:lower():find("gift", 1, true) and not v.Name:lower():find("spawner", 1, true) then
            local r = v.PrimaryPart
            local p = r and r:FindFirstChildOfClass("ProximityPrompt")
            if p then return r, p end
        elseif v:IsA("Model") and v.Name == "Gear" and v:FindFirstAncestor("GearsTest") then
            local r = v:FindFirstChild("Root") or v.PrimaryPart or v:FindFirstChildWhichIsA("BasePart", true)
            local p = v:FindFirstChildOfClass("ProximityPrompt")
            if r and p then return r, p end
        end
    end

    local function ownerFrom(v, top)
        local r, p = pickupData(v)
        if r then return v, r, p end
        local a = v
        for _ = 1, 5 do
            if not a or a == top then break end
            if a:IsA("Tool") or a:IsA("Model") then
                local r2, p2 = pickupData(a)
                if r2 then return a, r2, p2 end
            end
            a = a.Parent
        end
    end

    local stopEngine

    local function track(x)
        local o, r, p = ownerFrom(x, st.bound)
        if o and not st.items[o] then st.items[o] = { Root = r, Prompt = p } end
    end

    -- varredura em pedacos: nunca processa muita coisa de uma vez, entao nao trava o jogo
    local function scanAsync(root, force)
        if st.scanBusy and not force then return end
        st.scanTok = st.scanTok + 1
        local tok = st.scanTok
        st.scanBusy = true
        task.spawn(function()
            pcall(track, root)
            local stack, n = { root }, 0
            while #stack > 0 do
                if tok ~= st.scanTok or not root.Parent then break end
                local cur = table.remove(stack)
                local ok, kids = pcall(cur.GetChildren, cur)
                if ok then
                    for _, c in ipairs(kids) do
                        pcall(track, c)
                        stack[#stack + 1] = c
                    end
                    n = n + #kids
                end
                if n >= 150 then
                    n = 0
                    task.wait()
                end
            end
            if tok == st.scanTok then st.scanBusy = false end
        end)
    end

    local function bindMap(m)
        discAll(st.mapConns)
        table.clear(st.items)
        st.bound = m
        st.scanAt = os.clock() + 10
        if not m then st.scanTok = st.scanTok + 1 st.scanBusy = false return end
        scanAsync(m, true)
        st.mapConns[#st.mapConns + 1] = VXC(m.DescendantAdded, function(x) pcall(track, x) end)
        st.mapConns[#st.mapConns + 1] = VXC(m.DescendantRemoving, function(x) st.items[x] = nil end)
    end

    -- posicao real do prompt (de onde o Roblox mede a distancia)
    local function promptPos(e)
        local par = e.Prompt.Parent
        if par then
            if par:IsA("BasePart") then return par.Position end
            if par:IsA("Attachment") then return par.WorldPosition end
            if par:IsA("Model") then return par:GetPivot().Position end
        end
        return e.Root.Position
    end

    -- dispara sem travar o loop (prompts com hold podem yieldar) e sem sobrepor disparos
    local function firePrompt(pr)
        if st.firing[pr] then return end
        st.firing[pr] = true
        task.spawn(function()
            pcall(fireproximityprompt, pr, 1)
            st.firing[pr] = nil
        end)
    end

    local function tick(dt)
        st.acc = st.acc + dt
        if st.acc < 0.1 then return end
        st.acc = 0

        -- (re)liga no mapa: cobre ativar no lobby, troca de mapa e itens que nao foram vistos
        local ig = ingame()
        local now = os.clock()
        if ig ~= st.bound or (st.bound and not st.bound.Parent) then
            bindMap(ig)
        elseif ig and now >= st.scanAt then
            st.scanAt = now + 10
            scanAsync(ig)
        end

        local ch = lp.Character
        local hum = ch and ch:FindFirstChildOfClass("Humanoid")
        local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
        if not hrp or not hum or hum.Health <= 0 or not ch.Parent or ch.Parent.Name ~= "Survivors" then return end
        local pos = hrp.Position
        local inf = st.inf
        for o, e in pairs(st.items) do
            local pr = e.Prompt
            if not o.Parent or not e.Root.Parent or not pr.Parent then
                st.items[o] = nil
            elseif pr.Enabled and (pos - promptPos(e)).Magnitude <= (pr.MaxActivationDistance or 12) then
                local n = o.Name
                local cons = n == "BloxyCola" or n == "Medkit" or n == "Fruit"
                if inf and cons then
                    if holdsItem(n) then dupe(n) end
                    if now - (st.last[pr] or 0) >= 0.3 then
                        st.last[pr] = now
                        for _ = 1, 5 do pcall(fireproximityprompt, pr, 1) end
                    end
                elseif now - (st.last[pr] or 0) >= math.max(0.75, (pr.HoldDuration or 0) + 0.3) then
                    -- espera o hold terminar antes de tentar de novo
                    st.last[pr] = now
                    firePrompt(pr)
                end
            end
        end
    end

    local running = false
    local function refresh()
        local want = st.pick or st.inf
        if want and not running then
            running = true
            discAll(st.conns)
            bindMap(ingame())
            st.conns[#st.conns + 1] = VXC(RunService.Heartbeat, function(dt)
                if running then pcall(tick, dt) end
            end)
        elseif not want and running then
            running = false
            discAll(st.conns)
            discAll(st.mapConns)
            st.bound = nil
            table.clear(st.items)
        end
    end

    local function needFP()
        if type(fireproximityprompt) ~= "function" then return false, "executor sem fireproximityprompt" end
    end

    -- Reach
    local function isPickupPrompt(pp)
        local a = pp and pp.Parent
        local ig = ingame()
        for _ = 1, 7 do
            if not a or a == ig then break end
            if a:IsA("Tool") and (a.Name == "BloxyCola" or a.Name == "Medkit" or a.Name == "Fruit" or a:FindFirstChild("ItemRoot")) then return true end
            if a:IsA("Model") and a.Name == "Gear" and a:FindFirstAncestor("GearsTest") then return true end
            a = a.Parent
        end
        return false
    end

    local function extend(x)
        local pp
        if x:IsA("ProximityPrompt") then pp = x
        elseif x:IsA("Tool") or x:IsA("Model") then pp = x:FindFirstChildWhichIsA("ProximityPrompt", true) end
        if not pp or st.reach.orig[pp] or not isPickupPrompt(pp) then return end
        st.reach.orig[pp] = pp.MaxActivationDistance
        pp.MaxActivationDistance = pp.MaxActivationDistance * 2
    end

    -- Rage
    local function findItem(name)
        local ig = ingame()
        local m = ig and ig:FindFirstChild("Map")
        for _, root in ipairs({ m, ig, workspace }) do
            if root then
                local f = root:FindFirstChild(name, true)
                if f and f:FindFirstChild("ItemRoot") then return f end
            end
        end
    end

    local function tpCollect(name)
        if type(fireproximityprompt) ~= "function" then SV.say("executor sem fireproximityprompt") return end
        task.spawn(function()
            local ch = lp.Character
            local hum = ch and ch:FindFirstChildOfClass("Humanoid")
            local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
            local it = findItem(name)
            local rt = it and it:FindFirstChild("ItemRoot")
            local pp = rt and rt:FindFirstChildOfClass("ProximityPrompt")
            if not hrp or not hum or hum.Health <= 0 or not pp then SV.say(name .. " nao encontrado") return end
            local back = hrp.CFrame
            hrp.CFrame = rt.CFrame + Vector3.new(0, 2, 0)
            task.wait(0.15)
            pcall(fireproximityprompt, pp, 1)
            task.wait(math.max(0.15, pp.HoldDuration + 0.05))
            if hrp.Parent and hum.Health > 0 then hrp.CFrame = back end
        end)
    end

    local busy = false
    local function processWorld(mode)
        if busy then return end
        busy = true
        task.spawn(function()
            pcall(function()
                local ch = lp.Character
                local hum = ch and ch:FindFirstChildOfClass("Humanoid")
                local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
                local ig = ingame()
                local m = ig and ig:FindFirstChild("Map")
                if not hrp or not hum or hum.Health <= 0 or not m then SV.say("Sem personagem/mapa") return end
                local back = hrp.CFrame
                local seen = {}
                for _, d in ipairs(m:GetDescendants()) do
                    local par = d:IsA("BasePart") and d.Name == "ItemRoot" and d.Parent
                    if par and not seen[par] then
                        seen[par] = true
                        hrp.CFrame = d.CFrame + Vector3.new(0, 2, 0)
                        task.wait(0.12)
                        if mode == "bring" then d.CFrame = back else d.CFrame = CFrame.new(0, 0, 0) end
                        task.wait(0.08)
                    end
                end
                if hrp.Parent and hum.Health > 0 then hrp.CFrame = back end
            end)
            busy = false
        end)
    end

    local function flingParts()
        local ig = ingame()
        local m = ig and ig:FindFirstChild("Map")
        if not m then return end
        -- antes varria o mapa inteiro 10x por segundo; agora guarda os ItemRoot e escuta os novos
        local now = os.clock()
        if st.flingMap ~= m or now >= st.flingScan then
            if st.flingAdd then st.flingAdd:Disconnect() end
            st.flingMap, st.flingScan = m, now + 5
            local set = {}
            st.flingSet = set
            st.flingAdd = VXC(m.DescendantAdded, function(x)
                if x.Name == "ItemRoot" then set[x] = true end
            end)
            for _, x in ipairs(m:GetDescendants()) do
                if x.Name == "ItemRoot" then set[x] = true end
            end
        end
        for d in pairs(st.flingSet) do
            local par = d.Parent
            if not d:IsDescendantOf(m) then
                st.flingSet[d] = nil
            elseif d:IsA("BasePart") and par and (par.Name == "BloxyCola" or par.Name == "Medkit") then
                d.AssemblyLinearVelocity = Vector3.new(99999, 99999, 99999)
                d.AssemblyAngularVelocity = Vector3.new(99999, 99999, 99999)
            end
        end
    end

    SV.register({
        S = {},
        F = {
            ItmAutoPickup = {
                start = function()
                    local ok, why = needFP() if ok == false then return false, why end
                    st.pick = true refresh()
                end,
                stop = function() st.pick = false refresh() end,
            },
            ItmInfBackpack = {
                start = function()
                    local ok, why = needFP() if ok == false then return false, why end
                    st.inf = true refresh()
                end,
                stop = function() st.inf = false refresh() end,
            },
            ItmReach = {
                start = function()
                    local r = st.reach
                    discAll(r.conns)
                    local ig = ingame()
                    if not ig then return false, "mapa nao encontrado" end
                    for _, x in ipairs(ig:GetDescendants()) do pcall(extend, x) end
                    r.conns[#r.conns + 1] = VXC(ig.DescendantAdded, function(x)
                        task.defer(function()
                            if x.Parent and SV.S.On.ItmReach then pcall(extend, x) end
                        end)
                    end)
                end,
                stop = function()
                    local r = st.reach
                    discAll(r.conns)
                    for pp, v in pairs(r.orig) do
                        if pp.Parent then pcall(function() pp.MaxActivationDistance = v end) end
                        r.orig[pp] = nil
                    end
                end,
            },
            ItmBreakMatch = {
                start = function()
                    if st.fling then st.fling:Disconnect() end
                    st.fling = VXC(RunService.Heartbeat, function()
                        local t = os.clock()
                        if t < st.flingNext then return end
                        st.flingNext = t + 0.1
                        pcall(flingParts)
                    end)
                end,
                stop = function()
                    if st.fling then st.fling:Disconnect() st.fling = nil end
                    if st.flingAdd then st.flingAdd:Disconnect() st.flingAdd = nil end
                    st.flingMap, st.flingSet = nil, nil
                end,
            },
        },
        spec = {
            tab = "Itens",
            cards = {
                { title = "Coleta", col = 1, open = true, items = {
                    { t = "feature", key = "ItmAutoPickup", label = "Auto Pickup", desc = "Pega itens automaticamente" },
                    { t = "feature", key = "ItmInfBackpack", label = "Mochila infinita", desc = "Solta e repega p/ empilhar" },
                    { t = "feature", key = "ItmReach", label = "Alcance de coleta x2", desc = "Dobra distancia do prompt" },
                } },
                { title = "Itens do mapa", col = 2, open = true, items = {
                    { t = "caption", text = "ARRISCADO" },
                    { t = "button", label = "Pegar Bloxy Cola (rage)", fn = function() tpCollect("BloxyCola") end },
                    { t = "button", label = "Pegar Medkit (rage)", fn = function() tpCollect("Medkit") end },
                    { t = "button", label = "Trazer itens (rage)", fn = function() processWorld("bring") end },
                    { t = "button", label = "Apagar itens (rage)", fn = function() processWorld("delete") end },
                    { t = "feature", key = "ItmBreakMatch", label = "Quebrar partida (rage)", desc = "Arremessa Cola e Medkit" },
                } },
            },
        },
        diagnose = function()
            local n = 0
            for _ in pairs(st.items) do n = n + 1 end
            return ("itens rastreados=%d motor=%s mapa=%s"):format(n, tostring(running), tostring(st.bound ~= nil))
        end,
    })
end

----------------------------------------------------------------
-- ABA COMBAT (interface)
----------------------------------------------------------------
Survivor.__buildUI = function()
Survivor.init()
local S = Survivor.S
local page = newPage("Survivor", true)

local ROW_BG = Color3.fromRGB(21, 10, 43)
local LINE = Color3.fromRGB(58, 31, 107)
local OFF_TRACK = Color3.fromRGB(58, 31, 107)
local RED = Color3.fromRGB(220, 70, 110)

local mk = VXMk

local orderCounter = 0
local function nextOrder()
    orderCounter = orderCounter + 1
    return orderCounter
end

local holder = mk("Frame", {
    Name = "SurvivorHolder",
    Size = UDim2.new(1, -14, 0, 0),
    Position = UDim2.fromOffset(4, 4),
    AutomaticSize = Enum.AutomaticSize.Y,
    BackgroundTransparency = 1,
    ZIndex = 44,
}, page)
mk("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 8) }, holder)

----------------------------------------------------------------
-- Barra superior: mensagem + diagnostico + desligar tudo
----------------------------------------------------------------
local strip = mk("Frame", {
    Size = UDim2.new(1, 0, 0, 34), BackgroundColor3 = CARD_BG,
    LayoutOrder = nextOrder(), ZIndex = 44,
}, holder)
homeCorner(strip, 12)
homeStroke(strip, HOME_COLORS.Purple, 1.1, 0.45)

local msgLabel = mk("TextLabel", {
    Size = UDim2.new(1, -196, 1, 0), Position = UDim2.fromOffset(12, 0),
    FontFace = VXFont.Medium, TextSize = 11, TextColor3 = HOME_MUTED,
    TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
    Text = "Survivor pronto. Escolha uma sub-aba.", ZIndex = 46,
}, strip)

local diagBtn = mk("TextButton", {
    Size = UDim2.fromOffset(84, 22), Position = UDim2.new(1, -184, 0.5, -11),
    BackgroundColor3 = HOME_COLORS.PanelSoft, FontFace = VXFont.Bold,
    Text = "Diagnostico", TextSize = 10, TextColor3 = HOME_COLORS.White, ZIndex = 46,
}, strip)
homeCorner(diagBtn, 11)

local offBtn = mk("TextButton", {
    Size = UDim2.fromOffset(90, 22), Position = UDim2.new(1, -96, 0.5, -11),
    BackgroundColor3 = RED, FontFace = VXFont.Bold,
    Text = "Desligar tudo", TextSize = 10, TextColor3 = HOME_COLORS.White, ZIndex = 46,
}, strip)
homeCorner(offBtn, 11)
VXStrip(strip, msgLabel, diagBtn, offBtn, { muted = HOME_MUTED, bright = HOME_COLORS.PurpleBright, red = RED })

local diagBox = mk("TextLabel", {
    Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
    BackgroundColor3 = ROW_BG, BackgroundTransparency = 0, Font = Enum.Font.Code,
    TextSize = 10, TextColor3 = HOME_COLORS.White, TextWrapped = true,
    TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top,
    Visible = false, LayoutOrder = nextOrder(), ZIndex = 45, Text = "",
}, holder)
homeCorner(diagBox, 10)
mk("UIPadding", {
    PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10),
    PaddingTop = UDim.new(0, 8), PaddingBottom = UDim.new(0, 8),
}, diagBox)

----------------------------------------------------------------
-- Componentes
----------------------------------------------------------------
local uiSet = {}        -- nome do recurso -> lista de funcoes que atualizam interruptores
local renderers = {}    -- funcoes que redesenham controles a partir de S
local cardList = {}     -- para atualizar os selos ON/OFF

local antiPage = newPage("Antis", true)
-- o kit trava o scroll ao arrastar slider: vale para as duas paginas (Survivor e Antis)
local pageBoth = setmetatable({}, {
    __index = function(_, k) return page[k] end,
    __newindex = function(_, k, v) page[k] = v antiPage[k] = v end,
})
local kit = VXKit({
    S = S, uiSet = uiSet, multi = true, renderers = renderers,
    nextOrder = nextOrder, cardList = cardList, page = pageBoth, msgLabel = msgLabel,
    input = UserInputService, corner = homeCorner, stroke = homeStroke, tween = homeTween,
    colors = HOME_COLORS, muted = HOME_MUTED, card = CARD_BG, row = ROW_BG, line = LINE, track = OFF_TRACK,
    save = function() Survivor.save() end,
    toggle = function(name, on) Survivor.toggle(name, on) end,
})
local newCard, refreshBadges = kit.newCard, kit.refreshBadges
local newRow, rowLabel, makeSwitch, rowButton = kit.newRow, kit.rowLabel, kit.makeSwitch, kit.rowButton
local addFeature, addSetting, addCycle = kit.addFeature, kit.addSetting, kit.addCycle
local addSlider, addChips = kit.addSlider, kit.addChips

local function refreshAll()
    for _, fn in ipairs(renderers) do pcall(fn) end
    for name, list in pairs(uiSet) do
        for _, setter in ipairs(list) do pcall(setter, S.On[name] or false) end
    end
end






-- interruptor de um recurso do motor

-- interruptor de uma opcao booleana

-- troca de valor tocando (cicla pelas opcoes)


-- varias opcoes marcaveis (Silent Aim)



----------------------------------------------------------------
-- Sub-abas geradas a partir das specs dos modulos
----------------------------------------------------------------
local TAB_ORDER = { "Stamina", "Geradores", "Block / Parry", "Personagens", "Antis", "Itens" }

-- agrupa specs com o mesmo nome de aba
local tabs, tabList = {}, {}
for _, sp in ipairs(Survivor.specs) do
    local t = tabs[sp.tab]
    if not t then
        t = { name = sp.tab, cards = {} }
        tabs[sp.tab] = t
        tabList[#tabList + 1] = t
    end
    for _, c in ipairs(sp.cards or {}) do t.cards[#t.cards + 1] = c end
end
for _, t in ipairs(tabList) do
    local chars = (t.name == "Personagens")
    VX.__vxOrganize(t, { sort = chars, balance = chars })
end
table.sort(tabList, function(a, b)
    local ia, ib = 99, 99
    for i, n in ipairs(TAB_ORDER) do
        if n == a.name then ia = i end
        if n == b.name then ib = i end
    end
    if ia ~= ib then return ia < ib end
    return a.name < b.name
end)

-- "Antis" agora e uma aba propria do menu (abaixo de Killer): sai das sub-abas do Survivor
local antiTab
for i, t in ipairs(tabList) do
    if t.name == "Antis" then antiTab = t table.remove(tabList, i) break end
end

local function proxy(options)
    local map = {}
    for _, o in ipairs(options) do map[o[1]] = o[2] end
    return setmetatable({}, {
        __index = function(_, name) return S[map[name]] end,
        __newindex = function(_, name, v) S[map[name]] = v end,
    })
end

local function captionRow(body, text)
    mk("TextLabel", {
        Size = UDim2.new(1, 0, 0, 20), FontFace = VXFont.Bold, Text = text, TextSize = 9,
        TextColor3 = HOME_COLORS.PurpleBright, TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd, LayoutOrder = nextOrder(), ZIndex = 47,
    }, body)
end

local function addButton(body, label, fn)
    local row = newRow(body, 36)
    local btn = mk("TextButton", {
        Size = UDim2.new(1, 0, 0, 26), Position = UDim2.fromOffset(0, 5), BackgroundColor3 = ROW_BG,
        FontFace = VXFont.Bold, Text = label, TextSize = 10, TextColor3 = HOME_COLORS.PurpleBright, ZIndex = 48,
    }, row)
    homeCorner(btn, 8)
    homeStroke(btn, HOME_COLORS.Purple, 1, 0.3)
    btn.MouseButton1Click:Connect(function()
        local ok, e = pcall(fn)
        if not ok then Survivor.err("botao " .. label, e) Survivor.say("Erro: " .. tostring(e):sub(1, 60)) end
        refreshAll()
        Survivor.save()
    end)
end

local function renderItem(body, it)
    local t = it.t
    if t == "feature" then addFeature(body, it.label or it.key, it.key, it.desc)
    elseif t == "setting" then addSetting(body, it.label or it.key, it.key, it.desc)
    elseif t == "slider" then addSlider(body, it.label or it.key, it.key, it.min, it.max, it.step or 1, it.suffix or "")
    elseif t == "cycle" then addCycle(body, it.label or it.key, it.key, it.options)
    elseif t == "chips" then
        local names = {}
        for _, o in ipairs(it.options) do names[#names + 1] = o[1] end
        addChips(body, names, proxy(it.options))
    elseif t == "button" then addButton(body, it.label or "OK", it.fn)
    elseif t == "caption" then captionRow(body, it.text)
    end
end

local tabNames = {}
for i, t in ipairs(tabList) do tabNames[i] = t.name end
local pillBtns = VXTabBar(holder, nextOrder(), tabNames, { Purple = HOME_COLORS.Purple, White = HOME_COLORS.White }, ROW_BG)
local subpages = {}
local function showTab(name)
    for n, fr in pairs(subpages) do fr.Visible = (n == name) end
    for n, b in pairs(pillBtns) do
        local on = n == name
        VXTabSelect(b, on, HOME_COLORS.White, HOME_MUTED)
    end
    Survivor.__tab = name
end

for _, tab in ipairs(tabList) do
    local btn = pillBtns[tab.name]

    local cols = mk("Frame", {
        Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1,
        LayoutOrder = nextOrder(), ZIndex = 44, Visible = false,
    }, holder)
    mk("UIListLayout", {
        FillDirection = Enum.FillDirection.Horizontal, SortOrder = Enum.SortOrder.LayoutOrder,
        Padding = UDim.new(0, 8), VerticalAlignment = Enum.VerticalAlignment.Top,
    }, cols)
    local columns = {}
    for c = 1, 2 do
        local col = mk("Frame", {
            Size = UDim2.new(0.5, -4, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
            BackgroundTransparency = 1, LayoutOrder = c, ZIndex = 44,
        }, cols)
        mk("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 8) }, col)
        columns[c] = col
    end
    subpages[tab.name] = cols
    btn.MouseButton1Click:Connect(function() showTab(tab.name) end)

    for _, card in ipairs(tab.cards) do
        local feats = {}
        for _, it in ipairs(card.items or {}) do
            if it.t == "feature" then feats[#feats + 1] = it.key end
        end
        local body = newCard(columns[card.col == 2 and 2 or 1], card.title, feats, card.open == true)
        for _, it in ipairs(card.items or {}) do
            local ok, e = pcall(renderItem, body, it)
            if not ok then Survivor.err("UI " .. tostring(it.key or it.label), e) end
        end
    end
end
if tabList[1] then showTab(tabList[1].name) end

-- Pagina "Antis" (aba propria no menu)
do
    local aHolder = mk("Frame", {
        Name = "AntisHolder", Size = UDim2.new(1, -14, 0, 0), Position = UDim2.fromOffset(4, 4),
        AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, ZIndex = 44,
    }, antiPage)
    mk("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 8) }, aHolder)
    local cols = mk("Frame", {
        Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1,
        LayoutOrder = 1, ZIndex = 44,
    }, aHolder)
    mk("UIListLayout", {
        FillDirection = Enum.FillDirection.Horizontal, SortOrder = Enum.SortOrder.LayoutOrder,
        Padding = UDim.new(0, 8), VerticalAlignment = Enum.VerticalAlignment.Top,
    }, cols)
    local columns = {}
    for c = 1, 2 do
        local col = mk("Frame", {
            Size = UDim2.new(0.5, -4, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
            BackgroundTransparency = 1, LayoutOrder = c, ZIndex = 44,
        }, cols)
        mk("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 8) }, col)
        columns[c] = col
    end
    for _, card in ipairs(antiTab and antiTab.cards or {}) do
        local feats = {}
        for _, it in ipairs(card.items or {}) do
            if it.t == "feature" then feats[#feats + 1] = it.key end
        end
        local body = newCard(columns[card.col == 2 and 2 or 1], card.title, feats, card.open == true)
        for _, it in ipairs(card.items or {}) do
            local ok, e = pcall(renderItem, body, it)
            if not ok then Survivor.err("UI " .. tostring(it.key or it.label), e) end
        end
    end
end

----------------------------------------------------------------
-- Ligacoes com o motor
----------------------------------------------------------------
Survivor.onToggle = function(name, on)
    local list = uiSet[name]
    if list then for _, setVisual in ipairs(list) do setVisual(on) end end
    refreshBadges()
end

Survivor.onMsg = function(msg)
    msgLabel.Text = tostring(msg)
    msgLabel.TextColor3 = HOME_COLORS.PurpleBright
end

offBtn.MouseButton1Click:Connect(function()
    Survivor.disableAll()
    msgLabel.Text = "Tudo desligado."
    msgLabel.TextColor3 = HOME_MUTED
end)

diagBtn.MouseButton1Click:Connect(function()
    diagBox.Visible = not diagBox.Visible
    if diagBox.Visible then
        local ok, text = pcall(Survivor.diagnose)
        text = ok and text or ("erro no diagnostico: " .. tostring(text))
        diagBox.Text = text
        if type(setclipboard) == "function" then
            pcall(setclipboard, text)
            msgLabel.Text = "Diagnostico copiado para a area de transferencia."
        end
    end
end)

refreshBadges()
end
Survivor.__buildUI()

----------------------------------------------------------------
-- VISIONX KILLER
----------------------------------------------------------------
Killer = {}
Killer.__mods = {}     -- funcoes dos modulos (preenchido pelos arquivos sv_*.lua)
Killer.__names = {}
Killer.__build = function()
local HttpService2 = game:GetService("HttpService")

local S = { On = {} }
local F = {}
local specs = {}
local diags = {}
Killer.S, Killer.F, Killer.specs = S, F, specs
Killer.ModErrors = {}

----------------------------------------------------------------
-- Mensagens
----------------------------------------------------------------
local lastWarn = {}
function Killer.say(msg)
    if Killer.onMsg then pcall(Killer.onMsg, msg) end
end
function Killer.err(name, e)
    local now = os.clock()
    if (lastWarn[name] or 0) + 5 < now then
        lastWarn[name] = now
        warn("[VisionX Killer] " .. tostring(name) .. ": " .. tostring(e))
    end
end

----------------------------------------------------------------
-- Registro de modulo: { S = padroes, F = recursos, spec = tela, diagnose = fn }
----------------------------------------------------------------
function Killer.register(mod)
    for k, v in pairs(mod.S or {}) do
        if S[k] ~= nil then
            warn("[VisionX Killer] chave de configuracao repetida: " .. tostring(k))
        else
            S[k] = v
        end
    end
    for k, f in pairs(mod.F or {}) do
        if F[k] then
            warn("[VisionX Killer] recurso repetido: " .. tostring(k))
        else
            F[k] = f
        end
    end
    if mod.spec then specs[#specs + 1] = mod.spec end
    if mod.diagnose then diags[#diags + 1] = mod.diagnose end
end

----------------------------------------------------------------
-- Ligar / desligar (cada recurso isolado por pcall)
----------------------------------------------------------------
function Killer.toggle(name, on)
    on = on and true or false
    local f = F[name]
    if not f then return false end
    if (S.On[name] or false) == on then
        if Killer.onToggle then pcall(Killer.onToggle, name, on) end
        return true
    end
    S.On[name] = on
    local failMsg
    local fn = on and f.start or f.stop
    if fn then
        local ok, r1, r2 = pcall(fn)
        if not ok then
            Killer.err(name, r1)
            failMsg = tostring(r1)
        elseif r1 == false then
            failMsg = tostring(r2 or "indisponivel")
        end
    end
    if on and failMsg then
        S.On[name] = false
        pcall(function() if f.stop then f.stop() end end)
        Killer.say(name .. ": " .. failMsg)
    end
    if Killer.onToggle then pcall(Killer.onToggle, name, S.On[name] or false) end
    return not failMsg
end

function Killer.disableAll()
    for name in pairs(F) do
        if S.On[name] then Killer.toggle(name, false) end
    end
end

----------------------------------------------------------------
-- Diagnostico
----------------------------------------------------------------
function Killer.diagnose()
    local lines = { "VisionX Killer - diagnostico" }
    local ex = "?"
    pcall(function() ex = tostring((identifyexecutor and identifyexecutor()) or "?") end)
    lines[#lines + 1] = "Executor: " .. ex
    lines[#lines + 1] = "hookfunction: " .. tostring(type(hookfunction) == "function")
    local on = {}
    for k, v in pairs(S.On) do if v then on[#on + 1] = k end end
    table.sort(on)
    lines[#lines + 1] = "Ligados: " .. (#on > 0 and table.concat(on, ", ") or "nenhum")
    for name, e in pairs(Killer.ModErrors) do
        lines[#lines + 1] = "MODULO COM ERRO [" .. name .. "]: " .. tostring(e)
    end
    for _, d in ipairs(diags) do
        local ok, t = pcall(d)
        lines[#lines + 1] = ok and tostring(t) or ("erro no diagnostico: " .. tostring(t))
    end
    return table.concat(lines, "\n")
end

----------------------------------------------------------------
-- Salvar / carregar (nunca liga recursos sozinho)
----------------------------------------------------------------
local FILE = "VisionX_Killer.json"
local saveQueued = false
function Killer.save()
    if saveQueued or type(writefile) ~= "function" then return end
    saveQueued = true
    task.delay(1, function()
        saveQueued = false
        local data = {}
        for k, v in pairs(S) do
            local t = type(v)
            if k ~= "On" and (t == "number" or t == "string" or t == "boolean" or t == "table") then
                data[k] = v
            end
        end
        local ok, json = pcall(function() return HttpService2:JSONEncode(data) end)
        if ok then pcall(writefile, FILE, json) end
    end)
end

function Killer.load()
    if type(readfile) ~= "function" or type(isfile) ~= "function" then return end
    local okf, exists = pcall(isfile, FILE)
    if not okf or not exists then return end
    local ok, data = pcall(function() return HttpService2:JSONDecode(readfile(FILE)) end)
    if not ok or type(data) ~= "table" then return end
    for k, v in pairs(data) do
        if k ~= "On" and S[k] ~= nil and type(S[k]) == type(v) then
            if type(v) == "table" then
                for kk, vv in pairs(v) do
                    if type(S[k][kk]) == type(vv) then S[k][kk] = vv end
                end
            else
                S[k] = v
            end
        end
    end
end

----------------------------------------------------------------
-- Inicializa todos os modulos (um com erro nao derruba os outros)
----------------------------------------------------------------
function Killer.init()
    if Killer.__inited then return end
    Killer.__inited = true
    for i, fn in ipairs(Killer.__mods) do
        local name = Killer.__names[i] or ("modulo" .. i)
        local ok, e = pcall(fn, Killer)
        if not ok then
            Killer.ModErrors[name] = e
            warn("[VisionX Killer] modulo " .. name .. " falhou ao carregar: " .. tostring(e))
            specs[#specs + 1] = {
                tab = name,
                cards = { { title = "Modulo indisponivel", col = 1, items = {
                    { t = "caption", text = "Falhou ao carregar: " .. tostring(e):sub(1, 90) },
                } } },
            }
        end
    end
    Killer.load()
end

end
Killer.__build()

Killer.__names[#Killer.__names + 1] = "Ataque"
Killer.__mods[#Killer.__mods + 1] = function(SV)
    local lp = Players.LocalPlayer
    local RS = game:GetService("ReplicatedStorage")
    local WS = game:GetService("Workspace")

    local DATA_URL = "https://gist.githubusercontent.com/zxcursedsocute/e19bb9a754745c8f494fc416324febd2/raw/gistfile1.json"
    local M1_COOLDOWN = 1.9
    local HUMANIZE = 1.2
    local DODGE_COOLDOWN = 0.8
    local CHANCE_RADIUS = 75
    -- habilidade de esquiva por killer (nome do personagem)
    local DODGE_ABILITY = { JohnDoe = "404Error", Slasher = "RagingPace" }
    -- nome do ataque basico por killer
    local function attackName(n)
        if n == "Noli" then return "Stab"
        elseif n == "c00lkidd" then return "Punch"
        elseif n == "Sixer" then return "Carving Slash"
        end
        return "Slash"
    end

    local DEF = {
        atk_facing = false, atk_autolock = false, atk_method = "Ambos",
        atk_lockdur = 0.7, atk_smooth = 0.05, atk_pred = 0.1, atk_dist = 15,
        atk_dodge_radius = 18,
    }
    local S0 = {}
    for k, v in pairs(DEF) do S0[k] = v end

    local remote
    local function getRemote()
        if remote and remote.Parent then return remote end
        pcall(function()
            local mods = RS:FindFirstChild("Modules")
            remote = mods and mods:FindFirstChild("RemoteEvent", true)
        end)
        return remote
    end

    local function fireAbility(name)
        local re = getRemote()
        if not re or type(buffer) ~= "table" or not buffer.fromstring then return false end
        return (pcall(function()
            re:FireServer("UseActorAbility", { buffer.fromstring(string.pack("<Bi4", 3, #name) .. name) })
        end))
    end

    local function survivorsFolder()
        local pl = WS:FindFirstChild("Players")
        return pl and pl:FindFirstChild("Survivors")
    end
    local function isKiller()
        local ch = lp.Character
        return ch ~= nil and ch.Parent ~= nil and ch.Parent.Name == "Killers"
    end

    ------------------------------------------------------------------
    -- Auto M1
    ------------------------------------------------------------------
    local m1Conn
    local lastAtk = 0
    local lockTarget, lockUntil = nil, 0

    local function nearestSurvivor(origin, maxd)
        local folder = survivorsFolder()
        if not folder then return nil end
        local best, bd = nil, maxd
        for _, ch in ipairs(folder:GetChildren()) do
            local hrp = ch:FindFirstChild("HumanoidRootPart")
            local hum = ch:FindFirstChildOfClass("Humanoid")
            if hrp and hum and hum.Health > 0 then
                local d = (hrp.Position - origin).Magnitude
                if d <= bd then bd, best = d, hrp end
            end
        end
        return best
    end

    local function aimStep(dt)
        if not SV.S.atk_autolock then return end
        local now = os.clock()
        if now >= lockUntil or not lockTarget or not lockTarget.Parent then return end
        local th = lockTarget.Parent:FindFirstChildOfClass("Humanoid")
        if th and th.Health <= 0 then lockTarget = nil return end
        local ch = lp.Character
        local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
        if not hrp then return end
        local t = now * 2.5
        local noise = Vector3.new(math.noise(t, 0, 0), math.noise(0, t, 0), math.noise(0, 0, t)) * HUMANIZE
        local vel = lockTarget.AssemblyLinearVelocity or Vector3.zero
        local aim = lockTarget.Position + vel * (tonumber(SV.S.atk_pred) or 0) + noise
        local sm = math.clamp(tonumber(SV.S.atk_smooth) or 0.05, 0.01, 1)
        local m = SV.S.atk_method
        local mode = (m == "Ambos" and "Both") or m
        -- mesma forca de antes a 60 FPS, agora igual em qualquer FPS
        Combat.aim(mode, aim, Combat.alphaS(sm * 100, dt), hrp)
    end

    local function m1Step()
        if not isKiller() then return end
        local ch = lp.Character
        local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
        if not hrp then return end
        local now = os.clock()
        if now - lastAtk < M1_COOLDOWN then return end
        local origin = hrp.Position
        local target = nearestSurvivor(origin, tonumber(SV.S.atk_dist) or 15)
        if not target then return end
        if SV.S.atk_facing then
            local dx, dz = target.Position.X - origin.X, target.Position.Z - origin.Z
            local mag = math.sqrt(dx * dx + dz * dz)
            if mag > 0 then
                local lv = hrp.CFrame.LookVector
                if (dx / mag) * lv.X + (dz / mag) * lv.Z < 0.4 then return end
            end
        end
        if fireAbility(attackName(ch.Name)) then
            lastAtk = now
            if SV.S.atk_autolock then
                lockTarget = target
                lockUntil = now + (tonumber(SV.S.atk_lockdur) or 0.7)
            end
        end
    end

    ------------------------------------------------------------------
    -- Auto Dodge (Raging Pace / 404 Error)
    ------------------------------------------------------------------
    local dData = { loaded = false, loading = false, trigger = {}, chance = {} }
    local dConns, dWired = {}, {}
    local dAlive = false
    local lastDodge = 0

    local function loadData()
        if dData.loaded or dData.loading then return end
        dData.loading = true
        task.spawn(function()
            local ok, e = pcall(function()
                local raw = game:HttpGet(DATA_URL)
                local j = game:GetService("HttpService"):JSONDecode(raw)
                local owner = { a = "Shedletsky", b = "Guest1337", c = "JaneDoe", d = "TwoTime", e = "Chance" }
                for key, sounds in pairs(j.d or {}) do
                    if owner[key] then
                        for id, v in pairs(sounds) do
                            if v then
                                local n = tostring(id):match("%d+")
                                if n then
                                    dData.trigger[n] = true
                                    if key == "e" then dData.chance[n] = true end
                                end
                            end
                        end
                    end
                end
            end)
            dData.loading = false
            if ok then dData.loaded = true else SV.err("Ataque", e) end
        end)
    end

    local function tryDodge(radius)
        local ch = lp.Character
        local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
        if not hrp or not isKiller() then return end
        local ab = DODGE_ABILITY[ch.Name]
        if not ab then return end
        if os.clock() - lastDodge < DODGE_COOLDOWN then return end
        if nearestSurvivor(hrp.Position, radius) then
            if fireAbility(ab) then lastDodge = os.clock() end
        end
    end

    local function onSound(snd)
        if not dAlive or not dData.loaded then return end
        local id = tostring(snd.SoundId):match("%d+")
        if id and dData.trigger[id] then
            local radius = dData.chance[id] and CHANCE_RADIUS or (tonumber(SV.S.atk_dodge_radius) or 18)
            tryDodge(radius)
        end
    end

    local function wire(inst)
        if not dAlive or dWired[inst] or not inst:IsA("Sound") then return end
        dWired[inst] = true
        dConns[#dConns + 1] = VXC(inst.Played, function() pcall(onSound, inst) end)
        dConns[#dConns + 1] = VXC(inst:GetPropertyChangedSignal("IsPlaying"), function()
            if inst.IsPlaying then pcall(onSound, inst) end
        end)
    end

    SV.register({
        S = S0,
        F = {
            AutoM1 = {
                start = function()
                    if type(buffer) ~= "table" or not buffer.fromstring then return false, "executor sem buffer" end
                    if not getRemote() then return false, "RemoteEvent nao encontrado" end
                    lastAtk, lockTarget, lockUntil = 0, nil, 0
                    m1Conn = VXC(RunService.Heartbeat, function()
                        local ok, e = pcall(m1Step)
                        if not ok then SV.err("Ataque", e) end
                    end)
                    Combat.addJob("SlasherLock", aimStep)
                end,
                stop = function()
                    if m1Conn then m1Conn:Disconnect() m1Conn = nil end
                    Combat.removeJob("SlasherLock")
                    lockTarget, lockUntil = nil, 0
                end,
            },
            AutoDodge = {
                start = function()
                    if type(buffer) ~= "table" or not buffer.fromstring then return false, "executor sem buffer" end
                    if not dData.loaded and type(game.HttpGet) ~= "function" then return false, "executor sem HttpGet" end
                    if not getRemote() then return false, "RemoteEvent nao encontrado" end
                    dAlive = true
                    lastDodge = 0
                    loadData()
                    dConns[#dConns + 1] = VXC(WS.DescendantAdded, function(d)
                        task.defer(function() pcall(wire, d) end)
                    end)
                    task.spawn(function()
                        local n = 0
                        for _, d in ipairs(WS:GetDescendants()) do
                            if not dAlive then return end
                            pcall(wire, d)
                            n = n + 1
                            if n % 500 == 0 then task.wait() end
                        end
                    end)
                end,
                stop = function()
                    dAlive = false
                    for _, c in ipairs(dConns) do pcall(function() c:Disconnect() end) end
                    dConns, dWired = {}, {}
                end,
            },
        },
        spec = (function()
            local function setAll(t)
                for k, v in pairs(t) do SV.S[k] = v end
            end
            return {
                tab = "Ataque",
                cards = {
                    { title = "Auto M1", col = 1, open = true, items = {
                        { t = "feature", key = "AutoM1", label = "Auto M1", desc = "Ataca o survivor mais proximo" },
                        { t = "setting", key = "atk_facing", label = "Checar direcao", desc = "So ataca se estiver de frente" },
                        { t = "setting", key = "atk_autolock", label = "Travar mira ao atacar", desc = "Mira no alvo so ao atacar" },
                        { t = "cycle", key = "atk_method", label = "Metodo de mira", options = { "Camera", "Character", "Ambos" } },
                        { t = "slider", key = "atk_lockdur", label = "Duracao da trava", min = 0.1, max = 3, step = 0.1, suffix = "s" },
                        { t = "slider", key = "atk_smooth", label = "Suavidade (legit)", min = 0.01, max = 0.15, step = 0.01 },
                        { t = "slider", key = "atk_pred", label = "Predicao da mira", min = 0, max = 1, step = 0.05 },
                        { t = "slider", key = "atk_dist", label = "Distancia de ataque", min = 5, max = 30, step = 1 },
                    } },
                    { title = "Auto Dodge", col = 2, open = true, items = {
                        { t = "feature", key = "AutoDodge", label = "Raging Pace / 404", desc = "Esquiva ao ouvir golpe proximo" },
                        { t = "slider", key = "atk_dodge_radius", label = "Raio de esquiva", min = 5, max = 40, step = 1 },
                        { t = "caption", text = "Slasher: Raging Pace | JohnDoe: 404" },
                    } },
                    { title = "Presets", col = 2, open = true, items = {
                        { t = "button", label = "Recomendado", fn = function()
                            setAll({ atk_facing = true, atk_autolock = true, atk_method = "Ambos", atk_lockdur = 0.6,
                                atk_smooth = 0.06, atk_pred = 0.1, atk_dist = 15, atk_dodge_radius = 18 })
                            SV.say("Preset recomendado carregado")
                        end },
                        { t = "button", label = "Blatant", fn = function()
                            setAll({ atk_facing = false, atk_autolock = true, atk_method = "Ambos", atk_lockdur = 1.5,
                                atk_smooth = 0.15, atk_pred = 0.2, atk_dist = 28, atk_dodge_radius = 35 })
                            SV.say("Preset blatant carregado")
                        end },
                        { t = "button", label = "Resetar", fn = function()
                            setAll(DEF)
                            SV.say("Valores de ataque resetados")
                        end },
                    } },
                },
            }
        end)(),
        diagnose = function()
            return string.format("remote=%s | M1=%s | Dodge=%s | sons=%s",
                tostring(getRemote() ~= nil), tostring(SV.S.On.AutoM1 == true),
                tostring(SV.S.On.AutoDodge == true), tostring(dData.loaded))
        end,
    })
end

Killer.__names[#Killer.__names + 1] = "Defesa"
Killer.__mods[#Killer.__mods + 1] = function(SV)
    local lp = Players.LocalPlayer
    local WS = workspace

    local STAB_SOUNDS = { ["99820161736138"] = true, ["86710781315432"] = true, ["144352131"] = true }

    local BS = { conns = {}, hb = nil, sounds = {}, near = false, target = nil, parts = {}, gyro = nil }
    local SPD = { conn = nil, orig = setmetatable({}, { __mode = "k" }) }

    local function root(ch) return ch and ch:FindFirstChild("HumanoidRootPart") end
    local function survivors()
        local p = WS:FindFirstChild("Players")
        return p and p:FindFirstChild("Survivors")
    end
    local function on(n) return SV.S.On and SV.S.On[n] == true end

    -- ------------------------------------------------------- desenho (Parts)
    local function getPart(name, cyl)
        local p = BS.parts[name]
        if p and p.Parent then return p end
        p = VXI("Part")
        p.Anchored = true
        p.CanCollide = false
        p.CanTouch = false
        p.CanQuery = false
        p.CastShadow = false
        p.Material = Enum.Material.Neon
        p.Shape = cyl and Enum.PartType.Cylinder or Enum.PartType.Block
        p.Transparency = 1
        p.Parent = WS
        BS.parts[name] = p
        return p
    end
    local function hideAll()
        for _, p in pairs(BS.parts) do
            if p and p.Parent then p.Transparency = 1 end
        end
    end
    local function destroyParts()
        for k, p in pairs(BS.parts) do
            pcall(function() p:Destroy() end)
            BS.parts[k] = nil
        end
    end
    local function line(name, a, b, col)
        local p = getPart(name, false)
        local len = (b - a).Magnitude
        if len < 0.01 then p.Transparency = 1 return end
        p.Size = Vector3.new(0.08, 0.08, len)
        p.CFrame = CFrame.lookAt(a, b) * CFrame.new(0, 0, -len / 2)
        p.Color = col
        p.Transparency = 0
    end
    local function dot(name, pos, col)
        local p = getPart(name, false)
        p.Size = Vector3.new(0.5, 0.5, 0.5)
        p.CFrame = CFrame.new(pos)
        p.Color = col
        p.Transparency = 0
    end
    local function circle(name, pos, r, col)
        local p = getPart(name, true)
        p.Size = Vector3.new(0.05, r * 2, r * 2)
        p.CFrame = CFrame.new(pos) * CFrame.Angles(0, 0, math.rad(90))
        p.Color = col
        p.Transparency = 0.7
    end
    local CONE_NAMES = { "FrameCenterToLeft", "FrameCenterToRight", "CP_Center", "CP_Left", "CP_Right",
        "LineToT_Center", "LineToT_Left", "LineToT_Right" }
    local function hideCone()
        for _, n in ipairs(CONE_NAMES) do
            local p = BS.parts[n]
            if p and p.Parent then p.Transparency = 1 end
        end
    end

    -- ------------------------------------------------------- deteccao
    local function twoTimes()
        local out = {}
        local f = survivors()
        if not f then return out end
        for _, m in ipairs(f:GetChildren()) do
            if m:IsA("Model") then
                local n = string.lower(m.Name):gsub("%s+", "")
                if n == "twotime" and root(m) then out[#out + 1] = m end
            end
        end
        return out
    end

    local function step()
        local S = SV.S
        local r0 = root(lp.Character)
        if not r0 then return end
        BS.near, BS.target = false, nil
        BS.fallback, BS.fallbackD = nil, math.huge
        local best = math.huge
        for _, m in ipairs(twoTimes()) do
            local hr = root(m)
            if hr then
                local d = (hr.Position - r0.Position).Magnitude
                local hit = false
                if S.bs_mode == "Around" then
                    hit = d <= S.bs_range
                else
                    if d <= S.bs_range then
                        local look = r0.CFrame.LookVector
                        local v = hr.Position - r0.Position
                        local dir = v.Magnitude > 0.05 and v.Unit or (-look)
                        local ang = math.deg(math.acos(math.clamp((-look):Dot(dir), -1, 1)))
                        if ang <= S.bs_angle / 2 then hit = true end
                    end
                end
                if hit then
                    BS.near = true
                    if d < best then best, BS.target = d, m end
                elseif not BS.target then
                    BS.target = m
                end
                if d <= S.bs_range * 1.5 and (not BS.fallback or d < BS.fallbackD) then
                    BS.fallback, BS.fallbackD = m, d
                end
            end
        end

        if not on("BackstabCone") then hideAll() return end
        local tr = BS.target and root(BS.target)
        local tp = tr and tr.Position
        if S.bs_mode == "Around" then
            hideCone()
            circle("MainCircle", r0.Position - Vector3.new(0, 0.8, 0), S.bs_range,
                BS.near and Color3.fromRGB(50, 255, 50) or Color3.fromRGB(255, 50, 50))
        else
            local mc = BS.parts.MainCircle
            if mc and mc.Parent then mc.Transparency = 1 end
            local look = r0.CFrame.LookVector
            local half = math.rad(S.bs_angle / 2)
            local c = r0.Position + (-look) * S.bs_range - Vector3.new(0, 0.8, 0)
            local base = CFrame.new(Vector3.zero, look)
            local l = (base * CFrame.Angles(0, half, 0)).LookVector
            local r = (base * CFrame.Angles(0, -half, 0)).LookVector
            local k = S.bs_range * (90 / math.max(S.bs_angle, 10))
            local pl, pr = c + l * k, c + r * k
            local yel = Color3.fromRGB(255, 255, 0)
            line("FrameCenterToLeft", c, pl, yel)
            line("FrameCenterToRight", c, pr, yel)
            local gr = Color3.fromRGB(150, 255, 0)
            dot("CP_Center", c, gr)
            dot("CP_Left", pl, gr)
            dot("CP_Right", pr, gr)
            if BS.near and tp then
                local red = Color3.fromRGB(255, 0, 0)
                line("LineToT_Center", c, tp, red)
                line("LineToT_Left", pl, tp, red)
                line("LineToT_Right", pr, tp, red)
            else
                local lp2 = { "LineToT_Center", "LineToT_Left", "LineToT_Right" }
                for _, n in ipairs(lp2) do
                    local p = BS.parts[n]
                    if p and p.Parent then p.Transparency = 1 end
                end
            end
        end
    end

    local function onStabSound(snd)
        if not on("AntiBackstab") then return end
        local id = tostring(snd.SoundId):match("%d+")
        if not id or not STAB_SOUNDS[id] then return end
        local tgt = (BS.near and BS.target) or BS.fallback
        if not tgt then return end
        local ch = lp.Character
        local hrp = root(ch)
        local hum = ch and ch:FindFirstChildOfClass("Humanoid")
        local tr = root(tgt)
        if not (hrp and hum and tr) then return end
        hum.AutoRotate = false
        local tp = tr.Position
        local g = VXI("BodyGyro")
        g.MaxTorque = Vector3.new(0, math.huge, 0)
        g.D = 500
        g.P = 50000
        g.CFrame = CFrame.lookAt(hrp.Position, Vector3.new(tp.X, hrp.Position.Y, tp.Z))
        g.Parent = hrp
        if BS.gyro then pcall(function() BS.gyro:Destroy() end) end
        BS.gyro = g
        -- alem do BodyGyro, forca a rotacao direto por 0.3s (alguns killers ignoram o gyro)
        local untilT = os.clock() + 0.3
        local turnConn
        turnConn = VXC(RunService.Heartbeat, function()
            if os.clock() > untilT or not hrp.Parent or not tr.Parent then
                turnConn:Disconnect()
                return
            end
            pcall(function()
                local p, t = hrp.Position, tr.Position
                hrp.CFrame = CFrame.lookAt(p, Vector3.new(t.X, p.Y, t.Z))
            end)
        end)
        BS.conns[#BS.conns + 1] = turnConn
        task.delay(0.3, function()
            pcall(function() turnConn:Disconnect() end)
            pcall(function() g:Destroy() end)
            if BS.gyro == g then BS.gyro = nil end
            pcall(function() if hum and hum.Parent then hum.AutoRotate = true end end)
        end)
    end

    local function watchSound(snd)
        if not snd:IsA("Sound") or BS.sounds[snd] then return end
        local c1 = VXC(snd.Played, function() onStabSound(snd) end)
        local c2 = VXC(snd:GetPropertyChangedSignal("IsPlaying"), function()
            if snd.IsPlaying then onStabSound(snd) end
        end)
        local c3
        c3 = snd.Destroying:Connect(function()
            c1:Disconnect() c2:Disconnect() c3:Disconnect()
            BS.sounds[snd] = nil
        end)
        BS.sounds[snd] = { c1, c2, c3 }
        if snd.IsPlaying then onStabSound(snd) end
    end

    local function ensureLoop()
        local need = on("AntiBackstab") or on("BackstabCone")
        if need and not BS.hb then
            BS.hb = VXC(RunService.Heartbeat, function()
                local ok, e = pcall(step)
                if not ok then SV.err("Defesa", e) end
            end)
        elseif not need and BS.hb then
            BS.hb:Disconnect()
            BS.hb = nil
            hideAll()
        end
    end

    local function soundStop()
        for _, c in ipairs(BS.conns) do pcall(function() c:Disconnect() end) end
        BS.conns = {}
        for s, cs in pairs(BS.sounds) do
            for _, c in ipairs(cs) do pcall(function() c:Disconnect() end) end
            BS.sounds[s] = nil
        end
        if BS.gyro then pcall(function() BS.gyro:Destroy() end) BS.gyro = nil end
        local hum = lp.Character and lp.Character:FindFirstChildOfClass("Humanoid")
        if hum then pcall(function() hum.AutoRotate = true end) end
    end
    local function loopStop()
        if BS.hb then BS.hb:Disconnect() BS.hb = nil end
        destroyParts()
        BS.near, BS.target = false, nil
    end

    -- ------------------------------------------------------- velocidade (C00lKidd)
    local function spdStop()
        if SPD.conn then SPD.conn:Disconnect() SPD.conn = nil end
        for lv, v in pairs(SPD.orig) do
            pcall(function() if lv.Parent then lv.LineVelocity = v end end)
            SPD.orig[lv] = nil
        end
    end

    SV.register({
        S = {
            bs_mode = "Behind", bs_range = 10, bs_angle = 90,
            spd_value = 90,
        },
        F = {
            AntiBackstab = {
                start = function()
                    soundStop()
                    BS.conns[#BS.conns + 1] = VXC(WS.DescendantAdded, function(d)
                        if d:IsA("Sound") then watchSound(d) end
                    end)
                    local token = BS.conns -- soundStop troca a tabela: a varredura antiga para
                    task.spawn(function()
                        for i, d in ipairs(WS:GetDescendants()) do
                            if BS.conns ~= token then return end
                            if d:IsA("Sound") and d.Parent then watchSound(d) end
                            if i % 1500 == 0 then task.wait() end
                        end
                    end)
                    local okSS, SS = pcall(function() return game:GetService("SoundService") end)
                    if okSS and SS then
                        for _, d in ipairs(SS:GetDescendants()) do
                            if d:IsA("Sound") then watchSound(d) end
                        end
                        BS.conns[#BS.conns + 1] = VXC(SS.DescendantAdded, function(d)
                            if d:IsA("Sound") then watchSound(d) end
                        end)
                    end
                    ensureLoop()
                    return true
                end,
                stop = function()
                    soundStop()
                    if not on("BackstabCone") then loopStop() end
                end,
            },
            BackstabCone = {
                start = function() ensureLoop() return true end,
                stop = function()
                    if on("AntiBackstab") then hideAll() else loopStop() end
                end,
            },
            KillerSpeed = {
                start = function()
                    spdStop()
                    SPD.conn = VXC(RunService.Stepped, function()
                        if not on("KillerSpeed") then return end
                        local ch = lp.Character
                        if not ch or string.lower(ch.Name) ~= "c00lkidd" then return end
                        local hrp = root(ch)
                        local lv = hrp and hrp:FindFirstChildWhichIsA("LinearVelocity")
                        if lv and lv:IsDescendantOf(ch) then
                            if SPD.orig[lv] == nil then SPD.orig[lv] = lv.LineVelocity end
                            lv.LineVelocity = SV.S.spd_value
                        end
                    end)
                    return true
                end,
                stop = function() spdStop() end,
            },
        },
        spec = {
            tab = "Defesa",
            cards = {
                { title = "Anti Backstab", col = 1, open = true, items = {
                    { t = "feature", key = "AntiBackstab", label = "Anti Backstab", desc = "Vira p/ Two Time ao esfaquear" },
                    { t = "feature", key = "BackstabCone", label = "Mostrar cone", desc = "Desenha a area checada" },
                    { t = "cycle", key = "bs_mode", label = "Area", options = { "Behind", "Around" } },
                    { t = "slider", key = "bs_range", label = "Alcance", min = 5, max = 30, step = 1 },
                    { t = "slider", key = "bs_angle", label = "Angulo do cone", min = 10, max = 180, step = 1, suffix = "°" },
                } },
                { title = "Velocidade (C00lKidd)", col = 2, open = true, items = {
                    { t = "feature", key = "KillerSpeed", label = "Custom Walk Speed", desc = "Forca a velocidade do dash" },
                    { t = "slider", key = "spd_value", label = "Override Speed", min = 30, max = 150, step = 1 },
                } },
            },
        },
        diagnose = function()
            return string.format("AntiBackstab=%s perto=%s cone=%s | Speed=%s",
                tostring(on("AntiBackstab")), tostring(BS.near), tostring(on("BackstabCone")), tostring(on("KillerSpeed")))
        end,
    })
end

Killer.__names[#Killer.__names + 1] = "Personagens"
Killer.__mods[#Killer.__mods + 1] = function(SV)
    local lp = Players.LocalPlayer
    local RS = game:GetService("ReplicatedStorage")
    local WS = workspace
    local PathfindingService = game:GetService("PathfindingService")

    local function on(name) return SV.S.On and SV.S.On[name] == true end
    local function disc(c) if c then pcall(function() c:Disconnect() end) end end
    local function myChar() return lp.Character end
    local function myRoot()
        local ch = lp.Character
        return ch and ch:FindFirstChild("HumanoidRootPart")
    end
    local function charIs(n)
        local ch = lp.Character
        return ch ~= nil and ch.Name == n
    end
    local function survivorsFolder()
        local p = WS:FindFirstChild("Players")
        return p and p:FindFirstChild("Survivors")
    end
    local function assetsRoot() return RS:FindFirstChild("Assets") end

    ------------------------------------------------------------------
    -- Rede: remote de habilidades + hook unico de FireServerConnection
    ------------------------------------------------------------------
    local remote
    local function getRemote()
        if remote and remote.Parent then return remote end
        pcall(function()
            local mods = RS:FindFirstChild("Modules")
            local net = mods and mods:FindFirstChild("Network")
            remote = (net and net:FindFirstChild("RemoteEvent")) or (mods and mods:FindFirstChild("RemoteEvent", true))
        end)
        return remote
    end

    local function fireAbility(name)
        local re = getRemote()
        if not re or type(buffer) ~= "table" or not buffer.fromstring then return false end
        return (pcall(function()
            re:FireServer("UseActorAbility", { buffer.fromstring(string.pack("<Bi4", 3, #name) .. name) })
        end))
    end

    local netCache
    local function netLib()
        if netCache then return netCache end
        local g = (getgenv and getgenv()) or _G
        if type(g.__CURSEDSAKEN_NETWORK_LIBRARY) == "table" then
            netCache = g.__CURSEDSAKEN_NETWORK_LIBRARY
            return netCache
        end
        pcall(function()
            local mods = RS:FindFirstChild("Modules")
            local node = mods and mods:FindFirstChild("Network")
            local modScript
            if node and node:IsA("ModuleScript") then
                modScript = node
            elseif node then
                local inner = node:FindFirstChild("Network")
                if inner and inner:IsA("ModuleScript") then modScript = inner end
            end
            if not modScript and mods then
                for _, d in ipairs(mods:GetDescendants()) do
                    if d.Name == "Network" and d:IsA("ModuleScript") then modScript = d break end
                end
            end
            if modScript then
                local r = require(modScript)
                if type(r) == "table" then netCache = r end
            end
        end)
        return netCache
    end

    local netHandlers = {}      -- [chave] = fn(nomeRemote, tipo, args) -> "drop" para cancelar
    local netHooked, netOrig = false, nil
    local function addNet(key, fn)
        local net = netLib()
        if type(net) ~= "table" or type(net.FireServerConnection) ~= "function" then
            return false, "biblioteca de rede indisponivel"
        end
        if not netHooked then
            if type(hookfunction) ~= "function" then return false, "executor sem hookfunction" end
            local ok, e = pcall(function()
                netOrig = hookfunction(net.FireServerConnection, function(self, name, kind, ...)
                    if next(netHandlers) ~= nil then
                        local args = table.pack(...)
                        for _, h in pairs(netHandlers) do
                            local okh, res = pcall(h, name, kind, args)
                            if okh and res == "drop" then return nil end
                        end
                        return netOrig(self, name, kind, table.unpack(args, 1, args.n))
                    end
                    return netOrig(self, name, kind, ...)
                end)
            end)
            if not ok or type(netOrig) ~= "function" then
                return false, "hook de rede falhou: " .. tostring(e)
            end
            netHooked = true
        end
        netHandlers[key] = fn
        return true
    end
    local function delNet(key) netHandlers[key] = nil end

    ------------------------------------------------------------------
    -- AZURE / TRAP: QTE, tentativas infinitas, boost, kick
    ------------------------------------------------------------------
    -- Plantas do Azure: mostra o raio de ataque (GroundBulb 30 / Vine 20), igual ao script novo
    local PL = { conn = nil, next = 0, tag = "VXAzurePlantRange" }
    function PL.radius(o)
        if o.Name == "GroundBulbModel" then return 30 end
        if string.find(o.Name, "Vine", 1, true) then return 20 end
        return nil
    end
    function PL.part(o)
        if o:IsA("BasePart") then return o end
        if o:IsA("Model") then
            return o.PrimaryPart or o:FindFirstChildWhichIsA("BasePart", true)
        end
        return nil
    end
    function PL.folder()
        local map = workspace:FindFirstChild("Map")
        return map and map:FindFirstChild("Ingame")
    end
    function PL.step()
        local now = os.clock()
        if now < PL.next then return end
        PL.next = now + 0.5
        local ing = PL.folder()
        if not ing then return end
        for _, o in ipairs(ing:GetChildren()) do
            local radius = PL.radius(o)
            local ad = o:FindFirstChild(PL.tag)
            if radius then
                local part = PL.part(o)
                if part then
                    if not ad then
                        ad = VXI("CylinderHandleAdornment")
                        ad.Name = PL.tag
                        ad.Color3 = Color3.fromRGB(255, 30, 30)
                        ad.Transparency = 0.75
                        ad.Height = 0.05
                        ad.AlwaysOnTop = true
                        ad.Parent = o
                    end
                    ad.Adornee = part
                    ad.Radius = radius
                    ad.CFrame = part.CFrame:ToObjectSpace(CFrame.new(part.Position) * CFrame.Angles(math.rad(90), 0, 0))
                end
            elseif ad then
                ad:Destroy()
            end
        end
    end
    function PL.clear()
        local ing = PL.folder()
        if not ing then return end
        for _, o in ipairs(ing:GetChildren()) do
            local ad = o:FindFirstChild(PL.tag)
            if ad then ad:Destroy() end
        end
    end

    local qteMod, qteOrig, qteWrapped
    local function qteInstall()
        if qteWrapped then return true end
        local ok, m = pcall(function()
            return require(RS.Assets.Killers.Azure.Config.cl_WorkaroundModules.cl_ConstructQTE)
        end)
        if not ok or type(m) ~= "table" or type(m.new) ~= "function" then return false end
        local orig = m.new
        local wrapper = function(a, b)
            local obj = orig(a, b)
            if obj then
                if on("JasInfinite") then
                    pcall(function() obj.FailedAttempts = -math.huge end)
                end
                if on("JasAutoTrap") and SV.S.jas_method == "Instance" then
                    task.spawn(function()
                        task.wait(0.12)
                        if on("JasAutoTrap") and SV.S.jas_method == "Instance"
                            and type(obj.AddProgress) == "function" then
                            pcall(obj.AddProgress, obj, 100)
                        end
                    end)
                end
            end
            return obj
        end
        m.new = wrapper
        qteMod, qteOrig, qteWrapped = m, orig, wrapper
        return true
    end
    local function qteRelease()
        if qteWrapped and not on("JasAutoTrap") and not on("JasInfinite") then
            pcall(function()
                if qteMod and qteMod.new == qteWrapped then qteMod.new = qteOrig end
            end)
            qteMod, qteOrig, qteWrapped = nil, nil, nil
        end
    end

    local vim
    local function getVIM()
        if vim then return vim end
        pcall(function() vim = game:GetService("VirtualInputManager") end)
        return vim
    end
    local isTouch = false
    pcall(function()
        local UIS = game:GetService("UserInputService")
        isTouch = UIS.TouchEnabled and not UIS.MouseEnabled
    end)

    local function getQTEUI()
        local pg = lp:FindFirstChild("PlayerGui")
        if not pg then return nil end
        for _, n in ipairs({ "TemporaryUI", "MainUI" }) do
            local f = pg:FindFirstChild(n)
            if f then
                local q = f:FindFirstChild("QTE")
                if q then return q end
            end
        end
        return pg:FindFirstChild("QTE")
    end

    local function clickQTE(q)
        local v = getVIM()
        if not v then return end
        local area = q:FindFirstChild("ClickArea", true)
        if not area then
            for _, d in ipairs(q:GetDescendants()) do
                if (d:IsA("ImageButton") or d:IsA("TextButton")) and d.Visible then area = d break end
            end
        end
        if not area and q:IsA("GuiObject") and q.Visible then area = q end
        if not area then return end
        local x = area.AbsolutePosition.X + area.AbsoluteSize.X / 2
        local y = area.AbsolutePosition.Y + area.AbsoluteSize.Y / 2
        if isTouch then
            v:SendTouchEvent(1, 0, x, y)
            task.wait(0.01)
            v:SendTouchEvent(1, 2, x, y)
        else
            v:SendMouseButtonEvent(x, y, 0, true, game, 1)
            task.wait(0.01)
            v:SendMouseButtonEvent(x, y, 0, false, game, 1)
        end
    end

    local qteConn, lastClick = nil, 0
    local function manualStep()
        if SV.S.jas_method ~= "Manual" then return end
        local q = getQTEUI()
        if not q or not q.Visible then return end
        local line = q:FindFirstChild("Line", true)
        if not line then return end
        local pos = line.Position.X.Scale
        for _, d in ipairs(q:GetDescendants()) do
            if d.Name:find("Zone") and d:IsA("GuiObject") and d.Visible then
                local lo = d.Position.X.Scale - d.Size.X.Scale / 2
                local hi = d.Position.X.Scale + d.Size.X.Scale / 2
                if pos >= lo and pos <= hi then
                    if os.clock() - lastClick >= 0.04 then
                        lastClick = os.clock()
                        task.spawn(function() pcall(clickQTE, q) end)
                    end
                    return
                end
            end
        end
    end

    -- handler unico do remote AzureUpdateMouse (boost + kick)
    local kickRoot, kickAt = nil, -math.huge
    local function azureNetHandler(name, kind, args)
        if name ~= lp.Name .. "AzureUpdateMouse" then return end
        local ch = lp.Character
        if not ch or ch.Name ~= "Azure" or typeof(args[1]) ~= "Vector3" then return end
        if on("JasLaunch") then
            local pct = tonumber(SV.S.jas_launch) or 0
            if pct > 0 then args[1] = args[1] * (1 + pct / 100) end
        end
        if on("AzureKick") then
            local r = ch:FindFirstChild("HumanoidRootPart")
            if r then
                r.Anchored = true
                kickRoot = r
                kickAt = tick()
                task.spawn(function()
                    task.wait(2)
                    if tick() - kickAt >= 1 and r.Parent then r.Anchored = false end
                end)
                args[1] = r.Position - Vector3.new(0, 7000, 0)
            end
        end
    end
    local function azureNetStart()
        return addNet("azure", azureNetHandler)
    end
    local function azureNetRelease()
        if not on("JasLaunch") and not on("AzureKick") then delNet("azure") end
    end

    ------------------------------------------------------------------
    -- NOSFERATU
    ------------------------------------------------------------------
    local hookGen, hookConn = 0, nil
    local nosSaved = {}   -- [recurso] = { {tbl, campo, antigo}, ... }

    local nosCache, nosCacheAt = nil, 0
    local function nosTargets()
        if nosCache and os.clock() - nosCacheAt < 5 then return nosCache end
        local list = {}
        pcall(function()
            local m = require(RS.Assets.Killers.Nosferatu.Config)
            if type(m) == "table" then list[#list + 1] = m end
        end)
        if type(getgc) == "function" then
            pcall(function()
                for _, v in pairs(getgc(true)) do
                    if type(v) == "table" then
                        if rawget(v, "AscentFlight") or rawget(v, "AscentBite") or rawget(v, "Spire") then
                            list[#list + 1] = v
                        else
                            local c = rawget(v, "Config")
                            if type(c) == "table" and (c.AscentFlight or c.Spire) then list[#list + 1] = c end
                        end
                    end
                end
            end)
        end
        nosCache, nosCacheAt = list, os.clock()
        return list
    end
    local function nosPatch(feature, apply)
        local saved = {}
        nosSaved[feature] = saved
        local seen = {}
        local count = 0
        for _, t in ipairs(nosTargets()) do
            if not seen[t] then
                seen[t] = true
                local function set(sub, field, value, default)
                    local tbl = sub and t[sub] or nil
                    if type(tbl) ~= "table" then return end
                    local old = tbl[field]
                    if old == nil then old = default end
                    saved[#saved + 1] = { tbl, field, old }
                    tbl[field] = value
                    count = count + 1
                end
                pcall(apply, set)
            end
        end
        return count
    end
    local function nosRestore(feature)
        local saved = nosSaved[feature]
        nosSaved[feature] = nil
        if not saved then return end
        for i = #saved, 1, -1 do
            local s = saved[i]
            pcall(function() s[1][s[2]] = s[3] end)
        end
    end
    local function nosFeature(feature, apply)
        return {
            start = function()
                if not charIs("Nosferatu") then SV.say("Va de Nosferatu para o efeito valer") end
                local n = nosPatch(feature, apply)
                if n == 0 then nosRestore(feature) return false, "config do Nosferatu nao encontrada" end
            end,
            stop = function() nosRestore(feature) end,
        }
    end

    local function nosFireLoop(qte, gen)
        task.spawn(function()
            while on("NosAutoHook") and gen == hookGen and qte and qte:IsDescendantOf(game) do
                local re = getRemote()
                if re and charIs("Nosferatu") and type(buffer) == "table" and buffer.fromstring then
                    pcall(function()
                        re:FireServer(lp.Name .. "NosHookQTE", { buffer.fromstring("\1\1") })
                    end)
                end
                task.wait(tonumber(SV.S.nos_hookcd) or 0.3)
            end
        end)
    end

    ------------------------------------------------------------------
    -- NOLI
    ------------------------------------------------------------------
    local NOLI_BIND = "VisionXSV_NoliRush"
    local N = {
        bound = false, active = false, dashed = false, turned = false, charging = false,
        startT = 0, dir = nil, steer = nil, path = {}, idx = 1, goal = nil,
        lastPath = 0, busy = false, origWS = nil,
    }
    local noliRay = RaycastParams.new()
    noliRay.FilterType = Enum.RaycastFilterType.Exclude
    noliRay.IgnoreWater = true

    local function noliTurnRate(t)
        local p = math.clamp((1.5 - t) / 1.5, 0, 1)
        local q = 1 - math.cos(p * math.pi / 2)
        return 1 * (6.6 * q + 1)
    end

    local function noliShortestTurn(cur, want, dt, rate)
        if not rate or rate <= 0 then return cur end
        if not want then return cur end
        local wx, wz = want.X, want.Z
        if wx ~= wx or wz ~= wz then return cur end
        local wm = math.sqrt(wx * wx + wz * wz)
        if wm < 1e-3 then return cur end
        wx, wz = wx / wm, wz / wm
        if not cur or cur.Magnitude < 1e-3 then return Vector3.new(wx, 0, wz) end
        local cx, cz = cur.X, cur.Z
        if cx ~= cx or cz ~= cz then return Vector3.new(wx, 0, wz) end
        local cm = math.sqrt(cx * cx + cz * cz)
        if cm < 1e-3 then return Vector3.new(wx, 0, wz) end
        cx, cz = cx / cm, cz / cm
        local dot = math.clamp(cx * wx + cz * wz, -1, 1)
        local ang = math.acos(dot)
        local step = math.min(rate * dt, 0.5)
        local maxAng = 2 * math.asin(math.clamp(step / 2, 0, 1))
        if ang <= maxAng then return Vector3.new(wx, 0, wz) end
        local cross = cz * wx - cx * wz
        local sign = (cross < -1e-5) and -1 or 1
        local a = maxAng * sign
        local ca, sa = math.cos(a), math.sin(a)
        return Vector3.new(cx * ca + cz * sa, 0, -cx * sa + cz * ca)
    end

    local function closestSurvivor(maxDist)
        local root = myRoot()
        local folder = survivorsFolder()
        if not root or not folder then return nil end
        local best, bd = nil, maxDist or math.huge
        for _, m in ipairs(folder:GetChildren()) do
            local r = m:FindFirstChild("HumanoidRootPart")
            local h = m:FindFirstChildOfClass("Humanoid")
            if r and h and h.Health > 0 then
                local d = (r.Position - root.Position).Magnitude
                if d < bd then bd, best = d, m end
            end
        end
        return best
    end

    local function noliHasLOS(rootPart, myCh, target, point)
        local p = RaycastParams.new()
        p.FilterType = Enum.RaycastFilterType.Exclude
        p.FilterDescendantsInstances = { myCh, target }
        p.IgnoreWater = true
        local origin = rootPart.Position + Vector3.new(0, 1.5, 0)
        return WS:Raycast(origin, point - origin, p) == nil
    end

    local function noliClearPath()
        N.path = {}
        N.idx = 1
        N.goal = nil
        N.lastPath = 0
    end

    local function noliRequestPath(rootPart, goal)
        if N.busy then return end
        local now = os.clock()
        local far = N.goal and (Vector2.new(goal.X - N.goal.X, goal.Z - N.goal.Z).Magnitude > 8)
        if not far and (now - N.lastPath) < 0.4 then return end
        N.busy = true
        task.spawn(function()
            local ok = pcall(function()
                local path = PathfindingService:CreatePath({
                    AgentRadius = 2, AgentHeight = 5, AgentCanJump = false, WaypointSpacing = 3,
                })
                path:ComputeAsync(rootPart.Position, goal)
                if path.Status == Enum.PathStatus.Success then
                    local wps = path:GetWaypoints()
                    if #wps > 0 then
                        local first = 1
                        for i = 1, #wps do
                            local p = wps[i].Position
                            local d = Vector2.new(p.X - rootPart.Position.X, p.Z - rootPart.Position.Z).Magnitude
                            if d > 4 then first = i break end
                        end
                        N.path = wps
                        N.idx = math.min(first, #wps)
                        N.goal = wps[#wps].Position
                    end
                else
                    noliClearPath()
                end
            end)
            if not ok then noliClearPath() end
            N.lastPath = os.clock()
            N.busy = false
        end)
    end

    local function noliDirect(rootPart, pos)
        local v = Vector3.new(pos.X - rootPart.Position.X, 0, pos.Z - rootPart.Position.Z)
        if v.Magnitude < 0.5 then return nil end
        return v.Unit
    end

    local function noliSteer(rootPart, myCh, target)
        local tRoot = target and target:FindFirstChild("HumanoidRootPart")
        if not tRoot then return nil end
        local tp = tRoot.Position
        local mp = rootPart.Position
        local flat = Vector2.new(tp.X - mp.X, tp.Z - mp.Z).Magnitude
        if flat <= 22 or noliHasLOS(rootPart, myCh, target, tp + Vector3.new(0, 1.5, 0)) then
            noliClearPath()
            return noliDirect(rootPart, tp)
        end
        noliRequestPath(rootPart, tp)
        local wps = N.path
        if not wps or #wps == 0 then return noliDirect(rootPart, tp) end
        local mx, mz = mp.X, mp.Z
        while N.idx < #wps do
            local w = wps[N.idx].Position
            if math.sqrt((w.X - mx) ^ 2 + (w.Z - mz) ^ 2) < 5 then N.idx = N.idx + 1 else break end
        end
        local start = N.idx
        local cx, cz = mx, mz
        local remain = 14
        local px, pz
        for i = start, #wps do
            local w = wps[i].Position
            local seg = math.sqrt((w.X - cx) ^ 2 + (w.Z - cz) ^ 2)
            if seg >= remain then
                local f = remain / seg
                px = cx + (w.X - cx) * f
                pz = cz + (w.Z - cz) * f
                break
            end
            remain = remain - seg
            cx, cz = w.X, w.Z
        end
        if px == nil then return noliDirect(rootPart, wps[#wps].Position) end
        local aim = Vector3.new(px, mp.Y + 1.5, pz)
        if not noliHasLOS(rootPart, myCh, target, aim) then
            local w = wps[start]
            if not w then return noliDirect(rootPart, tp) end
            local v = Vector3.new(w.Position.X - mx, 0, w.Position.Z - mz)
            if v.Magnitude < 0.5 then return nil end
            return v.Unit
        end
        local v = Vector3.new(px - mx, 0, pz - mz)
        if v.Magnitude < 0.5 then return nil end
        return v.Unit
    end

    local function noliReset()
        if N.active then
            N.active = false
            local ch = lp.Character
            local hum = ch and ch:FindFirstChildOfClass("Humanoid")
            if hum then
                hum.WalkSpeed = N.origWS or 16
                hum.AutoRotate = true
                pcall(function() hum:Move(Vector3.new(0, 0, 0)) end)
            end
        end
        N.origWS = nil
        N.path, N.idx, N.goal = {}, 1, nil
        N.dir, N.steer = nil, nil
        N.startT = 0
        N.dashed, N.turned, N.charging = false, false, false
    end

    local ANG_EPS = math.rad(0.25)
    local function noliRender(dt)
        dt = dt or (1 / 60)
        local ch = lp.Character
        if not ch or ch.Name ~= "Noli" then
            if N.charging or N.dashed then noliReset() end
            return
        end
        local hum = ch:FindFirstChildOfClass("Humanoid")
        local root = ch:FindFirstChild("HumanoidRootPart")
        if not hum or not root or hum.Health <= 0 then
            if N.charging or N.dashed then noliReset() end
            return
        end
        local state = ch:GetAttribute("VoidRushState")
        if state ~= "Charging" and state ~= "Dashing" then
            if N.charging or N.dashed then noliReset() end
            return
        end
        local cam = WS.CurrentCamera
        if not cam then return end
        local autoT = on("NoliAutoTarget")
        local rushC = on("NoliRush")
        local anti = on("NoliAntiCrash")
        local speed = tonumber(SV.S.nol_speed) or 60
        local strength = math.clamp((tonumber(SV.S.nol_strength) or 100) / 100, 0, 1)
        local target = autoT and closestSurvivor(200) or nil

        local function camDir()
            local lv = cam.CFrame.LookVector
            local f = Vector3.new(lv.X, 0, lv.Z)
            return f.Magnitude > 1e-3 and f.Unit or nil
        end
        local function angleTo(d)
            local lv = root.CFrame.LookVector
            local f = Vector3.new(lv.X, 0, lv.Z)
            if f.Magnitude < 1e-3 then return math.pi end
            return math.acos(math.clamp(f.Unit:Dot(d), -1, 1))
        end
        local function lockCam(d)
            Combat.cameraHold = os.clock()
            local lv = cam.CFrame.LookVector
            local dot = math.clamp(lv.X * d.X + lv.Z * d.Z, -1, 1)
            if math.acos(dot) > ANG_EPS then
                cam.CFrame = CFrame.lookAt(cam.CFrame.Position, cam.CFrame.Position + d)
            end
        end

        if state == "Charging" then
            if not N.charging then
                N.charging = true
                N.dashed = false
                N.turned = false
                N.dir, N.steer = nil, nil
                noliClearPath()
            end
            if autoT then
                local d = noliSteer(root, ch, target)
                if d then
                    N.steer = noliShortestTurn(N.steer, d, dt, 8)
                    if N.steer then
                        lockCam(N.steer)
                        hum:Move(N.steer)
                    end
                end
            end
        else -- Dashing
            Combat.charHold = os.clock()
            if not N.dashed then
                N.dashed = true
                N.active = true
                N.origWS = hum.WalkSpeed
                hum.AutoRotate = false
                if rushC then hum.WalkSpeed = speed end
                N.startT = os.clock()
                local lv = root.CFrame.LookVector
                local f = Vector3.new(lv.X, 0, lv.Z)
                N.dir = f.Magnitude > 1e-3 and f.Unit or nil
            end
            local want
            if autoT then want = noliSteer(root, ch, target) end
            if not want and rushC then want = camDir() end
            if not N.turned then
                N.turned = true
                if not want and autoT and target then
                    local tr = target:FindFirstChild("HumanoidRootPart")
                    if tr then want = noliDirect(root, tr.Position) end
                end
                if want then N.dir = want end
            elseif want then
                local elapsed = N.startT > 0 and (os.clock() - N.startT) or 0
                local rate
                if autoT then rate = math.max(noliTurnRate(elapsed), 4) else rate = 8 * strength end
                N.dir = noliShortestTurn(N.dir, want, dt, rate)
            end
            local d = N.dir
            if d and d.Magnitude > 0 then
                if angleTo(d) > ANG_EPS then
                    root.CFrame = CFrame.new(root.Position, root.Position + d)
                end
                local push = anti or autoT
                if push and autoT and not anti then
                    noliRay.FilterDescendantsInstances = { ch }
                    local len = math.max(3, speed * math.min(dt, 0.05) + 1.5)
                    if WS:Raycast(root.Position, d * len, noliRay) then push = false end
                end
                if push then
                    local vel = Vector3.new(d.X * speed, root.AssemblyLinearVelocity.Y, d.Z * speed)
                    root.AssemblyLinearVelocity = vel
                    for _, c in ipairs(root:GetChildren()) do
                        if c:IsA("BodyVelocity") then
                            c.Velocity = vel
                        elseif c:IsA("LinearVelocity") then
                            c.VectorVelocity = vel
                        end
                    end
                end
                if rushC or autoT then hum:Move(d) end
                if autoT then lockCam(d) end
            end
        end
    end

    local function noliRefresh()
        local need = on("NoliRush") or on("NoliAutoTarget")
        if need and not N.bound then
            local ok = pcall(function()
                VXBind(RunService, NOLI_BIND, Enum.RenderPriority.Camera.Value + 2, function(dt)
                    local okr, e = pcall(noliRender, dt)
                    if not okr then SV.err("Noli", e) end
                end)
            end)
            if not ok then return false end
            N.bound = true
        elseif not need and N.bound then
            pcall(function() RunService:UnbindFromRenderStep(NOLI_BIND) end)
            N.bound = false
            noliReset()
        end
        return true
    end

    local function noliStopCurrent()
        local ch = lp.Character
        if not ch or ch.Name ~= "Noli" then return end
        local net = netLib()
        if not net or type(net.FireServerConnection) ~= "function" then return end
        local st = ch:GetAttribute("VoidRushState")
        if st == "Charging" then
            net:FireServerConnection(lp.Name .. "VoidRushCancel", "REMOTE_EVENT")
        elseif st == "Dashing" then
            local held
            pcall(function()
                local A = require(RS.Modules.Gameplay.Actors)
                local a = A.CurrentActors and A.CurrentActors[lp]
                held = a and a.HeldAbilities and a.HeldAbilities.VoidRush
            end)
            net:FireServerConnection(lp.Name .. "VoidRushCollision", "REMOTE_EVENT", held)
        end
    end

    local novaConn, novaSeen = nil, {}
    local novaLast = 0

    ------------------------------------------------------------------
    -- C00LKIDD
    ------------------------------------------------------------------
    local coolHooked, coolOrig = false, nil
    local controlConn, speedConn, speedLatch = nil, nil, false

    ------------------------------------------------------------------
    -- SLASHER
    ------------------------------------------------------------------
    local slaHooked, slaOrig, slaBehavior = false, nil, nil
    local slaOriginals = setmetatable({}, { __mode = "k" })

    ------------------------------------------------------------------
    -- registro
    ------------------------------------------------------------------
    SV.register({
        S = {
            jas_method = "Instance",
            jas_launch = 50,
            nos_hookcd = 0.3,
            m1v_mat = "ForceField",
            m1v_trans = 0.7,
            nol_speed = 60,
            nol_strength = 100,
            cool_speed = 90,
            sla_mult = 2.1,
        },
        F = {
            JasAutoTrap = {
                start = function()
                    local ok = qteInstall()
                    if SV.S.jas_method == "Instance" and not ok then
                        return false, "modulo do QTE nao encontrado"
                    end
                    if SV.S.jas_method == "Manual" and not getVIM() then
                        qteRelease()
                        return false, "sem VirtualInputManager"
                    end
                    qteConn = VXC(RunService.Heartbeat, function()
                        local okm, e = pcall(manualStep)
                        if not okm then SV.err("JasAutoTrap", e) end
                    end)
                end,
                stop = function()
                    disc(qteConn) qteConn = nil
                    qteRelease()
                end,
            },
            JasInfinite = {
                start = function()
                    if not qteInstall() then return false, "modulo do QTE nao encontrado" end
                end,
                stop = function() qteRelease() end,
            },
            JasLaunch = {
                start = function() return azureNetStart() end,
                stop = function() azureNetRelease() end,
            },
            AzureKick = {
                start = function()
                    if not charIs("Azure") then SV.say("Efeito so vale jogando de Azure") end
                    return azureNetStart()
                end,
                stop = function()
                    azureNetRelease()
                    if kickRoot and kickRoot.Parent and kickRoot.Anchored then
                        pcall(function() kickRoot.Anchored = false end)
                    end
                    kickRoot = nil
                end,
            },
            AzurePlants = {
                start = function()
                    PL.next = 0
                    PL.conn = VXC(RunService.Heartbeat, function()
                        local okp, e = pcall(PL.step)
                        if not okp then SV.err("AzurePlants", e) end
                    end)
                end,
                stop = function()
                    if PL.conn then pcall(function() PL.conn:Disconnect() end) PL.conn = nil end
                    PL.clear()
                end,
            },

            NosAutoHook = {
                start = function()
                    if type(buffer) ~= "table" or not buffer.fromstring then return false, "executor sem buffer" end
                    hookGen = hookGen + 1
                    local gen = hookGen
                    task.spawn(function()
                        local pg = lp:FindFirstChild("PlayerGui") or lp:WaitForChild("PlayerGui", 5)
                        local tmp = pg and (pg:FindFirstChild("TemporaryUI") or pg:WaitForChild("TemporaryUI", 5))
                        if not tmp or gen ~= hookGen or not on("NosAutoHook") then return end
                        local q = tmp:FindFirstChild("QTE")
                        if q and q:IsA("Frame") then nosFireLoop(q, gen) end
                        hookConn = VXC(tmp.ChildAdded, function(c)
                            if c.Name == "QTE" then
                                task.wait(1)
                                if gen == hookGen and on("NosAutoHook") then nosFireLoop(c, gen) end
                            end
                        end)
                    end)
                end,
                stop = function()
                    hookGen = hookGen + 1
                    disc(hookConn) hookConn = nil
                end,
            },
            NosFly = nosFeature("NosFly", function(set)
                set("AscentFlight", "Duration", 999999, 10)
            end),
            NosDive = nosFeature("NosDive", function(set)
                set("AscentBite", "TurnSpeed", 999999, 4)
                set("Ascent", "CanTurn", true, false)
            end),
            NosCata = nosFeature("NosCata", function(set)
                set("Spire", "TurnControl", 999999, 10)
            end),
            SixInfPursuit = {
                start = function()
                    return addNet("six_pursuit", function(name, kind, args)
                        if name == lp.Name .. "666Crashed" and charIs("Sixer") then
                            local a = args[1]
                            if a == "Landed" or a == "Slide" or a == "Crashed" then return "drop" end
                        end
                    end)
                end,
                stop = function()
                    delNet("six_pursuit")
                    -- ao desligar, termina o Pursuit (igual ao script de referencia)
                    local ch = lp.Character
                    if ch and ch.Name == "Sixer" and ch:GetAttribute("PursuitState") ~= nil then
                        pcall(function()
                            local net = netLib()
                            if net and type(net.FireServerConnection) == "function" then
                                net:FireServerConnection(lp.Name .. "666Crashed", "REMOTE_EVENT", "Slide")
                            end
                        end)
                    end
                end,
            },
            M1Visualizer = {
                start = function()
                    SV.M1V = SV.M1V or {}
                    local m = SV.M1V
                    if m.conn then m.conn:Disconnect() m.conn = nil end
                    if m.part then m.part:Destroy() m.part = nil end
                    local p = VXI("Part")
                    p.Name = "VisionXM1Hitbox"
                    p.Anchored = true
                    p.CanCollide = false
                    p.CanQuery = false
                    p.CanTouch = false
                    p.CastShadow = false
                    p.Color = Color3.fromRGB(255, 60, 60)
                    p.Transparency = 1
                    p.Size = Vector3.new(5, 7, 8)
                    p.Parent = workspace
                    m.part = p
                    local SIZES = { c00lkidd = Vector3.new(5, 7, 5.5) }
                    local ZOFF = { Noli = -1.7, Slasher = -2.1, c00lkidd = -0.3, ["1x1x1x1"] = -2,
                        JohnDoe = -2.5, Sixer = 0, Nosferatu = -2 }
                    m.conn = VXC(game:GetService("RunService").RenderStepped, function()
                        local ch = lp.Character
                        local hum = ch and ch:FindFirstChildOfClass("Humanoid")
                        local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
                        local kf = workspace:FindFirstChild("Players")
                        kf = kf and kf:FindFirstChild("Killers")
                        if not (hrp and hum and hum.Health > 0 and kf and ch.Parent == kf) then
                            if p.Transparency ~= 1 then p.Transparency = 1 end
                            return
                        end
                        p.Size = SIZES[ch.Name] or Vector3.new(5, 7, 8)
                        p.CFrame = hrp.CFrame * CFrame.new(0, 0, ZOFF[ch.Name] or 0)
                        p.Transparency = tonumber(SV.S.m1v_trans) or 0.7
                        local okM, mat = pcall(function() return Enum.Material[SV.S.m1v_mat or "ForceField"] end)
                        p.Material = okM and mat or Enum.Material.ForceField
                    end)
                    return true
                end,
                stop = function()
                    local m = SV.M1V
                    if m then
                        if m.conn then m.conn:Disconnect() m.conn = nil end
                        if m.part then m.part:Destroy() m.part = nil end
                    end
                end,
            },
            NosInfDive = {
                start = function()
                    return addNet("nos_dive", function(name)
                        if name == lp.Name .. "NosAirDiveLand" and charIs("Nosferatu") then
                            return "drop"
                        end
                    end)
                end,
                stop = function() delNet("nos_dive") end,
            },

            NoliRush = {
                start = function() return noliRefresh() end,
                stop = function() noliRefresh() end,
            },
            NoliAutoTarget = {
                start = function() return noliRefresh() end,
                stop = function() noliRefresh() end,
            },
            NoliAntiCrash = {
                start = function()
                    return addNet("noli_anticrash", function(name, kind, args)
                        if on("NoliAntiCrash") and name == lp.Name .. "VoidRushCollision"
                            and kind == "REMOTE_EVENT" and args[1] ~= nil then
                            return "drop"
                        end
                    end)
                end,
                stop = function()
                    delNet("noli_anticrash")
                    pcall(noliStopCurrent)
                end,
            },
            NoliNova = {
                start = function()
                    local okp, proj = pcall(function()
                        return require(RS.Systems.Player.Game.ProjectileReplication)
                    end)
                    if not okp or type(proj) ~= "table" then return false, "ProjectileReplication nao encontrado" end
                    if not getRemote() then return false, "remote de habilidades nao encontrado" end
                    novaSeen = {}
                    novaConn = VXC(RunService.Heartbeat, function()
                        local list = proj.Projectiles
                        if type(list) ~= "table" then return end
                        for id in pairs(novaSeen) do
                            if not list[id] then novaSeen[id] = nil end
                        end
                        local folder = survivorsFolder()
                        if not folder then return end
                        for id, p in pairs(list) do
                            if (p.Running ~= false or p.State == "Running") and not novaSeen[id] then
                                local pos
                                if p.Model and p.Model.Parent then
                                    pos = p.Model:GetPivot().Position
                                elseif typeof(p.PreviousCFrame) == "CFrame" then
                                    pos = p.PreviousCFrame.Position
                                elseif typeof(p.CFrame) == "CFrame" then
                                    pos = p.CFrame.Position
                                end
                                if pos then
                                    local isNova = false
                                    local function chk(s)
                                        s = string.lower(s)
                                        return string.find(s, "nova") or string.find(s, "star") or string.find(s, "void")
                                    end
                                    if p.Model then
                                        isNova = chk(p.Model.Name) ~= nil
                                    else
                                        for _, v in pairs(p) do
                                            if type(v) == "string" and chk(v) then isNova = true break end
                                        end
                                    end
                                    if isNova then
                                        for _, m in ipairs(folder:GetChildren()) do
                                            local r = m:FindFirstChild("HumanoidRootPart") or m.PrimaryPart
                                            if r and (pos - r.Position).Magnitude <= 10 then
                                                if os.clock() - novaLast > 0.1 then
                                                    novaSeen[id] = true
                                                    novaLast = os.clock()
                                                    fireAbility("Nova")
                                                end
                                                break
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end)
                end,
                stop = function()
                    disc(novaConn) novaConn = nil
                    novaSeen = {}
                end,
            },

            CoolAntiCol = {
                start = function()
                    if type(hookmetamethod) ~= "function" or type(getnamecallmethod) ~= "function" then
                        return false, "executor sem hookmetamethod"
                    end
                    if not coolHooked then
                        local ok, e = pcall(function()
                            local fn = function(self, ...)
                                local method = getnamecallmethod()
                                if method == "FireServer" and on("CoolAntiCol") and typeof(self) == "Instance"
                                    and self.ClassName == "RemoteEvent" then
                                    local a1 = ...
                                    if type(a1) == "string" and string.find(a1, "C00lkiddCollision") then
                                        return
                                    end
                                end
                                return coolOrig(self, ...)
                            end
                            coolOrig = hookmetamethod(game, "__namecall", newcclosure and newcclosure(fn) or fn)
                        end)
                        if not ok or type(coolOrig) ~= "function" then
                            return false, "hook namecall falhou"
                        end
                        coolHooked = true
                    end
                end,
                stop = function() end,   -- o hook so repassa quando o recurso esta desligado
            },
            CoolControl = {
                start = function()
                    controlConn = VXC(RunService.Stepped, function()
                        local ch = lp.Character
                        local r = ch and ch:FindFirstChild("HumanoidRootPart")
                        if not r then return end
                        local lv = r:FindFirstChildWhichIsA("LinearVelocity")
                        local cam = WS.CurrentCamera
                        if lv and cam then
                            local look = cam.CFrame.LookVector
                            pcall(function() lv.LineDirection = look end)
                            local flat = Vector3.new(look.X, 0, look.Z)
                            if flat.Magnitude > 0 then
                                r.CFrame = CFrame.lookAt(r.Position, r.Position + flat.Unit)
                            end
                        end
                    end)
                end,
                stop = function() disc(controlConn) controlConn = nil end,
            },
            CoolSpeed = {
                start = function()
                    speedLatch = false
                    speedConn = VXC(RunService.Stepped, function()
                        local ch = lp.Character
                        if not ch or ch.Name ~= "c00lkidd" then return end
                        local r = ch:FindFirstChild("HumanoidRootPart")
                        if not r then return end
                        local lv = r:FindFirstChildWhichIsA("LinearVelocity")
                        if lv and lv:IsDescendantOf(ch) and not speedLatch then
                            speedLatch = true
                            task.delay(1.34, function()
                                pcall(function() lv:Destroy() end)
                                speedLatch = false
                            end)
                        end
                        if speedLatch and lv then
                            pcall(function() lv.LineVelocity = tonumber(SV.S.cool_speed) or 90 end)
                        end
                    end)
                end,
                stop = function()
                    disc(speedConn) speedConn = nil
                    speedLatch = false
                end,
            },

            SlaPace = {
                start = function()
                    if type(hookfunction) ~= "function" then return false, "executor sem hookfunction" end
                    if not slaHooked then
                        local ok, beh = pcall(function()
                            return require(RS.Assets.Killers.Slasher.Behavior)
                        end)
                        if not ok or type(beh) ~= "table" then return false, "Behavior do Slasher nao encontrado" end
                        local ab = beh.Abilities and beh.Abilities.RagingPace
                        if type(ab) ~= "table" or type(ab.Callback) ~= "function" then
                            return false, "habilidade RagingPace nao encontrada"
                        end
                        slaBehavior = beh
                        local okh = pcall(function()
                            slaOrig = hookfunction(ab.Callback, function(actor, ...)
                                local cfg = type(actor) == "table" and actor.Config
                                if type(cfg) == "table" and cfg.Speed then
                                    if slaOriginals[cfg] == nil then slaOriginals[cfg] = cfg.EnragedSpeed or false end
                                    if on("SlaPace") then
                                        cfg.EnragedSpeed = cfg.Speed * (tonumber(SV.S.sla_mult) or 2.1)
                                    elseif slaOriginals[cfg] then
                                        cfg.EnragedSpeed = slaOriginals[cfg]
                                    end
                                end
                                return slaOrig(actor, ...)
                            end)
                        end)
                        if not okh or type(slaOrig) ~= "function" then return false, "hook do RagingPace falhou" end
                        slaHooked = true
                    end
                end,
                stop = function()
                    -- o hook so repassa; restaura o valor ja alterado
                    for cfg, orig in pairs(slaOriginals) do
                        if orig then pcall(function() cfg.EnragedSpeed = orig end) end
                    end
                end,
            },
        },

        spec = {
            tab = "Personagens",
            cards = {
                { title = "Jason / Trap", col = 1, open = true, items = {
                    { t = "feature", key = "JasAutoTrap", label = "Auto minigame da trap", desc = "Completa o QTE sozinho" },
                    { t = "cycle", key = "jas_method", label = "Metodo do QTE", options = { "Instance", "Manual" } },
                    { t = "feature", key = "JasInfinite", label = "Tentativas infinitas", desc = "Nunca falha no QTE" },
                    { t = "feature", key = "JasLaunch", label = "Boost de lancamento", desc = "Aumenta a velocidade do tiro" },
                    { t = "slider", key = "jas_launch", label = "Boost", min = 0, max = 200, step = 5, suffix = "%" },
                } },
                { title = "Azure", col = 2, open = true, items = {
                    { t = "caption", text = "ARRISCADO" },
                    { t = "feature", key = "AzureKick", label = "Azure Kick (rage)", desc = "Quebra o personagem agarrado" },
                    { t = "feature", key = "AzurePlants", label = "Range das plantas", desc = "Raio de ataque: Bulb 30 / Vine 20" },
                } },
                { title = "Nosferatu", col = 1, items = {
                    { t = "feature", key = "NosAutoHook", label = "Auto minigame do Hook", desc = "Responde o QTE do gancho" },
                    { t = "slider", key = "nos_hookcd", label = "Intervalo do minigame", min = 0.1, max = 1, step = 0.05, suffix = "s" },
                    { t = "feature", key = "NosFly", label = "Voo ilimitado", desc = "Duracao do voo enorme" },
                    { t = "feature", key = "NosDive", label = "Controle do mergulho", desc = "Vira livre no mergulho" },
                    { t = "feature", key = "NosCata", label = "Controle do Cataclysm", desc = "Vira livre na Spire" },
                    { t = "feature", key = "NosInfDive", label = "Trilha infinita do dive", desc = "Hitbox do mergulho fica ativa" },
                } },
                { title = "Sixer", col = 2, items = {
                    { t = "feature", key = "SixInfPursuit", label = "Trilha infinita do Pursuit", desc = "Demonic Pursuit ativo ate acertar" },
                } },
                { title = "Visuals", col = 1, items = {
                    { t = "feature", key = "M1Visualizer", label = "Visualizador do M1", desc = "Mostra a hitbox do seu M1" },
                    { t = "cycle", key = "m1v_mat", label = "Material", options = { "ForceField", "Neon", "Plastic", "Glass", "SmoothPlastic" } },
                    { t = "slider", key = "m1v_trans", label = "Transparencia", min = 0.1, max = 1, step = 0.05 },
                } },
                { title = "Noli", col = 2, items = {
                    { t = "feature", key = "NoliRush", label = "Controle do Rush", desc = "Guia o Void Rush pela camera" },
                    { t = "feature", key = "NoliAntiCrash", label = "Anti Crash do Rush", desc = "Nao para ao bater" },
                    { t = "feature", key = "NoliAutoTarget", label = "Auto alvo do Rush", desc = "Persegue o survivor mais perto" },
                    { t = "slider", key = "nol_speed", label = "Velocidade do dash", min = 50, max = 200, step = 5 },
                    { t = "slider", key = "nol_strength", label = "Forca do controle", min = 0, max = 100, step = 5, suffix = "%" },
                    { t = "feature", key = "NoliNova", label = "Auto detonar Nova", desc = "Explode a Nova perto de alguem" },
                } },
                { title = "c00lkidd", col = 1, items = {
                    { t = "caption", text = "ARRISCADO" },
                    { t = "feature", key = "CoolAntiCol", label = "Anti colisao (rage)", desc = "Bloqueia a colisao do dash" },
                    { t = "feature", key = "CoolControl", label = "Controle dash (rage)", desc = "Dash segue a camera" },
                    { t = "feature", key = "CoolSpeed", label = "Velocidade custom", desc = "Muda a velocidade do dash" },
                    { t = "slider", key = "cool_speed", label = "Velocidade do dash", min = 30, max = 150, step = 5 },
                } },
                { title = "Slasher", col = 2, items = {
                    { t = "feature", key = "SlaPace", label = "Raging Pace veloz", desc = "Multiplica a velocidade" },
                    { t = "slider", key = "sla_mult", label = "Multiplicador", min = 1, max = 3, step = 0.1, suffix = "x" },
                } },
            },
        },

        diagnose = function()
            local ch = lp.Character
            return string.format("Personagens: char=%s rede=%s qte=%s namecall=%s noli=%s",
                tostring(ch and ch.Name or "nenhum"), tostring(netHooked), tostring(qteWrapped ~= nil),
                tostring(coolHooked), tostring(N.bound))
        end,
    })
end

Killer.__names[#Killer.__names + 1] = "Stalker"
Killer.__mods[#Killer.__mods + 1] = function(SV)
    -- Logica de mira/mutilation baseada no script Stalker-features (autor: lzzsnzl)
    local lp = Players.LocalPlayer
    local RS = game:GetService("ReplicatedStorage")
    local RunService = game:GetService("RunService")
    local Lighting = game:GetService("Lighting")
    local Tags = game:GetService("CollectionService")
    local FLAT = Vector3.new(1, 0, 1)

    local function load(...)
        local cur = RS
        for _, n in ipairs({ ... }) do cur = cur and cur:FindFirstChild(n) end
        if not cur then return nil end
        local ok, m = pcall(require, cur)
        return ok and type(m) == "table" and m or nil
    end
    local function folder(name)
        local p = workspace:FindFirstChild("Players")
        return p and p:FindFirstChild(name)
    end

    local actors, actor, actorAt = nil, nil, 0
    local function stalker()
        if os.clock() - actorAt < 0.15 then return actor end
        actorAt, actor = os.clock(), nil
        actors = actors or load("Modules", "Gameplay", "Actors")
        for _, a in pairs(actors and actors.CurrentActors or {}) do
            if type(a) == "table" and a.ActorName == "Stalker" and not a.IsDestroyed
                and (a.Player == lp or a.Rig == lp.Character) then
                actor = a
            end
        end
        return actor
    end
    local function cfg(a, name) return (a.Config and a.Config[name]) or {} end
    local function range(a, base, key, fallback)
        if a.State and a.State.StopNightfall ~= nil then
            return base * (cfg(a, "Nightfall")[key] or fallback)
        end
        return base
    end
    local function myRoot()
        local c = lp.Character
        return c and c:FindFirstChild("HumanoidRootPart")
    end

    local ray = RaycastParams.new()
    ray.FilterType = Enum.RaycastFilterType.Exclude
    ray.RespectCanCollide = true
    local function cast(from, dir)
        ray.FilterDescendantsInstances = { workspace:FindFirstChild("Players") }
        return workspace:Raycast(from, dir, ray)
    end
    local function clear(from, to)
        return cast(from, to - from) == nil
    end

    local function ping()
        local ok, v = pcall(function() return lp:GetNetworkPing() end)
        return ok and math.clamp(v, 0, 0.3) or 0.08
    end

    ------------------------------------------------------------ rastreio de movimento
    -- guarda as ultimas posicoes de cada sobrevivente para calcular a velocidade real
    local RING = 24
    local track = setmetatable({}, { __mode = "k" })
    local function sample()
        local now = os.clock()
        local sf = folder("Survivors")
        for _, m in ipairs(sf and sf:GetChildren() or {}) do
            local r = m:FindFirstChild("HumanoidRootPart")
            if r then
                local t = track[r]
                if not t then t = { ts = {}, ps = {}, i = 0, n = 0 } track[r] = t end
                t.i = t.i % RING + 1
                t.ts[t.i], t.ps[t.i] = now, r.Position
                t.n = math.min(t.n + 1, RING)
            end
        end
    end
    local trackConn = VXC(RunService.Heartbeat, sample)
    VXSession.cleaners[#VXSession.cleaners + 1] = function()
        if trackConn then trackConn:Disconnect() trackConn = nil end
    end

    -- velocidade media dentro de uma janela (segundos)
    local function velocity(r, window)
        local t = track[r]
        if not t or t.n < 3 then return r.AssemblyLinearVelocity end
        local ni = t.i
        local tn, pn = t.ts[ni], t.ps[ni]
        if os.clock() - tn > 0.25 then return r.AssemblyLinearVelocity end
        local idx, to, po = ni, tn, pn
        for _ = 1, t.n - 1 do
            idx = (idx - 2) % RING + 1
            local ts = t.ts[idx]
            if ts == nil or tn - ts > window then break end
            to, po = ts, t.ps[idx]
        end
        local dt = tn - to
        if dt < 0.04 then return r.AssemblyLinearVelocity end
        return (pn - po) / dt
    end

    -- onde o sobrevivente vai estar daqui a t segundos
    local function predict(root, t)
        local scale = SV.S.stk_lead or 1
        local vel, vshort = velocity(root, 0.2), velocity(root, 0.08)
        local h = vel * FLAT
        if h.Magnitude > 110 then h = Vector3.zero end
        local h2 = vshort * FLAT
        if h.Magnitude > 4 then
            if h2.Magnitude < 2 then
                scale = scale * 0.25 -- acabou de parar
            elseif h.Unit:Dot(h2.Unit) < 0.6 then
                scale = scale * 0.5 -- esta virando
            end
        end
        local pos = root.Position + h * t * scale
        local hum = root.Parent and root.Parent:FindFirstChildOfClass("Humanoid")
        if hum and hum.FloorMaterial == Enum.Material.Air then
            local vy = math.clamp(vel.Y, -120, 120)
            local dy = math.clamp(vy * t - 0.5 * workspace.Gravity * t * t, -40, 25)
            local top = root.Position + Vector3.new(0, 1, 0)
            if dy < 0 then
                local hit = cast(top, Vector3.new(0, dy - 2.5, 0))
                if hit then dy = math.max(dy, hit.Position.Y + 2.5 - root.Position.Y) end
            end
            pos = pos + Vector3.new(0, dy, 0)
        end
        return pos
    end
    local function lead(root, t) return predict(root, t) end

    -- sobrevivente vivo: prioriza quem esta na mira (camera), perto pesa mais
    local lastPick, lastPickAt = nil, 0
    local function pickBest(origin, maxDist, needSight)
        local cam = workspace.CurrentCamera
        local cf = cam and cam.CFrame
        local useCross = SV.S.stk_cross ~= false
        local function search(sight)
            local best, bestHum, bestScore
            local sf = folder("Survivors")
            for _, m in ipairs(sf and sf:GetChildren() or {}) do
                local hum = m:FindFirstChildOfClass("Humanoid")
                local root = m:FindFirstChild("HumanoidRootPart")
                if hum and root and hum.Health > 0 and m ~= lp.Character then
                    local d = (root.Position - origin).Magnitude
                    if d <= maxDist then
                        local score = d
                        if useCross and cf then
                            local to = root.Position - cf.Position
                            if to.Magnitude > 0.1 then
                                local ang = math.deg(math.acos(math.clamp(cf.LookVector:Dot(to.Unit), -1, 1)))
                                score = ang * math.clamp(d / 25, 0.2, 1) + d * 0.05
                            end
                        end
                        if lastPick == root and os.clock() - lastPickAt < 0.8 then score = score - 10 end
                        if (not bestScore or score < bestScore)
                            and (not sight or clear(origin, root.Position)
                                or clear(origin, root.Position + Vector3.new(0, 1.5, 0))
                                or (cf and clear(cf.Position, root.Position))) then
                            best, bestHum, bestScore = root, hum, score
                        end
                    end
                end
            end
            return best, bestHum
        end
        local root, hum = search(needSight)
        if not root and needSight then
            -- ninguem com visao: se alguem esta bem colado, mira nele mesmo assim
            local r2, h2 = search(false)
            if r2 and (r2.Position - origin).Magnitude <= 14 then root, hum = r2, h2 end
        end
        if root then lastPick, lastPickAt = root, os.clock() end
        return root, hum
    end
    local function pick(origin, maxDist, needSight)
        return pickBest(origin, maxDist, needSight)
    end

    ------------------------------------------------------------ silent aim
    local boulder, boulderAt, summoning = nil, 0, false
    local function want(chip)
        local C = Combat and Combat.S
        return not VXSession.dead and C and C.On.Silent and C.SilentSel[chip] == true
    end
    local function holding(a)
        if boulder and os.clock() - boulderAt < 0.6 then return true end
        local b = a.State and a.State.Boulders
        return type(b) == "table" and next(b) ~= nil
    end
    local function onWall(a)
        local s = a.State
        if type(s) ~= "table" or holding(a) then return false end
        return s.Wall ~= nil or s.WallAttached or s.OnWall or s.Hanging or s.WallHanging
            or s.IsHanging or s.WallAiming or s.AimingWall or s.WallSurface ~= nil
            or (type(s.WallState) == "string" and s.WallState ~= "" and s.WallState ~= "None")
    end

    local function throwTarget(a, origin)
        local tk = cfg(a, "Telekinesis")
        local root = pick(origin, range(a, tk.ThrowRange or 150, "ThrowRangeScale", 1.75), true)
        if not root then return nil end
        local speed = math.max(tk.ThrowSpeed or 175, 1)
        local extra = ping() + 0.08
        local yoff = Vector3.new(0, SV.S.stk_aimy or -0.35, 0)
        -- tempo de voo depende de onde ele vai estar: itera ate estabilizar
        local pred = root.Position
        for _ = 1, 5 do
            pred = lead(root, (pred - origin).Magnitude / speed + extra)
        end
        -- se a previsao bate na parede, encurta o lead ate ter caminho livre
        if not clear(origin, pred + yoff) then
            local base = root.Position
            local found = false
            for _, k in ipairs({ 0.65, 0.35, 0.15 }) do
                local p2 = base + (pred - base) * k
                if clear(origin, p2 + yoff) then pred, found = p2, true break end
            end
            if not found then pred = base end
        end
        return pred + yoff
    end
    local function summonTarget(a)
        local me = myRoot()
        if not me then return nil end
        local max = range(a, cfg(a, "Telekinesis").SummonRange or 60, "SummonRangeScale", 1.75) - 2
        local root = pick(me.Position, max + 25, false)
        if not root then return nil end
        local off = lead(root, 0.4 + ping()) - me.Position
        if off.Magnitude > max then off = off.Unit * max end
        local hit = cast(me.Position + off + Vector3.new(0, 6, 0), Vector3.new(0, -24, 0))
        if not (hit and hit.Normal.Y > 0.85) then
            hit = cast(me.Position + off + Vector3.new(0, 30, 0), Vector3.new(0, -70, 0))
        end
        if hit and hit.Normal.Y > 0.85 then return hit.Position, me.Position end
    end
    local function wallTarget(a)
        local me = myRoot()
        if not me then return nil end
        local wg = cfg(a, "WallGrab")
        local max = range(a, wg.Range or 150, "WallGrabRangeScale", 3)
        local root = pick(me.Position, max, false)
        if not root then return nil end
        local t = (root.Position - me.Position).Magnitude / math.max(wg.FlightSpeed or 150, 1)
        local hit = cast(lead(root, t + ping() + 0.1) + Vector3.new(0, 3, 0), Vector3.new(0, -22, 0))
        if hit and hit.Normal.Y >= math.cos(math.rad(wg.FloorAngleTolerance or 30))
            and (hit.Position - me.Position).Magnitude <= max then
            return hit.Position, me.Position
        end
    end

    local restores, wrapped, status = {}, {}, { throw = false, aim = false, net = false }
    local function hook(fn, make)
        if type(fn) ~= "function" or type(hookfunction) ~= "function" or wrapped[fn] then return false end
        local orig
        local ok, old = pcall(hookfunction, fn, make(function(...) return orig(...) end))
        if not ok or type(old) ~= "function" then return false end
        orig, wrapped[fn] = old, true
        restores[#restores + 1] = function() pcall(hookfunction, fn, old) end
        return true
    end

    local function hookThrow(fn)
        status.throw = hook(fn, function(orig)
            return function(a, rootPart, pos, ...)
                if typeof(pos) == "Vector3" and want("Telekinesis") and stalker() then
                    boulder, boulderAt = pos, os.clock()
                    local t = throwTarget(stalker(), pos)
                    if t then return t, t, t, true end
                end
                return orig(a, rootPart, pos, ...)
            end
        end)
    end
    local function hookAim(fn)
        status.aim = hook(fn, function(orig)
            return function(...)
                local a, t, origin = stalker(), nil, nil
                if a then
                    if holding(a) then
                        if want("Telekinesis") and boulder then t, origin = throwTarget(a, boulder), boulder end
                    elseif summoning then
                        t, origin = summonTarget(a)
                    elseif want("Wall Grab") and onWall(a) then
                        t, origin = wallTarget(a)
                    end
                end
                if t and origin and (t - origin).Magnitude > 0.001 then
                    return origin, (t - origin).Unit
                end
                return orig(...)
            end
        end)
    end

    local seen = {}
    local function scan(fn, depth)
        if type(fn) ~= "function" or seen[fn] or depth > 8 then return end
        seen[fn] = true
        local ok, name = pcall(debug.info, fn, "n")
        if ok and name == "getThrowPath" and not status.throw then hookThrow(fn)
        elseif ok and name == "aimRay" and not status.aim then hookAim(fn) end
        local okU, ups = pcall(debug.getupvalues, fn)
        for _, v in pairs(okU and ups or {}) do scan(v, depth + 1) end
    end

    local function install()
        local beh = load("Assets", "Killers", "Stalker", "Behavior")
        if not beh then return end
        local ab = beh.Abilities or {}
        table.clear(seen)
        for _, t in ipairs({ ab.Telekinesis or {}, ab.WallGrab or {}, beh.Owner or {}, beh.Clients or {} }) do
            for _, f in pairs(t) do scan(f, 0) end
        end
        if (not status.throw or not status.aim) and type(getgc) == "function" then
            for _, f in ipairs(getgc(false)) do
                if type(f) == "function" then scan(f, 8) end
            end
        end
        hook(ab.Telekinesis and ab.Telekinesis.ClientCallback, function(orig)
            return function(...)
                local a = stalker()
                summoning = a ~= nil and want("Telekinesis") and not holding(a)
                local r = table.pack(pcall(orig, ...))
                summoning = false
                if not r[1] then error(r[2], 0) end
                return table.unpack(r, 2, r.n)
            end
        end)
        local net = load("Modules", "Network", "Network")
        if net and not status.net then
            status.net = hook(net.FireServerConnection, function(orig)
                return function(self, name, kind, ...)
                    local a = stalker()
                    if a and type(name) == "string" then
                        local args, t = table.pack(...), nil
                        local use = name == "UseActorAbility"
                        if holding(a) then
                            if want("Telekinesis") and boulder
                                and ((use and args[1] == "Telekinesis") or name:find("ForceThrow", 1, true)) then
                                t = throwTarget(a, boulder)
                            end
                        elseif use and args[1] == "Telekinesis" then
                            if want("Telekinesis") then t = summonTarget(a) end
                        elseif want("Wall Grab") and onWall(a) then
                            if (use and (args[1] == "WallGrab" or args[1] == "Slash"))
                                or name:find("Wall", 1, true) or name:find("Slam", 1, true) then
                                t = wallTarget(a)
                            end
                        end
                        if t then
                            for i = 1, args.n do
                                if typeof(args[i]) == "Vector3" then args[i] = t end
                            end
                            return orig(self, name, kind, table.unpack(args, 1, args.n))
                        end
                    end
                    return orig(self, name, kind, ...)
                end
            end)
        end
    end

    local alive, tries = true, 0
    task.spawn(function()
        while alive and not VXSession.dead do
            if tries < 3 and (want("Wall Grab") or want("Telekinesis")) and stalker()
                and not (status.throw and status.aim) then
                tries = tries + 1
                pcall(install)
                if not (status.throw and status.aim) and tries == 3 then
                    SV.say("Stalker: silent aim incompleto neste executor")
                end
            end
            task.wait(1)
        end
    end)
    VXSession.cleaners[#VXSession.cleaners + 1] = function()
        alive = false
        for _, fn in ipairs(restores) do fn() end
        table.clear(restores)
    end

    ------------------------------------------------------------ anti nightfall
    local nfConn, saved, base, nfAt = nil, {}, {}, 0
    local PROPS = { "ClockTime", "Ambient", "OutdoorAmbient", "Brightness", "FogEnd", "ColorShift_Top", "ColorShift_Bottom" }
    local function isNF(o)
        local n = o.Name:lower()
        return n:find("nightfall", 1, true) or n:find("invertedball", 1, true) or n:find("blackout", 1, true)
    end
    local function set(o, prop, value)
        if o[prop] == value then return end
        saved[o] = saved[o] or {}
        if saved[o][prop] == nil then saved[o][prop] = o[prop] end
        o[prop] = value
    end
    local function mute(o)
        if o:IsA("ScreenGui") or o:IsA("PostEffect") then
            set(o, "Enabled", false)
        elseif o:IsA("Atmosphere") then
            set(o, "Density", 0)
        elseif o:IsA("BasePart") then
            set(o, "LocalTransparencyModifier", 1)
        elseif o:IsA("Model") or o:IsA("Folder") then
            for _, d in ipairs(o:GetDescendants()) do
                if d:IsA("BasePart") then set(d, "LocalTransparencyModifier", 1) end
            end
        end
    end
    local function nfStep()
        if os.clock() - nfAt < 0.1 then return end
        nfAt = os.clock()
        local found = false
        for _, r in ipairs({ workspace.CurrentCamera, Lighting, lp:FindFirstChildOfClass("PlayerGui"), workspace }) do
            for _, o in ipairs(r:GetChildren()) do
                if isNF(o) then found = true mute(o) end
            end
        end
        for _, o in ipairs(Tags:GetTagged("HiddenInNightfall")) do
            found = true
            for _, d in ipairs(o:IsA("BasePart") and { o } or o:GetDescendants()) do
                if d:IsA("BasePart") then d.LocalTransparencyModifier = 0 end
            end
        end
        -- fora do Nightfall guarda a luz do mapa; durante, devolve ela
        for _, p in ipairs(PROPS) do
            if not found then base[p] = Lighting[p]
            elseif base[p] ~= nil then Lighting[p] = base[p] end
        end
    end

    ------------------------------------------------------------ auto mutilation
    local mutConn, animConn, animator, cdUntil, lockRoot, lockUntil, rotHum = nil, nil, nil, 0, nil, 0, nil
    local ANIMS = { ["122823619449736"] = 1, ["70860577375223"] = 1, ["114536698524812"] = 1,
        ["101230719357587"] = 1, ["125863433944178"] = 1 }
    local function release()
        lockRoot = nil
        if rotHum then pcall(function() rotHum.AutoRotate = true end) rotHum = nil end
    end
    local function faceDir(me, root)
        local dir = (lead(root, 0.2) - me.Position) * FLAT
        if dir.Magnitude < 0.05 then return nil end
        return dir.Unit
    end
    local function face(me, hum, snap)
        local dir = lockRoot and faceDir(me, lockRoot)
        if not dir then return end
        if Combat then Combat.charHold = os.clock() end
        if hum.AutoRotate then hum.AutoRotate, rotHum = false, hum end
        local goal = CFrame.lookAlong(me.Position, dir)
        me.CFrame = snap and goal or me.CFrame:Lerp(goal, 0.8)
    end
    -- alvo mais perto na horizontal, dentro do alcance e da altura
    local function mutPick(me)
        local best, bestD
        local rng = SV.S.stk_range
        local sf = folder("Survivors")
        for _, m in ipairs(sf and sf:GetChildren() or {}) do
            local hum = m:FindFirstChildOfClass("Humanoid")
            local root = m:FindFirstChild("HumanoidRootPart")
            if hum and root and hum.Health > 0 and m ~= lp.Character then
                local off = root.Position - me.Position
                local h = (off * FLAT).Magnitude
                if h <= rng and math.abs(off.Y) <= 5.5 and (not bestD or h < bestD)
                    and (not SV.S.stk_los or clear(me.Position, root.Position)
                        or clear(me.Position + Vector3.new(0, 1.5, 0), root.Position + Vector3.new(0, 1.5, 0))) then
                    best, bestD = root, h
                end
            end
        end
        return best
    end
    local pending, fireAt = false, 0
    local function fireMutilation(net, now)
        pending = false
        cdUntil = now + 0.8
        pcall(function() net:FireServerConnection("UseActorAbility", "REMOTE_EVENT", "Mutilation", nil) end)
    end
    local function mutStep()
        local a, me = stalker(), myRoot()
        local hum = lp.Character and lp.Character:FindFirstChildOfClass("Humanoid")
        if not a or not me or not hum or hum.Health <= 0 then pending = false release() return end
        local an = hum:FindFirstChildOfClass("Animator")
        if an and an ~= animator then
            if animConn then animConn:Disconnect() end
            animator = an
            animConn = an.AnimationPlayed:Connect(function(tr)
                local id = tr.Animation and tr.Animation.AnimationId:match("%d+")
                if id and ANIMS[id] then
                    cdUntil = os.clock() + ((a.Config and a.Config.MutilationCooldown) or 15) - 0.1
                end
            end)
        end
        local now = os.clock()
        local net = load("Modules", "Network", "Network")
        if lockRoot then
            local alive = lockRoot.Parent and now < lockUntil
            if pending then
                local off = lockRoot.Position - me.Position
                if not lockRoot.Parent or (off * FLAT).Magnitude > SV.S.stk_range + 2.5 then
                    alive = false -- fugiu antes de bater
                    pending = false
                end
            end
            if alive then
                if SV.S.stk_face then face(me, hum, false) end
                if pending and now >= fireAt and net then fireMutilation(net, now) end
                return
            end
            pending = false
            release()
        end
        local cd = a.Cooldowns and a.Cooldowns.Mutilation
        if now < cdUntil or (cd and cd ~= 0) or lp.Character:GetAttribute("Stunned")
            or (a.AbilityDisablers and next(a.AbilityDisablers)) or holding(a) or onWall(a) then
            return
        end
        local root = mutPick(me)
        if root and net then
            lockRoot = root
            local wait = false
            if SV.S.stk_face then
                local dir = faceDir(me, root)
                local lv = me.CFrame.LookVector * FLAT
                if dir and lv.Magnitude > 0.01 then
                    wait = math.deg(math.acos(math.clamp(lv.Unit:Dot(dir), -1, 1))) > 12
                end
                face(me, hum, true) -- vira de uma vez antes do golpe
            end
            if wait then
                -- da um instante pro servidor ver a nova direcao antes do golpe
                pending, fireAt = true, now + math.clamp(ping() * 0.6, 0.04, 0.1)
                lockUntil, cdUntil = fireAt + 0.72, fireAt + 0.8
            else
                lockUntil = now + 0.72
                fireMutilation(net, now)
            end
        end
    end

    SV.register({
        S = { stk_range = 9.5, stk_los = true, stk_face = true, stk_cross = true, stk_lead = 1, stk_aimy = -0.35 },
        F = {
            AntiNightfall = {
                start = function() nfConn = VXC(RunService.RenderStepped, nfStep) end,
                stop = function()
                    if nfConn then nfConn:Disconnect() nfConn = nil end
                    for o, props in pairs(saved) do
                        for p, v in pairs(props) do pcall(function() o[p] = v end) end
                    end
                    table.clear(saved)
                end,
            },
            AutoMutilation = {
                start = function() mutConn = VXC(RunService.Heartbeat, mutStep) end,
                stop = function()
                    if mutConn then mutConn:Disconnect() mutConn = nil end
                    if animConn then animConn:Disconnect() animConn, animator = nil, nil end
                    release()
                end,
            },
        },
        spec = {
            tab = "Personagens",
            cards = {
                { title = "Stalker", col = 1, open = true, items = {
                    { t = "feature", key = "AntiNightfall", label = "Anti Nightfall", desc = "Remove a escuridao do Stalker" },
                    { t = "feature", key = "AutoMutilation", label = "Auto Mutilation", desc = "Ataca quem chegar perto" },
                    { t = "slider", key = "stk_range", label = "Alcance", min = 5, max = 15, step = 0.5 },
                    { t = "setting", key = "stk_face", label = "Virar pro alvo", desc = "Gira o personagem" },
                    { t = "setting", key = "stk_los", label = "Checar parede", desc = "So com visao livre" },
                    { t = "setting", key = "stk_cross", label = "Priorizar a mira", desc = "Telekinesis pega quem esta na camera" },
                    { t = "slider", key = "stk_lead", label = "Previsao (Telekinesis)", min = 0, max = 2, step = 0.05 },
                    { t = "slider", key = "stk_aimy", label = "Altura da mira", min = -2, max = 1, step = 0.05 },
                } },
            },
        },
        diagnose = function()
            return string.format("Stalker: actor=%s trajeto=%s mira=%s rede=%s",
                tostring(stalker() ~= nil), tostring(status.throw), tostring(status.aim), tostring(status.net))
        end,
    })
end

Killer.__buildUI = function()
Killer.init()
local S = Killer.S
local page = newPage("Killer", true)

local ROW_BG = Color3.fromRGB(21, 10, 43)
local LINE = Color3.fromRGB(58, 31, 107)
local OFF_TRACK = Color3.fromRGB(58, 31, 107)
local RED = Color3.fromRGB(220, 70, 110)

local mk = VXMk

local orderCounter = 0
local function nextOrder()
    orderCounter = orderCounter + 1
    return orderCounter
end

local holder = mk("Frame", {
    Name = "KillerHolder",
    Size = UDim2.new(1, -14, 0, 0),
    Position = UDim2.fromOffset(4, 4),
    AutomaticSize = Enum.AutomaticSize.Y,
    BackgroundTransparency = 1,
    ZIndex = 44,
}, page)
mk("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 8) }, holder)

----------------------------------------------------------------
-- Barra superior: mensagem + diagnostico + desligar tudo
----------------------------------------------------------------
local strip = mk("Frame", {
    Size = UDim2.new(1, 0, 0, 34), BackgroundColor3 = CARD_BG,
    LayoutOrder = nextOrder(), ZIndex = 44,
}, holder)
homeCorner(strip, 12)
homeStroke(strip, HOME_COLORS.Purple, 1.1, 0.45)

local msgLabel = mk("TextLabel", {
    Size = UDim2.new(1, -196, 1, 0), Position = UDim2.fromOffset(12, 0),
    FontFace = VXFont.Medium, TextSize = 11, TextColor3 = HOME_MUTED,
    TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
    Text = "Killer pronto. Escolha uma sub-aba.", ZIndex = 46,
}, strip)

local diagBtn = mk("TextButton", {
    Size = UDim2.fromOffset(84, 22), Position = UDim2.new(1, -184, 0.5, -11),
    BackgroundColor3 = HOME_COLORS.PanelSoft, FontFace = VXFont.Bold,
    Text = "Diagnostico", TextSize = 10, TextColor3 = HOME_COLORS.White, ZIndex = 46,
}, strip)
homeCorner(diagBtn, 11)

local offBtn = mk("TextButton", {
    Size = UDim2.fromOffset(90, 22), Position = UDim2.new(1, -96, 0.5, -11),
    BackgroundColor3 = RED, FontFace = VXFont.Bold,
    Text = "Desligar tudo", TextSize = 10, TextColor3 = HOME_COLORS.White, ZIndex = 46,
}, strip)
homeCorner(offBtn, 11)
VXStrip(strip, msgLabel, diagBtn, offBtn, { muted = HOME_MUTED, bright = HOME_COLORS.PurpleBright, red = RED })

local diagBox = mk("TextLabel", {
    Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
    BackgroundColor3 = ROW_BG, BackgroundTransparency = 0, Font = Enum.Font.Code,
    TextSize = 10, TextColor3 = HOME_COLORS.White, TextWrapped = true,
    TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top,
    Visible = false, LayoutOrder = nextOrder(), ZIndex = 45, Text = "",
}, holder)
homeCorner(diagBox, 10)
mk("UIPadding", {
    PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10),
    PaddingTop = UDim.new(0, 8), PaddingBottom = UDim.new(0, 8),
}, diagBox)

----------------------------------------------------------------
-- Componentes
----------------------------------------------------------------
local uiSet = {}        -- nome do recurso -> lista de funcoes que atualizam interruptores
local renderers = {}    -- funcoes que redesenham controles a partir de S
local cardList = {}     -- para atualizar os selos ON/OFF

local kit = VXKit({
    S = S, uiSet = uiSet, multi = true, renderers = renderers,
    nextOrder = nextOrder, cardList = cardList, page = page, msgLabel = msgLabel,
    input = UserInputService, corner = homeCorner, stroke = homeStroke, tween = homeTween,
    colors = HOME_COLORS, muted = HOME_MUTED, card = CARD_BG, row = ROW_BG, line = LINE, track = OFF_TRACK,
    save = function() Killer.save() end,
    toggle = function(name, on) Killer.toggle(name, on) end,
})
local newCard, refreshBadges = kit.newCard, kit.refreshBadges
local newRow, rowLabel, makeSwitch, rowButton = kit.newRow, kit.rowLabel, kit.makeSwitch, kit.rowButton
local addFeature, addSetting, addCycle = kit.addFeature, kit.addSetting, kit.addCycle
local addSlider, addChips = kit.addSlider, kit.addChips

local function refreshAll()
    for _, fn in ipairs(renderers) do pcall(fn) end
    for name, list in pairs(uiSet) do
        for _, setter in ipairs(list) do pcall(setter, S.On[name] or false) end
    end
end






-- interruptor de um recurso do motor

-- interruptor de uma opcao booleana

-- troca de valor tocando (cicla pelas opcoes)


-- varias opcoes marcaveis (Silent Aim)



----------------------------------------------------------------
-- Sub-abas geradas a partir das specs dos modulos
----------------------------------------------------------------
local TAB_ORDER = { "Ataque", "Defesa", "Personagens" }

-- agrupa specs com o mesmo nome de aba
local tabs, tabList = {}, {}
for _, sp in ipairs(Killer.specs) do
    local t = tabs[sp.tab]
    if not t then
        t = { name = sp.tab, cards = {} }
        tabs[sp.tab] = t
        tabList[#tabList + 1] = t
    end
    for _, c in ipairs(sp.cards or {}) do t.cards[#t.cards + 1] = c end
end
for _, t in ipairs(tabList) do
    local chars = (t.name == "Personagens")
    VX.__vxOrganize(t, { sort = chars, balance = chars })
end
table.sort(tabList, function(a, b)
    local ia, ib = 99, 99
    for i, n in ipairs(TAB_ORDER) do
        if n == a.name then ia = i end
        if n == b.name then ib = i end
    end
    if ia ~= ib then return ia < ib end
    return a.name < b.name
end)

local function proxy(options)
    local map = {}
    for _, o in ipairs(options) do map[o[1]] = o[2] end
    return setmetatable({}, {
        __index = function(_, name) return S[map[name]] end,
        __newindex = function(_, name, v) S[map[name]] = v end,
    })
end

local function captionRow(body, text)
    mk("TextLabel", {
        Size = UDim2.new(1, 0, 0, 20), FontFace = VXFont.Bold, Text = text, TextSize = 9,
        TextColor3 = HOME_COLORS.PurpleBright, TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd, LayoutOrder = nextOrder(), ZIndex = 47,
    }, body)
end

local function addButton(body, label, fn)
    local row = newRow(body, 36)
    local btn = mk("TextButton", {
        Size = UDim2.new(1, 0, 0, 26), Position = UDim2.fromOffset(0, 5), BackgroundColor3 = ROW_BG,
        FontFace = VXFont.Bold, Text = label, TextSize = 10, TextColor3 = HOME_COLORS.PurpleBright, ZIndex = 48,
    }, row)
    homeCorner(btn, 8)
    homeStroke(btn, HOME_COLORS.Purple, 1, 0.3)
    btn.MouseButton1Click:Connect(function()
        local ok, e = pcall(fn)
        if not ok then Killer.err("botao " .. label, e) Killer.say("Erro: " .. tostring(e):sub(1, 60)) end
        refreshAll()
        Killer.save()
    end)
end

local function renderItem(body, it)
    local t = it.t
    if t == "feature" then addFeature(body, it.label or it.key, it.key, it.desc)
    elseif t == "setting" then addSetting(body, it.label or it.key, it.key, it.desc)
    elseif t == "slider" then addSlider(body, it.label or it.key, it.key, it.min, it.max, it.step or 1, it.suffix or "")
    elseif t == "cycle" then addCycle(body, it.label or it.key, it.key, it.options)
    elseif t == "chips" then
        local names = {}
        for _, o in ipairs(it.options) do names[#names + 1] = o[1] end
        addChips(body, names, proxy(it.options))
    elseif t == "button" then addButton(body, it.label or "OK", it.fn)
    elseif t == "caption" then captionRow(body, it.text)
    end
end

local tabNames = {}
for i, t in ipairs(tabList) do tabNames[i] = t.name end
local pillBtns = VXTabBar(holder, nextOrder(), tabNames, { Purple = HOME_COLORS.Purple, White = HOME_COLORS.White }, ROW_BG)
local subpages = {}
local function showTab(name)
    for n, fr in pairs(subpages) do fr.Visible = (n == name) end
    for n, b in pairs(pillBtns) do
        local on = n == name
        VXTabSelect(b, on, HOME_COLORS.White, HOME_MUTED)
    end
    Killer.__tab = name
end

for _, tab in ipairs(tabList) do
    local btn = pillBtns[tab.name]

    local cols = mk("Frame", {
        Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1,
        LayoutOrder = nextOrder(), ZIndex = 44, Visible = false,
    }, holder)
    mk("UIListLayout", {
        FillDirection = Enum.FillDirection.Horizontal, SortOrder = Enum.SortOrder.LayoutOrder,
        Padding = UDim.new(0, 8), VerticalAlignment = Enum.VerticalAlignment.Top,
    }, cols)
    local columns = {}
    for c = 1, 2 do
        local col = mk("Frame", {
            Size = UDim2.new(0.5, -4, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
            BackgroundTransparency = 1, LayoutOrder = c, ZIndex = 44,
        }, cols)
        mk("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 8) }, col)
        columns[c] = col
    end
    subpages[tab.name] = cols
    btn.MouseButton1Click:Connect(function() showTab(tab.name) end)

    for _, card in ipairs(tab.cards) do
        local feats = {}
        for _, it in ipairs(card.items or {}) do
            if it.t == "feature" then feats[#feats + 1] = it.key end
        end
        local body = newCard(columns[card.col == 2 and 2 or 1], card.title, feats, card.open == true)
        for _, it in ipairs(card.items or {}) do
            local ok, e = pcall(renderItem, body, it)
            if not ok then Killer.err("UI " .. tostring(it.key or it.label), e) end
        end
    end
end
if tabList[1] then showTab(tabList[1].name) end

----------------------------------------------------------------
-- Ligacoes com o motor
----------------------------------------------------------------
Killer.onToggle = function(name, on)
    local list = uiSet[name]
    if list then for _, setVisual in ipairs(list) do setVisual(on) end end
    refreshBadges()
end

Killer.onMsg = function(msg)
    msgLabel.Text = tostring(msg)
    msgLabel.TextColor3 = HOME_COLORS.PurpleBright
end

offBtn.MouseButton1Click:Connect(function()
    Killer.disableAll()
    msgLabel.Text = "Tudo desligado."
    msgLabel.TextColor3 = HOME_MUTED
end)

diagBtn.MouseButton1Click:Connect(function()
    diagBox.Visible = not diagBox.Visible
    if diagBox.Visible then
        local ok, text = pcall(Killer.diagnose)
        text = ok and text or ("erro no diagnostico: " .. tostring(text))
        diagBox.Text = text
        if type(setclipboard) == "function" then
            pcall(setclipboard, text)
            msgLabel.Text = "Diagnostico copiado para a area de transferencia."
        end
    end
end)

refreshBadges()
end
Killer.__buildUI()

----------------------------------------------------------------
-- VISIONX MISC
----------------------------------------------------------------
Misc = {}
Misc.__mods = {}     -- funcoes dos modulos (preenchido pelos arquivos sv_*.lua)
Misc.__names = {}
Misc.__build = function()
local HttpService2 = game:GetService("HttpService")

local S = { On = {} }
local F = {}
local specs = {}
local diags = {}
Misc.S, Misc.F, Misc.specs = S, F, specs
Misc.ModErrors = {}

----------------------------------------------------------------
-- Mensagens
----------------------------------------------------------------
local lastWarn = {}
function Misc.say(msg)
    if Misc.onMsg then pcall(Misc.onMsg, msg) end
end
function Misc.err(name, e)
    local now = os.clock()
    if (lastWarn[name] or 0) + 5 < now then
        lastWarn[name] = now
        warn("[VisionX Misc] " .. tostring(name) .. ": " .. tostring(e))
    end
end

----------------------------------------------------------------
-- Registro de modulo: { S = padroes, F = recursos, spec = tela, diagnose = fn }
----------------------------------------------------------------
function Misc.register(mod)
    for k, v in pairs(mod.S or {}) do
        if S[k] ~= nil then
            warn("[VisionX Misc] chave de configuracao repetida: " .. tostring(k))
        else
            S[k] = v
        end
    end
    for k, f in pairs(mod.F or {}) do
        if F[k] then
            warn("[VisionX Misc] recurso repetido: " .. tostring(k))
        else
            F[k] = f
        end
    end
    if mod.spec then specs[#specs + 1] = mod.spec end
    if mod.diagnose then diags[#diags + 1] = mod.diagnose end
end

----------------------------------------------------------------
-- Ligar / desligar (cada recurso isolado por pcall)
----------------------------------------------------------------
function Misc.toggle(name, on)
    on = on and true or false
    local f = F[name]
    if not f then return false end
    if (S.On[name] or false) == on then
        if Misc.onToggle then pcall(Misc.onToggle, name, on) end
        return true
    end
    S.On[name] = on
    local failMsg
    local fn = on and f.start or f.stop
    if fn then
        local ok, r1, r2 = pcall(fn)
        if not ok then
            Misc.err(name, r1)
            failMsg = tostring(r1)
        elseif r1 == false then
            failMsg = tostring(r2 or "indisponivel")
        end
    end
    if on and failMsg then
        S.On[name] = false
        pcall(function() if f.stop then f.stop() end end)
        Misc.say(name .. ": " .. failMsg)
    end
    if Misc.onToggle then pcall(Misc.onToggle, name, S.On[name] or false) end
    return not failMsg
end

function Misc.disableAll()
    for name in pairs(F) do
        if S.On[name] then Misc.toggle(name, false) end
    end
end

----------------------------------------------------------------
-- Diagnostico
----------------------------------------------------------------
function Misc.diagnose()
    local lines = { "VisionX Misc - diagnostico" }
    local ex = "?"
    pcall(function() ex = tostring((identifyexecutor and identifyexecutor()) or "?") end)
    lines[#lines + 1] = "Executor: " .. ex
    lines[#lines + 1] = "hookfunction: " .. tostring(type(hookfunction) == "function")
    local on = {}
    for k, v in pairs(S.On) do if v then on[#on + 1] = k end end
    table.sort(on)
    lines[#lines + 1] = "Ligados: " .. (#on > 0 and table.concat(on, ", ") or "nenhum")
    for name, e in pairs(Misc.ModErrors) do
        lines[#lines + 1] = "MODULO COM ERRO [" .. name .. "]: " .. tostring(e)
    end
    for _, d in ipairs(diags) do
        local ok, t = pcall(d)
        lines[#lines + 1] = ok and tostring(t) or ("erro no diagnostico: " .. tostring(t))
    end
    return table.concat(lines, "\n")
end

----------------------------------------------------------------
-- Salvar / carregar (nunca liga recursos sozinho)
----------------------------------------------------------------
local FILE = "VisionX_Misc.json"
local saveQueued = false
function Misc.save()
    if saveQueued or type(writefile) ~= "function" then return end
    saveQueued = true
    task.delay(1, function()
        saveQueued = false
        local data = {}
        for k, v in pairs(S) do
            local t = type(v)
            if k ~= "On" and (t == "number" or t == "string" or t == "boolean" or t == "table") then
                data[k] = v
            end
        end
        local ok, json = pcall(function() return HttpService2:JSONEncode(data) end)
        if ok then pcall(writefile, FILE, json) end
    end)
end

function Misc.load()
    if type(readfile) ~= "function" or type(isfile) ~= "function" then return end
    local okf, exists = pcall(isfile, FILE)
    if not okf or not exists then return end
    local ok, data = pcall(function() return HttpService2:JSONDecode(readfile(FILE)) end)
    if not ok or type(data) ~= "table" then return end
    for k, v in pairs(data) do
        if k ~= "On" and S[k] ~= nil and type(S[k]) == type(v) then
            if type(v) == "table" then
                for kk, vv in pairs(v) do
                    if type(S[k][kk]) == type(vv) then S[k][kk] = vv end
                end
            else
                S[k] = v
            end
        end
    end
end

----------------------------------------------------------------
-- Inicializa todos os modulos (um com erro nao derruba os outros)
----------------------------------------------------------------
function Misc.init()
    if Misc.__inited then return end
    Misc.__inited = true
    for i, fn in ipairs(Misc.__mods) do
        local name = Misc.__names[i] or ("modulo" .. i)
        local ok, e = pcall(fn, Misc)
        if not ok then
            Misc.ModErrors[name] = e
            warn("[VisionX Misc] modulo " .. name .. " falhou ao carregar: " .. tostring(e))
            specs[#specs + 1] = {
                tab = name,
                cards = { { title = "Modulo indisponivel", col = 1, items = {
                    { t = "caption", text = "Falhou ao carregar: " .. tostring(e):sub(1, 90) },
                } } },
            }
        end
    end
    Misc.load()
end

end
Misc.__build()

Misc.__names[#Misc.__names + 1] = "Utilidades"
Misc.__mods[#Misc.__mods + 1] = function(SV)
    local lp = Players.LocalPlayer
    local RS = game:GetService("ReplicatedStorage")
    local TCS = game:GetService("TextChatService")
    local StarterGui = game:GetService("StarterGui")

    local function on(n) return SV.S.On and SV.S.On[n] == true end
    local function gui() return lp:FindFirstChildOfClass("PlayerGui") end
    local function sig(label, e) SV.err(label, e) end

    -- estado por recurso
    local AFK = { conn = nil, lastPos = nil, lastMove = 0, nextCheck = 0 }
    local GH = { hooked = false, text = nil, textAt = 0 }
    local DS = { gen = 0, orig = nil, setting = nil }
    local PL = { conn = nil, mod = nil, orig = nil, nextCheck = 0 }
    local EC = { conn = nil }
    local JP = { conn = nil, orig = setmetatable({}, { __mode = "k" }), nextCheck = 0 }
    local AR = { conn = nil, nextCheck = 0 }
    local CH = { cfg = nil, orig = nil, sigConn = nil, addConn = nil }
    local SB = { conn = nil, mod = nil, frame = nil, orig = nil, nextCheck = 0 }

    -- ------------------------------------------------------- Anti AFK Kill
    local function afkStop()
        if AFK.conn then AFK.conn:Disconnect() AFK.conn = nil end
        AFK.lastPos = nil
    end

    -- ------------------------------------------------------- Auto Ghost Riddles
    local function normalize(s)
        local t = tostring(s or ""):lower():gsub("[^%w%s]", ""):gsub("%s+", " ")
        return t:match("^%s*(.-)%s*$")
    end
    local RIDDLES = {
        ["who amongst these poor souls have lost their mind to the bloodshed"] = { c00lkidd = true, stalker = true, ["guest 666"] = true },
        ["who amongst these poor souls entered willingly without the star"] = { noli = true, c00lkidd = true },
        ["who amongst these poor souls hold a contempt towards another"] = { ["1x1x1x1"] = true, ["guest 666"] = true, azure = true },
        ["who amongst these poor souls follow the morning star"] = { nosferatu = true, azure = true, itrapped = true },
        ["who amongst these poor souls found solace in this realm"] = { c00lkidd = true, noli = true, nosferatu = true },
        ["who amongst these poor souls have exploited in the world extensively"] = { noli = true, c00lkidd = true, itrapped = true },
        ["who amongst these poor souls had an ill fated end"] = { azure = true, slasher = true, ["john doe"] = true },
        ["who amongst these poor souls have interacted with the admins"] = { ["john doe"] = true, itrapped = true, ["1x1x1x1"] = true },
        ["who amongst these poor souls has a blade from the heights"] = { c00lkidd = true, ["1x1x1x1"] = true, itrapped = true },
        ["who amongst these poor souls play alone in their stories"] = { noli = true, nosferatu = true, stalker = true },
    }

    -- ------------------------------------------------------- Skip Death Screen
    local function deathSetting()
        local pd = lp:FindFirstChild("PlayerData")
        local st = pd and pd:FindFirstChild("Settings")
        local g = st and st:FindFirstChild("Game")
        return g and g:FindFirstChild("AutoDeathChoice")
    end
    local function findDeathGui()
        local pg = gui()
        if not pg then return nil end
        local g = pg:FindFirstChild("DeathChoiceGui")
        if g and g:IsA("ScreenGui") then return g end
        for _, c in ipairs(pg:GetChildren()) do
            if c:IsA("ScreenGui") and c:FindFirstChild("Ghost") and c:FindFirstChild("Lobby") then return c end
        end
        return nil
    end
    local function pressButton(b)
        for _, ev in ipairs({ "Activated", "MouseButton1Click" }) do
            local s = b[ev]
            if s then
                if type(getconnections) == "function" then
                    local ok, list = pcall(getconnections, s)
                    if ok and type(list) == "table" and #list > 0 then
                        for _, cn in ipairs(list) do pcall(function() cn:Fire() end) end
                        return true
                    end
                end
                if type(firesignal) == "function" and pcall(firesignal, s) then return true end
            end
        end
        return false
    end
    local function dsRestore()
        DS.gen = DS.gen + 1
        local st = deathSetting() or DS.setting
        if st and DS.orig ~= nil then
            pcall(function() st.Value = DS.orig end)
        end
        DS.orig, DS.setting = nil, nil
    end

    -- ------------------------------------------------------- Lista de jogadores
    local function getPlayerList()
        if PL.mod then return PL.mod end
        local ok, m = pcall(function() return require(RS.Modules.Utilities.PlayerList) end)
        if ok and type(m) == "table" then PL.mod = m end
        return PL.mod
    end
    -- em partida = personagem em Players.Survivors ou Players.Killers (lobby = Spectating)
    local function inMatch()
        local ch = lp.Character
        local folder = ch and ch.Parent
        return folder ~= nil and (folder.Name == "Survivors" or folder.Name == "Killers")
    end
    local function lobbyNotice()
        local ok, e = pcall(function()
            local pg = gui()
            if not pg then return end
            local old = pg:FindFirstChild("VisionXNotify")
            if old then old:Destroy() end
            local function new(class, props, parent)
                local o = Instance.new(class)
                for k, v in pairs(props) do o[k] = v end
                o.Parent = parent
                return o
            end
            -- cores seguem o tema do menu (natal = vermelho, original = roxo)
            local natal = not (M.Theme and M.Theme.natal == false)
            local accent = natal and Color3.fromRGB(255, 36, 66) or Color3.fromRGB(168, 85, 247)
            local mono = M.Theme and M.Theme.mono
            if mono then accent = Color3.new(1, 1, 1) end
            local sg = new("ScreenGui", { Name = "VisionXNotify", ResetOnSpawn = false, DisplayOrder = 1000 }, pg)
            local card = new("Frame", {
                AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, 280, 1, -8), Size = UDim2.fromOffset(236, 48),
                BackgroundColor3 = mono and Color3.fromRGB(14, 14, 14)
                    or (natal and Color3.fromRGB(27, 6, 12) or Color3.fromRGB(18, 11, 30)), BorderSizePixel = 0,
            }, sg)
            new("UICorner", { CornerRadius = UDim.new(0, 10) }, card)
            new("UIStroke", { Color = accent, Thickness = 1.2 }, card)
            local img = new("ImageLabel", {
                Position = UDim2.fromOffset(9, 8), Size = UDim2.fromOffset(30, 30), BackgroundTransparency = 1,
                ScaleType = Enum.ScaleType.Fit,
            }, card)
            -- "!" de reserva enquanto a imagem nao carrega
            local mark = new("TextLabel", {
                Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "!",
                Font = Enum.Font.GothamBlack, TextSize = 30, TextColor3 = Color3.new(1, 1, 1),
            }, img)
            task.spawn(function()
                local id = "105683254844063"
                local list = { "rbxassetid://" .. id, "rbxthumb://type=Asset&id=" .. id .. "&w=150&h=150" }
                -- se o ID for de um decal, a textura real esta dentro dele
                local okO, objs = pcall(function() return game:GetObjects("rbxassetid://" .. id) end)
                if okO and objs and objs[1] and objs[1]:IsA("Decal") then
                    table.insert(list, 1, objs[1].Texture)
                end
                for _, src in ipairs(list) do
                    if not img.Parent then return end
                    img.Image = src
                    for _ = 1, 6 do
                        task.wait(0.1)
                        if img.IsLoaded then mark.Visible = false return end
                    end
                end
                img.Image = ""
            end)
            local function label(txt, y, size, font, color)
                new("TextLabel", {
                    Position = UDim2.fromOffset(47, y), Size = UDim2.new(1, -54, 0, 14), BackgroundTransparency = 1,
                    Text = txt, TextSize = size, Font = font, TextColor3 = color,
                    TextXAlignment = Enum.TextXAlignment.Left,
                }, card)
            end
            label("Nao disponivel no lobby", 9, 11, Enum.Font.GothamBold, Color3.fromRGB(247, 242, 255))
            label("Ative somente em partida", 24, 10, Enum.Font.GothamMedium, mono and Color3.fromRGB(160, 160, 160)
                or (natal and Color3.fromRGB(220, 160, 170) or Color3.fromRGB(175, 165, 200)))
            local line = new("Frame", {
                Position = UDim2.new(0, 10, 1, -6), Size = UDim2.new(1, -20, 0, 3),
                BackgroundColor3 = accent, BorderSizePixel = 0,
            }, card)
            new("UICorner", { CornerRadius = UDim.new(0, 2) }, line)
            local shown = UDim2.new(1, -8, 1, -8)
            local okT = pcall(function()
                local tweens = game:GetService("TweenService")
                tweens:Create(card, TweenInfo.new(0.25, Enum.EasingStyle.Quad), { Position = shown }):Play()
                tweens:Create(line, TweenInfo.new(3, Enum.EasingStyle.Linear), { Size = UDim2.new(0, 0, 0, 3) }):Play()
            end)
            if not okT then card.Position = shown end
            task.delay(3, function() sg:Destroy() end)
        end)
        if not ok then warn("[VisionX Aviso] " .. tostring(e)) end
        return "Nao e possivel ativar no lobby, somente em partida"
    end
    local function plStop()
        if not PL.conn then return end
        PL.conn:Disconnect()
        PL.conn = nil
        local m = PL.mod
        -- no lobby nao mexe na lista (quem controla la e o jogo)
        if m and inMatch() then
            task.spawn(function() pcall(function() m:TogglePlayerList(false, true) end) end)
        end
    end

    -- ------------------------------------------------------- Fim de partida
    local function closeEnd(scr)
        local b = scr:FindFirstChild("Return", true)
        if b and type(firesignal) == "function" then
            pcall(firesignal, b.MouseButton1Click)
        end
    end
    local function ecStop()
        if EC.conn then EC.conn:Disconnect() EC.conn = nil end
    end

    -- ------------------------------------------------------- Pulo
    local function jpRestore()
        if JP.conn then JP.conn:Disconnect() JP.conn = nil end
        for h, v in pairs(JP.orig) do
            pcall(function()
                if h.Parent then
                    h.JumpPower = v.power
                    h.JumpHeight = v.height
                end
            end)
            JP.orig[h] = nil
        end
    end
    local function jpApply()
        local ch = lp.Character
        local h = ch and ch:FindFirstChildOfClass("Humanoid")
        if not h then return end
        if JP.orig[h] == nil then
            JP.orig[h] = { power = h.JumpPower, height = h.JumpHeight }
        end
        if h.JumpPower ~= 50 then h.JumpPower = 50 end
        if h.JumpHeight < 7.2 and h.UseJumpPower == false then h.JumpHeight = 7.2 end
    end

    -- ------------------------------------------------------- Reset
    local function arStop()
        if AR.conn then AR.conn:Disconnect() AR.conn = nil end
    end

    -- ------------------------------------------------------- Chat
    local function chEnforce()
        if not CH.cfg or not CH.cfg.Parent then
            CH.cfg = TCS:FindFirstChildOfClass("ChatWindowConfiguration")
        end
        local c = CH.cfg
        if c then
            if CH.orig == nil then CH.orig = c.Enabled end
            if c.Enabled ~= true then c.Enabled = true end
        end
    end
    local function chStop()
        if CH.sigConn then CH.sigConn:Disconnect() CH.sigConn = nil end
        if CH.addConn then CH.addConn:Disconnect() CH.addConn = nil end
        local c = CH.cfg
        if c and c.Parent and CH.orig ~= nil then
            pcall(function() c.Enabled = CH.orig end)
        end
        CH.cfg, CH.orig = nil, nil
    end
    local function chBind()
        if CH.sigConn then CH.sigConn:Disconnect() CH.sigConn = nil end
        if CH.cfg then
            CH.sigConn = VXC(CH.cfg:GetPropertyChangedSignal("Enabled"), function()
                if on("TurnOnChat") then chEnforce() end
            end)
        end
    end

    -- ------------------------------------------------------- Sidebar
    local function sbModule()
        if SB.mod then return SB.mod end
        local ok, m = pcall(function()
            local h = RS.Systems.Player.UI.SidebarHandler
            return require(h)
        end)
        if ok and type(m) == "table" then SB.mod = m end
        return SB.mod
    end
    local function sbFrame()
        local pg = gui()
        local mu = pg and pg:FindFirstChild("MainUI")
        return mu and mu:FindFirstChild("Sidebar")
    end
    local function sbStop()
        if not SB.conn then return end
        SB.conn:Disconnect()
        SB.conn = nil
        -- no lobby a barra e do jogo: nao esconder
        if not inMatch() then return end
        local f = sbFrame()
        if f then pcall(function() f.Visible = false end) end
        -- em task separada: se o modulo do jogo travar, o botao continua respondendo
        task.spawn(function()
            local m = sbModule()
            if m then pcall(function() m:ToggleSidebarButtons(false) end) end
        end)
    end

    SV.register({
        S = {
            ut_afk_secs = 55,
        },
        F = {
            AntiAFKKill = {
                start = function()
                    afkStop()
                    AFK.lastPos, AFK.lastMove, AFK.nextCheck = nil, os.clock(), 0
                    AFK.conn = VXC(RunService.Heartbeat, function()
                        if not on("AntiAFKKill") then return end
                        local now = os.clock()
                        if now < AFK.nextCheck then return end
                        AFK.nextCheck = now + 1
                        local ok, e = pcall(function()
                            local ch = lp.Character
                            local h = ch and ch:FindFirstChildOfClass("Humanoid")
                            local r = ch and ch:FindFirstChild("HumanoidRootPart")
                            if r and h and h.Health > 0 and ch.Parent and ch.Parent.Name ~= "Spectating" then
                                if not AFK.lastPos or (r.Position - AFK.lastPos).Magnitude > 0.05 then
                                    AFK.lastPos, AFK.lastMove = r.Position, now
                                elseif now - AFK.lastMove >= SV.S.ut_afk_secs then
                                    h:MoveTo(r.Position + Vector3.new(0, 0, 0.1))
                                    AFK.lastMove = now
                                end
                            else
                                AFK.lastPos, AFK.lastMove = nil, now
                            end
                        end)
                        if not ok then sig("Utilidades", e) end
                    end)
                    return true
                end,
                stop = function() afkStop() end,
            },

            AutoGhostRiddles = {
                start = function()
                    if GH.hooked then return true end
                    if type(hookfunction) ~= "function" then return false, "executor sem hookfunction" end
                    local ok, mod = pcall(function()
                        return require(RS.Systems.Player.Frontend.GameBinders.YoricksGhostClientBinder)
                    end)
                    if not ok or type(mod) ~= "table" then return false, "modulo do fantasma nao encontrado" end
                    if type(mod.__talk) ~= "function" or type(mod.__displayResponseUI) ~= "function" then
                        return false, "funcoes do fantasma nao encontradas"
                    end
                    local ok2, e2 = pcall(function()
                        local oldTalk
                        oldTalk = hookfunction(mod.__talk, function(self, txt, ...)
                            if type(txt) == "string" and txt:find("Who amongst these poor souls", 1, true) then
                                GH.text, GH.textAt = txt, os.clock()
                            end
                            return oldTalk(self, txt, ...)
                        end)
                        local oldDisp
                        oldDisp = hookfunction(mod.__displayResponseUI, function(self, gen, options, ...)
                            local res = oldDisp(self, gen, options, ...)
                            if on("AutoGhostRiddles") and type(options) == "table" then
                                local t0 = os.clock()
                                local opts = table.clone(options)
                                task.spawn(function()
                                    while on("AutoGhostRiddles") and os.clock() - t0 < 1.25 and GH.textAt < t0 - 0.1 do
                                        task.wait(0.02)
                                    end
                                    if not on("AutoGhostRiddles") then return end
                                    local q = GH.textAt >= t0 - 0.1 and GH.text or nil
                                    local ans = q and RIDDLES[normalize(q)] or nil
                                    local count, idx = 0, nil
                                    if ans then
                                        for i, o in ipairs(opts) do
                                            if ans[normalize(o)] then
                                                count = count + 1
                                                idx = i
                                            end
                                        end
                                    end
                                    if count ~= 1 then idx = nil end
                                    if idx and self.__activeChannel and self.__activeChannel.Generation == gen then
                                        pcall(function() self:__giveAnswer(idx) end)
                                    end
                                end)
                            end
                            return res
                        end)
                    end)
                    if not ok2 then return false, "falha no hook: " .. tostring(e2) end
                    GH.hooked = true
                    return true
                end,
                -- o hook fica instalado (passa direto) e so age enquanto o recurso estiver ligado
                stop = function() GH.text, GH.textAt = nil, 0 end,
            },

            SkipDeathScreen = {
                start = function()
                    dsRestore()
                    local st = deathSetting()
                    if st then
                        DS.setting = st
                        DS.orig = st.Value
                        pcall(function() st.Value = "Lobby" end)
                    end
                    DS.gen = DS.gen + 1
                    local my = DS.gen
                    task.spawn(function()
                        while on("SkipDeathScreen") and my == DS.gen do
                            local ok, e = pcall(function()
                                local s2 = deathSetting()
                                if s2 then
                                    if DS.orig == nil then DS.setting, DS.orig = s2, s2.Value end
                                    if s2.Value ~= "Lobby" then s2.Value = "Lobby" end
                                end
                                local g = findDeathGui()
                                local lobby = g and g:FindFirstChild("Lobby")
                                if lobby and lobby:IsA("GuiButton") and not lobby:GetAttribute("VisionXSV_ds") then
                                    lobby:SetAttribute("VisionXSV_ds", true)
                                    pressButton(lobby)
                                end
                            end)
                            if not ok then sig("Utilidades", e) end
                            task.wait(0.5)
                        end
                    end)
                    return true
                end,
                stop = function() dsRestore() end,
            },

            AlwaysShowPlayerList = {
                start = function()
                    plStop()
                    if not inMatch() then return false, lobbyNotice() end
                    local m = getPlayerList()
                    if not m then return false, "modulo PlayerList nao encontrado" end
                    PL.nextCheck = 0
                    PL.conn = VXC(RunService.Heartbeat, function()
                        if not on("AlwaysShowPlayerList") then return end
                        local now = os.clock()
                        if now < PL.nextCheck then return end
                        PL.nextCheck = now + 0.5
                        if not inMatch() then return end -- pausa no lobby
                        task.spawn(function()
                            pcall(function()
                                if not m.ListEnabled then m:TogglePlayerList(true, true) end
                            end)
                        end)
                    end)
                    return true
                end,
                stop = function() plStop() end,
            },

            AutoCloseEndScreen = {
                start = function()
                    ecStop()
                    if type(firesignal) ~= "function" then return false, "executor sem firesignal" end
                    local pg = gui()
                    if not pg then return false, "PlayerGui indisponivel" end
                    for _, c in ipairs(pg:GetChildren()) do
                        if c.Name == "EndScreen" then
                            task.delay(0.1, function()
                                if on("AutoCloseEndScreen") and c.Parent then closeEnd(c) end
                            end)
                        end
                    end
                    EC.conn = VXC(pg.ChildAdded, function(c)
                        if c.Name == "EndScreen" then
                            task.delay(0.2, function()
                                if on("AutoCloseEndScreen") and c.Parent then closeEnd(c) end
                            end)
                        end
                    end)
                    return true
                end,
                stop = function() ecStop() end,
            },

            TurnOnChat = {
                start = function()
                    chStop()
                    chEnforce()
                    chBind()
                    CH.addConn = VXC(TCS.ChildAdded, function(c)
                        if c:IsA("ChatWindowConfiguration") and on("TurnOnChat") then
                            CH.cfg = c
                            chEnforce()
                            chBind()
                        end
                    end)
                    return true
                end,
                stop = function() chStop() end,
            },

            EnableSidebar = {
                start = function()
                    sbStop()
                    if not inMatch() then return false, lobbyNotice() end
                    SB.nextCheck = 0
                    SB.conn = VXC(RunService.Heartbeat, function()
                        if not on("EnableSidebar") then return end
                        local now = os.clock()
                        if now < SB.nextCheck then return end
                        SB.nextCheck = now + 0.2
                        if not inMatch() then return end -- pausa no lobby
                        local f = sbFrame()
                        if f and f.Visible ~= true then f.Visible = true end
                        if not SB.busy then
                            SB.busy = true
                            task.spawn(function()
                                local m = sbModule()
                                if m then pcall(function() m:ToggleSidebarButtons(true) end) end
                                SB.busy = false
                            end)
                        end
                    end)
                    return true
                end,
                stop = function() sbStop() end,
            },

            TurnOnJump = {
                start = function()
                    jpRestore()
                    JP.nextCheck = 0
                    pcall(jpApply)
                    JP.conn = VXC(RunService.Heartbeat, function()
                        if not on("TurnOnJump") then return end
                        local now = os.clock()
                        if now < JP.nextCheck then return end
                        JP.nextCheck = now + 0.5
                        pcall(jpApply)
                    end)
                    return true
                end,
                stop = function() jpRestore() end,
            },

            AllowReset = {
                start = function()
                    arStop()
                    local function unlock()
                        pcall(function() StarterGui:SetCore("ResetButtonCallback", true) end)
                    end
                    unlock()
                    AR.nextCheck = 0
                    AR.conn = VXC(RunService.Heartbeat, function()
                        if not on("AllowReset") then return end
                        local now = os.clock()
                        if now < AR.nextCheck then return end
                        AR.nextCheck = now + 1
                        unlock()
                    end)
                    return true
                end,
                stop = function() arStop() end,
            },
        },
        spec = {
            tab = "Utilidades",
            cards = {
                { title = "Utilidades", col = 1, open = true, items = {
                    { t = "feature", key = "AntiAFKKill", label = "Anti AFK Kill", desc = "Evita a morte por AFK (60s)" },
                    { t = "slider", key = "ut_afk_secs", label = "Mover apos", min = 20, max = 55, step = 1, suffix = "s" },
                    { t = "feature", key = "AutoGhostRiddles", label = "Auto Charadas Fantasma", desc = "Responde as charadas do Yorick" },
                    { t = "feature", key = "SkipDeathScreen", label = "Pular tela de morte", desc = "Vai direto p/ espectar" },
                    { t = "feature", key = "AutoCloseEndScreen", label = "Fechar tela de fim", desc = "Fecha o EndScreen sozinho" },
                    { t = "feature", key = "TurnOnJump", label = "Ativar pulo", desc = "Forca JumpPower 50" },
                    { t = "feature", key = "AllowReset", label = "Permitir resetar", desc = "Mantem o botao de reset" },
                } },
                { title = "Interface", col = 2, open = true, items = {
                    { t = "feature", key = "AlwaysShowPlayerList", label = "Lista sempre visivel", desc = "Mantem a lista de jogadores" },
                    { t = "feature", key = "TurnOnChat", label = "Ativar chat", desc = "Forca o chat ligado" },
                    { t = "feature", key = "EnableSidebar", label = "Mostrar barra lateral", desc = "Forca a sidebar visivel" },
                } },
            },
        },
        diagnose = function()
            return string.format("AFK=%s Riddles=%s(hook=%s) Morte=%s Lista=%s Fim=%s Pulo=%s Reset=%s Chat=%s Sidebar=%s",
                tostring(on("AntiAFKKill")), tostring(on("AutoGhostRiddles")), tostring(GH.hooked),
                tostring(on("SkipDeathScreen")), tostring(on("AlwaysShowPlayerList")), tostring(on("AutoCloseEndScreen")),
                tostring(on("TurnOnJump")), tostring(on("AllowReset")), tostring(on("TurnOnChat")), tostring(on("EnableSidebar")))
        end,
    })
end

Misc.__names[#Misc.__names + 1] = "Privacidade"
Misc.__mods[#Misc.__mods + 1] = function(SV)
    local lp = Players.LocalPlayer
    local RS = game:GetService("ReplicatedStorage")
    local WS = workspace

    local HIDE_TEXT = "Anonimo"
    local STAFF_GROUP = 33548380
    local STAFF_ROLES = {
        { "Forsaken Developer", "pv_staff_dev" },
        { "Forsaken Head Moderator", "pv_staff_head" },
        { "Forsaken Moderator", "pv_staff_mod" },
        { "Forsaken Contributor", "pv_staff_contrib" },
        { "Forsaken Tester", "pv_staff_tester" },
        { "Member", "pv_staff_member" },
    }
    local STATS = {
        { "pv_sc_kw", "Stat:KillerWins" },
        { "pv_sc_sw", "Stat:SurvivorWins" },
        { "pv_sc_k", "Stat:Kills" },
        { "pv_sc_obj", "Stat:ObjectivesCompleted" },
        { "pv_sc_time", "Stat:TimePlayed" },
    }

    -- estado de cada recurso (tudo aqui dentro para nao criar locals demais)
    local SD = { times = {}, conns = {}, pconns = {}, gui = nil, hb = nil }
    local HN = { gen = 0, conns = {}, tc = {}, orig = setmetatable({}, { __mode = "k" }), last = setmetatable({}, { __mode = "k" }),
        img = setmetatable({}, { __mode = "k" }), names = {}, busy = false, hb = nil, tick = 0 }
    local CS = { hb = nil, orig = setmetatable({}, { __mode = "k" }), set = setmetatable({}, { __mode = "k" }), silenced = setmetatable({}, { __mode = "k" }) }
    local SC = { mod = nil, orig = nil, wrap = nil }
    local GH = { hb = nil, parts = setmetatable({}, { __mode = "k" }) }
    local TM = { hb = nil, orig = setmetatable({}, { __mode = "k" }) }
    local FI = { hb = nil, actors = nil, orig = nil, had = false }
    local FC = { hb = nil, track = nil, anim = nil }
    local ST = { active = false, conn = nil }
    local DV = { hb = nil, orig = nil, sent = nil }
    local NET = { lib = nil, rawOrig = nil, wrap = nil, flags = {} }

    local function esc(s) return (s:gsub("%p", "%%%0")) end

    -- Heartbeat com intervalo; erros vao para SV.err
    local function every(period, tag, fn)
        local acc = period
        return VXC(RunService.Heartbeat, function(dt)
            acc = acc + dt
            if acc < period then return end
            acc = 0
            local ok, e = pcall(fn)
            if not ok then SV.err(tag, e) end
        end)
    end

    local function dc(c) if c then pcall(function() c:Disconnect() end) end end
    local function dcList(t)
        for i = #t, 1, -1 do dc(t[i]) t[i] = nil end
    end

    local function playerGui() return lp:FindFirstChildOfClass("PlayerGui") or lp:FindFirstChild("PlayerGui") end

    -- ------------------------------------------------------------ rede (Network)
    local function findNet()
        if NET.lib then return NET.lib end
        local mods = RS:FindFirstChild("Modules")
        if not mods then return nil end
        local cand = {}
        local direct = mods:FindFirstChild("Network")
        if direct then cand[#cand + 1] = direct end
        for _, d in ipairs(mods:GetDescendants()) do
            if d.Name == "Network" and d:IsA("ModuleScript") then cand[#cand + 1] = d end
        end
        for _, m in ipairs(cand) do
            if m:IsA("ModuleScript") then
                local ok, t = pcall(require, m)
                if ok and type(t) == "table" and type(t.FireServerConnection) == "function" then
                    NET.lib = t
                    return t
                end
            end
        end
        return nil
    end

    local function netAcquire(flag)
        local lib = findNet()
        if not lib then return false, "Network nao encontrado" end
        if not NET.wrap then
            NET.rawOrig = rawget(lib, "FireServerConnection")
            local orig = lib.FireServerConnection
            NET.wrap = function(self, name, kind, ...)
                if name == "SetSpectateTarget" and NET.flags.spec and select("#", ...) > 0 and (...) ~= nil then
                    return nil
                end
                if name == "FootSP" and NET.flags.foot then return nil end
                return orig(self, name, kind, ...)
            end
            lib.FireServerConnection = NET.wrap
        end
        NET.flags[flag] = true
        return true
    end

    local function netRelease(flag)
        NET.flags[flag] = nil
        if next(NET.flags) ~= nil then return end
        local lib = NET.lib
        if lib and NET.wrap then
            pcall(function()
                if lib.FireServerConnection == NET.wrap then lib.FireServerConnection = NET.rawOrig end
            end)
        end
        NET.wrap = nil
        NET.rawOrig = nil
    end

    -- ------------------------------------------------------------ Spectate Detector
    local function destroyPanel()
        dcList(SD.pconns)
        if SD.gui then pcall(function() SD.gui:Destroy() end) SD.gui = nil end
    end

    local SIZES = { Pequeno = { 14, 8 }, Mini = { 11, 6 }, Micro = { 9, 5 } }
    local function sizeOf() return SIZES[SV.S.pv_sd_size] or SIZES.Mini end

    local function buildPanel()
        local g = VXI("ScreenGui")
        g.Name = "CursedsakenSpectators"
        g.ResetOnSpawn = false
        g.DisplayOrder = 90
        local ok = pcall(function()
            g.Parent = (type(gethui) == "function" and gethui()) or game:GetService("CoreGui")
        end)
        if not ok or not g.Parent then
            local pg = playerGui()
            if not pg then g:Destroy() return nil end
            g.Parent = pg
        end
        -- painel minusculo, sem fundo: so a bolinha (e a lista, se ligada). Arrastavel.
        local f = Instance.new("Frame")
        f.Name = "Panel"
        local px, py = tonumber(SV.S.pv_sd_px) or -1, tonumber(SV.S.pv_sd_py) or -1
        if px >= 0 and py >= 0 then
            f.Position = UDim2.fromScale(px, py)
        else
            f.Position = UDim2.new(0.583, 0, 0, 16)   -- ao lado direito do timer da rodada
        end
        local scl = Instance.new("UIScale")
        scl.Name = "Scale"
        scl.Parent = f
        local mvStroke = Instance.new("UIStroke")
        mvStroke.Name = "MoveStroke"
        mvStroke.Color = Color3.fromRGB(255, 224, 102)
        mvStroke.Thickness = 1
        mvStroke.Enabled = false
        mvStroke.Parent = f
        f.Size = UDim2.fromOffset(10, 10)
        f.AutomaticSize = Enum.AutomaticSize.XY
        f.BackgroundTransparency = 1
        f.BorderSizePixel = 0
        f.Active = true
        f.Visible = false
        f.Parent = g
        local lay = Instance.new("UIListLayout", f)
        lay.Padding = UDim.new(0, 3)
        lay.SortOrder = Enum.SortOrder.LayoutOrder
        lay.HorizontalAlignment = Enum.HorizontalAlignment.Left

        local dragging, dragInput, startPos, startUi = false, nil, nil, nil
        SD.pconns[#SD.pconns + 1] = f.InputBegan:Connect(function(i)
            if not SV.S.pv_sd_move then return end
            if i.UserInputType ~= Enum.UserInputType.MouseButton1 and i.UserInputType ~= Enum.UserInputType.Touch then return end
            dragging, startPos, startUi = true, i.Position, f.Position
            local ec
            ec = i.Changed:Connect(function()
                if i.UserInputState == Enum.UserInputState.End then
                    dragging = false
                    if ec then ec:Disconnect() end
                    pcall(function()
                        -- salva pela propria Position: AbsolutePosition nao conta a barra do topo
                        -- do Roblox, e era isso que fazia o painel subir ao soltar
                        local area, p = g.AbsoluteSize, f.Position
                        if area.X > 0 and area.Y > 0 then
                            SV.S.pv_sd_px = math.clamp(p.X.Scale + p.X.Offset / area.X, 0, 0.98)
                            SV.S.pv_sd_py = math.clamp(p.Y.Scale + p.Y.Offset / area.Y, 0, 0.98)
                            f.Position = UDim2.fromScale(SV.S.pv_sd_px, SV.S.pv_sd_py)
                            if SV.save then SV.save() end
                        end
                    end)
                end
            end)
        end)
        SD.pconns[#SD.pconns + 1] = f.InputChanged:Connect(function(i)
            if i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch then
                dragInput = i
            end
        end)
        SD.pconns[#SD.pconns + 1] = VXC(UserInputService.InputChanged, function(i)
            if not dragging or i ~= dragInput or not startPos or not startUi then return end
            local d = i.Position - startPos
            f.Position = UDim2.new(startUi.X.Scale, startUi.X.Offset + d.X, startUi.Y.Scale, startUi.Y.Offset + d.Y)
        end)

        local pill = Instance.new("Frame")
        pill.Name = "Pill"
        pill.LayoutOrder = 0
        pill.Size = UDim2.fromOffset(10, 10)
        pill.AutomaticSize = Enum.AutomaticSize.XY
        pill.BackgroundColor3 = Color3.fromRGB(11, 6, 20)
        pill.BackgroundTransparency = 0.45
        pill.BorderSizePixel = 0
        pill.Parent = f
        Instance.new("UICorner", pill).CornerRadius = UDim.new(0, 8)
        local pp = Instance.new("UIPadding", pill)
        pp.PaddingTop, pp.PaddingBottom = UDim.new(0, 2), UDim.new(0, 2)
        pp.PaddingLeft, pp.PaddingRight = UDim.new(0, 6), UDim.new(0, 6)
        local pl2 = Instance.new("UIListLayout", pill)
        pl2.FillDirection = Enum.FillDirection.Horizontal
        pl2.VerticalAlignment = Enum.VerticalAlignment.Center
        pl2.Padding = UDim.new(0, 4)
        local dot = Instance.new("Frame")
        dot.Name = "Dot"
        dot.LayoutOrder = 1
        dot.Size = UDim2.fromOffset(6, 6)
        dot.BackgroundColor3 = Color3.fromRGB(255, 77, 106)
        dot.BorderSizePixel = 0
        dot.Parent = pill
        Instance.new("UICorner", dot).CornerRadius = UDim.new(1, 0)
        local cnt = Instance.new("TextLabel")
        cnt.Name = "Count"
        cnt.LayoutOrder = 2
        cnt.Size = UDim2.fromOffset(8, 12)
        cnt.AutomaticSize = Enum.AutomaticSize.X
        cnt.BackgroundTransparency = 1
        cnt.FontFace = VXFont.Bold
        cnt.TextSize = 11
        cnt.TextColor3 = Color3.fromRGB(255, 255, 255)
        cnt.TextTransparency = 0.1
        cnt.Parent = pill

        local names = Instance.new("Frame")
        names.Name = "Names"
        names.LayoutOrder = 1
        names.Size = UDim2.fromOffset(10, 10)
        names.AutomaticSize = Enum.AutomaticSize.XY
        names.BackgroundColor3 = Color3.fromRGB(11, 6, 20)
        names.BackgroundTransparency = 0.45
        names.BorderSizePixel = 0
        names.Parent = f
        Instance.new("UICorner", names).CornerRadius = UDim.new(0, 6)
        local np = Instance.new("UIPadding", names)
        np.PaddingTop, np.PaddingBottom = UDim.new(0, 2), UDim.new(0, 2)
        np.PaddingLeft, np.PaddingRight = UDim.new(0, 6), UDim.new(0, 6)
        local nl = Instance.new("UIListLayout", names)
        nl.SortOrder = Enum.SortOrder.LayoutOrder
        SD.gui = g
        return g
    end

    local function updatePanel()
        local list = {}
        for pl in pairs(SD.times) do
            if pl.Parent and pl.Parent:IsA("Players") then list[#list + 1] = pl else SD.times[pl] = nil end
        end
        table.sort(list, function(a, b) return (SD.times[a] or 0) < (SD.times[b] or 0) end)
        local S = SV.S
        local showDot, showNames = S.pv_sd_dot ~= false, S.pv_sd_names == true
        local panel = SD.gui and SD.gui:FindFirstChild("Panel")
        local preview = S.pv_sd_move == true and #list == 0
        if (#list == 0 and not preview) or not (showDot or showNames) then
            if panel then panel.Visible = false end
            return
        end
        if not SD.gui then
            if not buildPanel() then return end
            panel = SD.gui:FindFirstChild("Panel")
        end
        if not panel then return end
        local ts, dotSz = sizeOf()[1], sizeOf()[2]
        panel.Visible = true
        panel.Active = S.pv_sd_move == true
        local sc, ms = panel:FindFirstChild("Scale"), panel:FindFirstChild("MoveStroke")
        if sc then sc.Scale = math.clamp((tonumber(S.pv_sd_scale) or 100) / 100, 0.5, 2.5) end
        if ms then ms.Enabled = S.pv_sd_move == true end
        -- no modo mover sem ninguem assistindo, mostra um exemplo para voce posicionar
        local rows = {}
        if preview then
            rows = { { "Exemplo", 75 }, { "Jogador", 12 } }
        else
            for _, pl in ipairs(list) do
                rows[#rows + 1] = { string.sub(pl.DisplayName, 1, 14), math.max(0, math.floor(os.clock() - (SD.times[pl] or os.clock()))), pl }
            end
        end
        local pill, names = panel:FindFirstChild("Pill"), panel:FindFirstChild("Names")
        if pill then
            pill.Visible = showDot
            local cnt, dot = pill:FindFirstChild("Count"), pill:FindFirstChild("Dot")
            if cnt then cnt.Text = tostring(#rows) cnt.TextSize = ts end
            if dot then dot.Size = UDim2.fromOffset(dotSz, dotSz) end
            if SD.flash and dot and S.pv_sd_flash ~= false then
                SD.flash = false
                task.spawn(function()
                    for _ = 1, 2 do
                        pcall(function() dot.BackgroundTransparency = 1 end)
                        task.wait(0.15)
                        pcall(function() dot.BackgroundTransparency = 0 end)
                        task.wait(0.15)
                    end
                end)
            end
        end
        if names then
            names.Visible = showNames
            for _, ch in ipairs(names:GetChildren()) do
                if ch:GetAttribute("SpectatorRow") then ch:Destroy() end
            end
            if showNames then
                local maxN = math.clamp(math.floor(tonumber(S.pv_sd_max) or 3), 1, 5)
                for i = 1, math.min(#rows, maxN) do
                    local row = rows[i]
                    local r = Instance.new("TextLabel")
                    r.Name = "Spectator_" .. i
                    r:SetAttribute("SpectatorRow", true)
                    r.LayoutOrder = i
                    r.Size = UDim2.fromOffset(10, ts + 3)
                    r.AutomaticSize = Enum.AutomaticSize.X
                    r.BackgroundTransparency = 1
                    r.FontFace = VXFont.Regular
                    r.TextSize = ts
                    r.TextColor3 = Color3.fromRGB(235, 228, 250)
                    r.TextXAlignment = Enum.TextXAlignment.Left
                    local secs = row[2]
                    local t = secs >= 60 and string.format("%d:%02d", secs // 60, secs % 60) or (secs .. "s")
                    r.Text = row[1] .. "  " .. t
                    r.Parent = names
                end
                if #rows > maxN then
                    local r = Instance.new("TextLabel")
                    r.Name = "Spectator_more"
                    r:SetAttribute("SpectatorRow", true)
                    r.LayoutOrder = 99
                    r.Size = UDim2.fromOffset(10, ts + 3)
                    r.AutomaticSize = Enum.AutomaticSize.X
                    r.BackgroundTransparency = 1
                    r.FontFace = VXFont.Regular
                    r.TextSize = ts
                    r.TextColor3 = Color3.fromRGB(190, 170, 225)
                    r.TextXAlignment = Enum.TextXAlignment.Left
                    r.Text = "+" .. (#rows - maxN)
                    r.Parent = names
                end
            end
        end
    end

    local function sdStop()
        dc(SD.hb) SD.hb = nil
        dcList(SD.conns)
        SD.times = {}
        destroyPanel()
    end

    -- ------------------------------------------------------------ Hide Name
    local TEXT_CLASSES = { TextLabel = true, TextButton = true, TextBox = true }
    local IMG_CLASSES = { ImageLabel = true, ImageButton = true }

    local function refreshNames()
        local set, arr = {}, {}
        for _, pl in ipairs(Players:GetPlayers()) do
            for _, n in ipairs({ pl.Name, pl.DisplayName }) do
                if type(n) == "string" and #n >= 3 and not set[n] then
                    set[n] = true
                    arr[#arr + 1] = n
                end
            end
        end
        table.sort(arr, function(a, b) return #a > #b end)
        HN.names = arr
    end

    local function isSpecEl(el)
        return (el.Name == "Username" or el.Name == "ActorName") and el.Parent and el.Parent.Name == "Spectate"
    end

    local function replaceText(el)
        if HN.busy then return end
        local t = el.Text
        if t == "" or t == HN.last[el] then return end
        if CS.hb and isSpecEl(el) then return end
        local new, changed = t, false
        for _, n in ipairs(HN.names) do
            if new:find(n, 1, true) then
                new = new:gsub(esc(n), HIDE_TEXT)
                changed = true
            end
        end
        if changed then
            HN.orig[el] = t
            HN.last[el] = new
            HN.busy = true
            pcall(function() el.Text = new end)
            HN.busy = false
        end
    end

    local function hookText(el)
        if HN.tc[el] then return end
        HN.tc[el] = VXC(el:GetPropertyChangedSignal("Text"), function() replaceText(el) end)
        replaceText(el)
    end

    local function hideAvatar(el)
        if HN.img[el] ~= nil then return end
        local im = el.Image
        if im ~= "" and im:find("type=AvatarHeadShot", 1, true) then
            HN.img[el] = im
            el.Image = ""
        end
    end

    local function hnScan(gen)
        if HN.scanning == gen then return end -- a anterior ainda nao terminou
        HN.scanning = gen
        local pg = playerGui()
        if not pg then return end
        local n = 0
        -- o menu VisionX fica fora do PlayerGui, entao e varrido junto
        local all = pg:GetDescendants()
        if screenGui and not screenGui:IsDescendantOf(pg) then
            for _, d in ipairs(screenGui:GetDescendants()) do all[#all + 1] = d end
        end
        for _, d in ipairs(all) do
            if gen ~= HN.gen then return end
            if TEXT_CLASSES[d.ClassName] then hookText(d)
            elseif IMG_CLASSES[d.ClassName] then hideAvatar(d) end
            n = n + 1
            if n % 150 == 0 then task.wait() end
        end
        if HN.scanning == gen then HN.scanning = nil end
    end

    local function hnStop()
        HN.gen = HN.gen + 1
        HN.scanning = nil
        dc(HN.hb) HN.hb = nil
        dcList(HN.conns)
        for el, c in pairs(HN.tc) do dc(c) HN.tc[el] = nil end
        for el, t in pairs(HN.orig) do
            pcall(function()
                if el.Parent and el.Text == HN.last[el] then el.Text = t end
            end)
            HN.orig[el] = nil
        end
        for el, im in pairs(HN.img) do
            pcall(function() if el.Parent then el.Image = im end end)
            HN.img[el] = nil
        end
        HN.last = setmetatable({}, { __mode = "k" })
        HN.busy = false
        HN.names = {}
    end

    -- ------------------------------------------------------------ Custom Spectate Username
    local function specElements()
        local pg = playerGui()
        local mu = pg and pg:FindFirstChild("MainUI")
        local sp = mu and mu:FindFirstChild("Spectate")
        if not sp then return nil end
        return sp:FindFirstChild("Username")
    end

    local function silence(el)
        if CS.silenced[el] or type(getconnections) ~= "function" then return end
        local list = {}
        pcall(function()
            for _, sig in ipairs({ el.Changed, el:GetPropertyChangedSignal("Text") }) do
                for _, c in ipairs(getconnections(sig)) do
                    if c.Disable then c:Disable() list[#list + 1] = c end
                end
            end
        end)
        CS.silenced[el] = list
    end

    local function csStep()
        local el = specElements()
        if not el then return end
        silence(el)
        local want = SV.S.pv_spec_name
        if el.Text ~= want then
            if CS.set[el] == nil then CS.orig[el] = el.Text end
            el.Text = want
            CS.set[el] = want
        end
    end

    local function csStop()
        dc(CS.hb) CS.hb = nil
        for el, list in pairs(CS.silenced) do
            for _, c in ipairs(list) do pcall(function() c:Enable() end) end
            CS.silenced[el] = nil
        end
        for el, want in pairs(CS.set) do
            pcall(function()
                if el.Parent and el.Text == want and CS.orig[el] then el.Text = CS.orig[el] end
            end)
            CS.set[el] = nil
            CS.orig[el] = nil
        end
    end

    -- ------------------------------------------------------------ Showcase Stats
    local function scStop()
        if SC.mod and SC.orig and SC.mod.GetSaved == SC.wrap then
            pcall(function() SC.mod.GetSaved = SC.orig end)
        end
        SC.mod, SC.orig, SC.wrap = nil, nil, nil
    end

    -- ------------------------------------------------------------ See Ghost
    local function showGhost(p)
        local info = GH.parts[p]
        if not info then
            info = { conns = {}, tr = p.Transparency }
            for _, sig in ipairs({ p:GetPropertyChangedSignal("Transparency"), p.Changed }) do
                for _, c in ipairs(getconnections(sig)) do
                    if c.Disable then c:Disable() info.conns[#info.conns + 1] = c end
                end
            end
            GH.parts[p] = info
        end
        p.Transparency = 0.2
    end

    local function hideGhost(p)
        local info = GH.parts[p]
        if not info then return end
        for _, c in ipairs(info.conns) do pcall(function() c:Enable() end) end
        if p.Parent then pcall(function() p.Transparency = info.tr end) end
        GH.parts[p] = nil
    end

    local function ghostScan()
        local pf = WS:FindFirstChild("Players")
        local folder = pf and pf:FindFirstChild("Spectating")
        if not folder then return end
        local seen = {}
        for _, m in ipairs(folder:GetChildren()) do
            local head = m:FindFirstChild("Head")
            local locked = head and #getconnections(head:GetPropertyChangedSignal("Transparency")) > 0
            for _, d in ipairs(m:GetDescendants()) do
                if d:IsA("BasePart") and d.Name ~= "HumanoidRootPart" and d.Name ~= "NoclipDetector"
                    and (GH.parts[d] or (locked and d.Transparency > 0.9)) then
                    seen[d] = true
                    showGhost(d)
                end
            end
        end
        for p in pairs(GH.parts) do
            if not seen[p] then hideGhost(p) end
        end
    end

    -- ------------------------------------------------------------ Timer Type
    local function timerPos()
        local o = SV.S.pv_timer
        if o == "Right" then return 0.9 elseif o == "Left" then return 0.1 end
        return 0.5
    end

    local function timerStep()
        local pg = playerGui()
        local rt = pg and pg:FindFirstChild("RoundTimer")
        local main = rt and rt:FindFirstChild("Main")
        if not main then return end
        if TM.orig[main] == nil then TM.orig[main] = main.Position end
        local want = UDim2.new(timerPos(), 0, -0.018, 0)
        if main.Position ~= want then main.Position = want end
    end

    local function timerStop()
        dc(TM.hb) TM.hb = nil
        for main, pos in pairs(TM.orig) do
            pcall(function() if main.Parent then main.Position = pos end end)
            TM.orig[main] = nil
        end
    end

    -- ------------------------------------------------------------ Fake Injured
    local function fiApply(on)
        if not FI.actors then
            local ok, m = pcall(function() return require(RS.Modules.Gameplay.Actors) end)
            if not ok or type(m) ~= "table" then return false end
            FI.actors = m
        end
        local a = FI.actors.CurrentActors and FI.actors.CurrentActors[lp]
        if not a then return false end
        if on then
            if a.AnimationType ~= "Injured" then
                if not FI.had then FI.orig, FI.had = a.AnimationType, true end
                a.AnimationType = "Injured"
                local hum = lp.Character and lp.Character:FindFirstChildOfClass("Humanoid")
                if hum then hum.Health = hum.Health end
            end
        elseif FI.had then
            a.AnimationType = FI.orig
            FI.had, FI.orig = false, nil
            local hum = lp.Character and lp.Character:FindFirstChildOfClass("Humanoid")
            if hum then hum.Health = hum.Health end
        end
        return true
    end

    -- ------------------------------------------------------------ Fake Clone
    local function fcStopTrack()
        if FC.track then
            pcall(function() FC.track:Stop() end)
            pcall(function() FC.track:Destroy() end)
            FC.track = nil
        end
        if FC.anim then
            pcall(function() FC.anim:Destroy() end)
            FC.anim = nil
        end
    end

    local function fcStep()
        local ch = lp.Character
        local hum = ch and ch:FindFirstChildOfClass("Humanoid")
        local animator = hum and hum:FindFirstChildOfClass("Animator")
        if FC.track then
            local playing = false
            pcall(function() playing = FC.track.IsPlaying end)
            if not playing then fcStopTrack() end
        end
        if not animator then return end
        local moving = hum.MoveDirection.Magnitude > 0.1
        if moving and not FC.track then
            local ok, anim, track = pcall(function()
                local a = Instance.new("Animation")
                a.AnimationId = "rbxassetid://136252471123500"
                local t = animator:LoadAnimation(a)
                t.Priority = Enum.AnimationPriority.Action4
                t.Looped = true
                t:Play(0.1)
                t:AdjustSpeed(1.0)
                return a, t
            end)
            if ok and track then FC.anim, FC.track = anim, track end
        elseif not moving and FC.track then
            fcStopTrack()
        end
    end

    -- ------------------------------------------------------------ Staff
    local function staffFlagged(role)
        for _, r in ipairs(STAFF_ROLES) do
            if r[1] == role and SV.S[r[2]] == true then return true end
        end
        return false
    end

    local function staffCheck(pl)
        if pl == lp or not ST.active then return end
        local ok, role = pcall(function() return pl:GetRoleInGroup(STAFF_GROUP) end)
        if ok and ST.active and staffFlagged(role) then
            lp:Kick("Staff detectado: " .. pl.Name .. " | Cargo: " .. tostring(role))
        end
    end

    -- ------------------------------------------------------------ Device
    local function detectDevice()
        local a = lp:GetAttribute("Device")
        if type(a) == "string" and a ~= "" then return a end
        if UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled then return "Mobile" end
        if UserInputService.GamepadEnabled and not UserInputService.KeyboardEnabled then return "Console" end
        return "PC"
    end

    local function sendDevice(dev)
        local lib = findNet()
        if not lib then return false end
        local ok = pcall(function() lib:FireServerConnection("SetDevice", "REMOTE_EVENT", dev) end)
        return ok
    end

    local F = {}

    F.PvSpectate = {
        start = function()
            sdStop()
            local function refresh(pl)
                if pl == lp then return end
                local on = pl:GetAttribute("SpectateTargetUserId") == lp.UserId
                if on and not SD.times[pl] then
                    SD.times[pl] = os.clock()
                    SD.flash = true
                    updatePanel()
                elseif not on and SD.times[pl] then
                    SD.times[pl] = nil
                    updatePanel()
                end
            end
            local function track(pl)
                if pl == lp then return end
                refresh(pl)
                SD.conns[#SD.conns + 1] = VXC(pl:GetAttributeChangedSignal("SpectateTargetUserId"), function() refresh(pl) end)
            end
            for _, pl in ipairs(Players:GetPlayers()) do track(pl) end
            SD.conns[#SD.conns + 1] = VXC(Players.PlayerAdded, track)
            SD.conns[#SD.conns + 1] = VXC(Players.PlayerRemoving, function(pl)
                if SD.times[pl] then SD.times[pl] = nil updatePanel() end
            end)
            SD.hb = every(1, "Privacidade", function()
                -- atualiza tambem com o painel visivel: assim ele sai do modo mover ao desligar
                local p = SD.gui and SD.gui:FindFirstChild("Panel")
                if next(SD.times) or SV.S.pv_sd_move or (p and p.Visible) then updatePanel() end
            end)
            return true
        end,
        stop = sdStop,
    }

    F.PvHideName = {
        start = function()
            hnStop()
            HN.gen = HN.gen + 1
            local gen = HN.gen
            refreshNames()
            local pg = playerGui()
            if not pg then return false, "PlayerGui nao encontrado" end
            task.spawn(function() pcall(hnScan, gen) end)
            HN.conns[#HN.conns + 1] = VXC(pg.DescendantAdded, function(d)
                if TEXT_CLASSES[d.ClassName] then hookText(d)
                elseif IMG_CLASSES[d.ClassName] then hideAvatar(d) end
            end)
            local function renames()
                task.wait(0.5)
                if gen == HN.gen then refreshNames() end
            end
            HN.conns[#HN.conns + 1] = VXC(Players.PlayerAdded, function() task.spawn(renames) end)
            HN.conns[#HN.conns + 1] = VXC(Players.PlayerRemoving, function() task.spawn(renames) end)
            HN.hb = every(3, "Privacidade", function()
                HN.tick = HN.tick + 1
                -- se der erro na varredura, libera a proxima
                task.spawn(function()
                    if not pcall(hnScan, gen) then HN.scanning = nil end
                end)
                if HN.tick % 4 == 0 then
                    local function gone(el)
                        return not el:IsDescendantOf(pg) and not (screenGui and el:IsDescendantOf(screenGui))
                    end
                    for el, c in pairs(HN.tc) do
                        if gone(el) then dc(c) HN.tc[el] = nil end
                    end
                    for el in pairs(HN.orig) do if not el.Parent then HN.orig[el] = nil end end
                    for el in pairs(HN.img) do if not el.Parent then HN.img[el] = nil end end
                end
            end)
            return true
        end,
        stop = hnStop,
    }

    F.PvSpecName = {
        start = function()
            csStop()
            CS.hb = every(0.2, "Privacidade", csStep)
            return true
        end,
        stop = csStop,
    }

    F.PvShowcase = {
        start = function()
            scStop()
            local mods = RS:FindFirstChild("Modules")
            local u = mods and mods:FindFirstChild("Utilities")
            local pl = u and u:FindFirstChild("PlayerList")
            local pr = pl and pl:FindFirstChild("Profile")
            local sh = pr and pr:FindFirstChild("Showcase")
            if not sh then return false, "Showcase nao encontrado" end
            local ok, mod = pcall(require, sh)
            if not ok or type(mod) ~= "table" or type(mod.GetSaved) ~= "function" then
                return false, "Showcase invalido"
            end
            local orig = mod.GetSaved
            local wrap
            wrap = function(...)
                local okc, saved = pcall(orig, ...)
                if not okc or type(saved) ~= "table" then saved = {} end
                local slots = tonumber(mod.Slots) or #saved
                local out = {}
                for _, s in ipairs(STATS) do
                    if SV.S[s[1]] == true and #out < slots then out[#out + 1] = s[2] end
                end
                for _, v in ipairs(saved) do
                    if #out < slots and v ~= "" and not table.find(out, v) then out[#out + 1] = v end
                end
                while #out < slots do out[#out + 1] = "" end
                return out
            end
            mod.GetSaved = wrap
            SC.mod, SC.orig, SC.wrap = mod, orig, wrap
            return true
        end,
        stop = scStop,
    }

    F.PvSeeGhost = {
        start = function()
            if type(getconnections) ~= "function" then return false, "executor sem getconnections" end
            dc(GH.hb)
            GH.hb = every(1, "Privacidade", ghostScan)
            return true
        end,
        stop = function()
            dc(GH.hb) GH.hb = nil
            for p in pairs(GH.parts) do pcall(hideGhost, p) end
        end,
    }

    F.PvTimerPos = {
        start = function()
            timerStop()
            TM.hb = every(0.5, "Privacidade", timerStep)
            return true
        end,
        stop = timerStop,
    }

    F.PvFakeInjured = {
        start = function()
            dc(FI.hb)
            local ok = false
            pcall(function() ok = fiApply(true) end)
            FI.hb = every(0.5, "Privacidade", function() fiApply(true) end)
            return true
        end,
        stop = function()
            dc(FI.hb) FI.hb = nil
            pcall(fiApply, false)
        end,
    }

    F.PvFakeClone = {
        start = function()
            dc(FC.hb)
            fcStopTrack()
            FC.hb = every(0.25, "Privacidade", fcStep)
            return true
        end,
        stop = function()
            dc(FC.hb) FC.hb = nil
            fcStopTrack()
        end,
    }

    F.PvStaffLeave = {
        start = function()
            local any = false
            for _, r in ipairs(STAFF_ROLES) do
                if SV.S[r[2]] == true then any = true end
            end
            if not any then return false, "marque ao menos um cargo" end
            ST.active = true
            dc(ST.conn)
            for _, pl in ipairs(Players:GetPlayers()) do
                if pl ~= lp then task.spawn(staffCheck, pl) end
            end
            ST.conn = VXC(Players.PlayerAdded, function(pl)
                task.wait(0.5)
                staffCheck(pl)
            end)
            return true
        end,
        stop = function()
            ST.active = false
            dc(ST.conn) ST.conn = nil
        end,
    }

    F.PvAntiDetectSpec = {
        start = function()
            local ok, why = netAcquire("spec")
            if not ok then return false, why end
            -- limpa o alvo de spectate ja enviado (sem alvo)
            pcall(function() NET.lib:FireServerConnection("SetSpectateTarget", "REMOTE_EVENT") end)
            return true
        end,
        stop = function() netRelease("spec") end,
    }

    F.PvAntiFootsteps = {
        start = function()
            local ok, why = netAcquire("foot")
            if not ok then return false, why end
            return true
        end,
        stop = function() netRelease("foot") end,
    }

    F.PvDeviceSpoof = {
        start = function()
            if not findNet() then return false, "Network nao encontrado" end
            DV.orig = DV.orig or detectDevice()
            DV.sent = SV.S.pv_device
            if not sendDevice(DV.sent) then return false, "falha ao enviar SetDevice" end
            dc(DV.hb)
            DV.hb = every(0.5, "Privacidade", function()
                if SV.S.pv_device ~= DV.sent then
                    DV.sent = SV.S.pv_device
                    sendDevice(DV.sent)
                end
            end)
            return true
        end,
        stop = function()
            dc(DV.hb) DV.hb = nil
            if DV.sent ~= nil and DV.orig then pcall(sendDevice, DV.orig) end
            DV.sent = nil
        end,
    }

    local statChips = {
        { "Killer Wins", "pv_sc_kw" }, { "Survivor Wins", "pv_sc_sw" }, { "Kills", "pv_sc_k" },
        { "Objetivos", "pv_sc_obj" }, { "Tempo jogado", "pv_sc_time" },
    }
    local staffChips = {
        { "Developer", "pv_staff_dev" }, { "Head Mod", "pv_staff_head" }, { "Moderator", "pv_staff_mod" },
        { "Contributor", "pv_staff_contrib" }, { "Tester", "pv_staff_tester" }, { "Member (todos)", "pv_staff_member" },
    }

    SV.register({
        S = {
            pv_spec_name = "Roblox", pv_device = "PC", pv_timer = "Middle",
            pv_sd_dot = true, pv_sd_names = false, pv_sd_max = 3, pv_sd_size = "Mini", pv_sd_flash = true,
            pv_sd_move = false, pv_sd_scale = 100, pv_sd_px = -1, pv_sd_py = -1,
            pv_sc_kw = false, pv_sc_sw = false, pv_sc_k = false, pv_sc_obj = false, pv_sc_time = false,
            pv_staff_dev = false, pv_staff_head = false, pv_staff_mod = false,
            pv_staff_contrib = false, pv_staff_tester = false, pv_staff_member = false,
        },
        F = F,
        spec = {
            tab = "Privacidade",
            cards = {
                { title = "Espectadores", col = 1, open = true, items = {
                    { t = "feature", key = "PvSpectate", label = "Spectate Detector", desc = "Painel de quem te observa" },
                    { t = "setting", key = "pv_sd_dot", label = "Mostrar bolinha", desc = "Ponto + numero de espectadores" },
                    { t = "setting", key = "pv_sd_names", label = "Nomes e segundos", desc = "Lista pequena de quem assiste" },
                    { t = "slider", key = "pv_sd_max", label = "Pessoas na lista", min = 1, max = 5, step = 1 },
                    { t = "cycle", key = "pv_sd_size", label = "Tamanho", options = { "Pequeno", "Mini", "Micro" } },
                    { t = "setting", key = "pv_sd_flash", label = "Piscar ao entrar", desc = "Ponto pisca 2x" },
                    { t = "slider", key = "pv_sd_scale", label = "Tamanho (%)", min = 50, max = 250, step = 5, suffix = "%" },
                    { t = "setting", key = "pv_sd_move", label = "Modo mover", desc = "Arraste o painel; desligue p/ travar" },
                    { t = "button", label = "Posicao padrao", fn = function()
                        SV.S.pv_sd_px, SV.S.pv_sd_py = -1, -1
                        local p = SD.gui and SD.gui:FindFirstChild("Panel")
                        if p then p.Position = UDim2.new(0.583, 0, 0, 16) end
                    end },
                    { t = "feature", key = "PvHideName", label = "Hide Name", desc = "Troca nomes e avatares na UI" },
                    { t = "feature", key = "PvSpecName", label = "Custom Spectate Name", desc = "Nome fixo na tela de spectate" },
                    { t = "cycle", key = "pv_spec_name", label = "Nome", options = { "Roblox", "Anonimo", "Visitante", "Jogador", "Player" } },
                } },
                { title = "Perfil / HUD", col = 2, open = true, items = {
                    { t = "feature", key = "PvShowcase", label = "Showcase Stats", desc = "Seus stats nos cards de perfil" },
                    { t = "chips", options = statChips },
                    { t = "feature", key = "PvSeeGhost", label = "See Ghost", desc = "Mostra mortos andando" },
                    { t = "feature", key = "PvTimerPos", label = "Timer Type", desc = "Posicao do timer da rodada" },
                    { t = "cycle", key = "pv_timer", label = "Posicao", options = { "Middle", "Right", "Left" } },
                } },
                { title = "Aparencia", col = 1, items = {
                    { t = "feature", key = "PvFakeInjured", label = "Fake Injured", desc = "Anima como ferido (local)" },
                    { t = "feature", key = "PvFakeClone", label = "Fake Clone", desc = "Anim falsa ao andar" },
                } },
                { title = "Staff", col = 2, items = {
                    { t = "feature", key = "PvStaffLeave", label = "Sair se staff entrar", desc = "Kick local ao detectar cargo" },
                    { t = "chips", options = staffChips },
                    { t = "caption", text = "Escolha cargos antes de ligar" },
                } },
                { title = "Servidor", col = 1, items = {
                    { t = "caption", text = "ARRISCADO" },
                    { t = "feature", key = "PvAntiDetectSpec", label = "Anti Detect Spec (rage)", desc = "Bloqueia SetSpectateTarget" },
                    { t = "feature", key = "PvAntiFootsteps", label = "Anti Footsteps (rage)", desc = "Bloqueia remote FootSP" },
                    { t = "feature", key = "PvDeviceSpoof", label = "Device Spoofer (rage)", desc = "Envia SetDevice falso" },
                    { t = "cycle", key = "pv_device", label = "Server Device", options = { "PC", "Mobile", "Console", "Unknown" } },
                } },
            },
        },
        diagnose = function()
            local n = 0
            for _ in pairs(SD.times) do n = n + 1 end
            local flags = {}
            for k in pairs(NET.flags) do flags[#flags + 1] = k end
            return string.format("espectadores=%d | net=%s hook=[%s] | device=%s",
                n, tostring(NET.lib ~= nil), table.concat(flags, ","), tostring(DV.sent))
        end,
    })
end

Misc.__names[#Misc.__names + 1] = "Hitbox"
Misc.__mods[#Misc.__mods + 1] = function(SV)
    local lp = Players.LocalPlayer
    local RS = game:GetService("ReplicatedStorage")
    local WS = workspace

    local ANIM_URL = "https://gist.githubusercontent.com/zxcursedsocute/e19bb9a754745c8f494fc416324febd2/raw/gistfile1.json"

    local HX = { gen = 0, killerAnims = nil, survAnims = nil, npcFolder = nil, npcT = 0 }
    local HP = { hooked = false, orig = nil }

    local function on(n) return SV.S.On and SV.S.On[n] == true end
    local function root(ch) return ch and ch:FindFirstChild("HumanoidRootPart") end

    -- ------------------------------------------------------- Hitbox Expander
    local function loadAnims()
        if HX.killerAnims and HX.survAnims then return true end
        if type(game.HttpGet) ~= "function" then return false, "executor sem HttpGet" end
        local ok, body = pcall(function() return game:HttpGet(ANIM_URL) end)
        if not ok or type(body) ~= "string" then return false, "falha ao baixar animacoes" end
        local ok2, data = pcall(function() return game:GetService("HttpService"):JSONDecode(body) end)
        if not ok2 or type(data) ~= "table" then return false, "lista de animacoes invalida" end
        local ka, sa = {}, {}
        for id in pairs(data.a or {}) do ka[tostring(id)] = true end
        for id in pairs(data.b or {}) do sa[tostring(id)] = true end
        HX.killerAnims, HX.survAnims = ka, sa
        return true
    end

    local function npcList()
        local now = os.clock()
        if now - HX.npcT > 2 then
            HX.npcT = now
            local m = WS:FindFirstChild("Map")
            HX.npcFolder = m and m:FindFirstChild("NPCs", true) or nil
        end
        return HX.npcFolder
    end

    local function bestTarget(list, me, myRoot)
        local S = SV.S
        local mode, maxd = S.hb_priority, S.hb_dist
        local best
        local bestV = (mode == "Lowest HP") and math.huge or maxd
        for _, m in ipairs(list) do
            if m ~= me and m:IsA("Model") then
                local hr = m:FindFirstChild("HumanoidRootPart")
                local hm = m:FindFirstChildOfClass("Humanoid")
                if hr and hm and hm.Health > 0 then
                    local d = (hr.Position - myRoot.Position).Magnitude
                    if d < maxd then
                        if mode == "Distance" then
                            if d < bestV then bestV, best = d, m end
                        else
                            local hp = hm.Health
                            if hp < bestV then
                                bestV, best = hp, m
                            elseif hp == bestV and best then
                                local br = best:FindFirstChild("HumanoidRootPart")
                                if br and d < (br.Position - myRoot.Position).Magnitude then best = m end
                            end
                        end
                    end
                end
            end
        end
        return best
    end

    local function survivorTargets()
        local out = {}
        local pf = WS:FindFirstChild("Players")
        local sf = pf and pf:FindFirstChild("Survivors")
        if sf then for _, m in ipairs(sf:GetChildren()) do out[#out + 1] = m end end
        local nf = npcList()
        if nf then for _, m in ipairs(nf:GetChildren()) do out[#out + 1] = m end end
        return out
    end
    local function killerTargets()
        local pf = WS:FindFirstChild("Players")
        local kf = pf and pf:FindFirstChild("Killers")
        return kf and kf:GetChildren() or {}
    end

    local function pingSeconds()
        local ms = 50
        pcall(function() ms = tonumber(Stats.PerformanceStats.Ping:GetValue()) or 50 end)
        return math.max(ms / 1000, 0.05)
    end

    local function expanderLoop(gen)
        local lastTrack
        while HX.gen == gen and on("HitboxExpander") do
            task.wait()
            local ch = lp.Character
            local hum = ch and ch:FindFirstChildOfClass("Humanoid")
            local hrp = root(ch)
            if hum and hrp then
                local role, track
                for _, t in ipairs(hum:GetPlayingAnimationTracks()) do
                    local id = t.Animation and VXAnimNum(t.Animation.AnimationId)
                    if id and t.Length > 0 and (t.TimePosition / t.Length) < 0.75 then
                        if HX.killerAnims[id] then role, track = "killer", t break
                        elseif HX.survAnims[id] then role, track = "survivor", t break end
                    end
                end
                if not role then
                    lastTrack = nil
                else
                    local fresh = track ~= lastTrack
                    if fresh then
                        lastTrack = track
                        task.wait(0.1)
                    end
                    if not (fresh and not (HX.gen == gen and on("HitboxExpander") and hrp.Parent and track.IsPlaying)) then
                        local tgt = (role == "killer") and bestTarget(survivorTargets(), ch, hrp)
                            or bestTarget(killerTargets(), ch, hrp)
                        local tr = tgt and tgt:FindFirstChild("HumanoidRootPart")
                        if tr then
                            local ping = pingSeconds()
                            local predicted = tr.Position + tr.AssemblyLinearVelocity * (ping * 1.25)
                            local vel = (predicted - hrp.Position) / (ping * 2)
                            local old = hrp.AssemblyLinearVelocity
                            hrp.AssemblyLinearVelocity = vel
                            RunService.RenderStepped:Wait()
                            if hrp and hrp.Parent then hrp.AssemblyLinearVelocity = old end
                        end
                    end
                end
            end
        end
    end

    -- ------------------------------------------------------- Hitbox Pusher
    local function installPusher()
        if HP.hooked then return true end
        if type(hookfunction) ~= "function" then return false, "executor sem hookfunction" end
        local ok, mod = pcall(function()
            return require(RS.Modules.Systems.Player.Game.CharacterReplication)
        end)
        if not ok then
            ok, mod = pcall(function()
                return require(RS.Systems.Player.Game.CharacterReplication)
            end)
        end
        if not ok or type(mod) ~= "table" or type(mod.Serialize) ~= "function" then
            return false, "CharacterReplication nao achado"
        end
        local okh, orig = pcall(function()
            return hookfunction(mod.Serialize, function(cf, vec, ...)
                if on("HitboxPusher") and typeof(cf) == "CFrame" and typeof(vec) == "Vector3" then
                    pcall(function()
                        local ch = lp.Character
                        local hrp = ch and ch.PrimaryPart
                        local hum = ch and ch:FindFirstChildOfClass("Humanoid")
                        if hrp and hum and hum.MoveDirection.Magnitude > 0.1
                            and (cf.Position - hrp.Position).Magnitude < 15 then
                            local spd = math.max(hrp.AssemblyLinearVelocity.Magnitude, hum.WalkSpeed)
                            local off = math.min(spd * (lp:GetNetworkPing() * 1000) / SV.S.hb_ping_div, SV.S.hb_max_offset)
                            local dir = Vector3.new(hum.MoveDirection.X, 0, hum.MoveDirection.Z)
                            if dir.Magnitude > 0 then cf = cf + dir.Unit * off end
                        end
                    end)
                end
                return HP.orig(cf, vec, ...)
            end)
        end)
        if not okh or type(orig) ~= "function" then return false, "hookfunction falhou" end
        HP.orig = orig
        HP.hooked = true
        return true
    end

    SV.register({
        S = {
            hb_priority = "Distance", hb_dist = 30,
            hb_max_offset = 4, hb_ping_div = 1400,
        },
        F = {
            HitboxExpander = {
                start = function()
                    local ok, why = loadAnims()
                    if not ok then return false, why end
                    HX.gen = HX.gen + 1
                    local gen = HX.gen
                    task.spawn(function()
                        local ok2, e = pcall(expanderLoop, gen)
                        if not ok2 then SV.err("Hitbox", e) end
                    end)
                    return true
                end,
                stop = function() HX.gen = HX.gen + 1 end,
            },
            HitboxPusher = {
                -- o hook fica instalado (inerte) apos o 1o uso; desligado = sem efeito
                start = function() return installPusher() end,
                stop = function() end,
            },
        },
        spec = {
            tab = "Hitbox",
            cards = {
                { title = "Hitbox Expander", col = 1, open = true, items = {
                    { t = "caption", text = "ARRISCADO" },
                    { t = "feature", key = "HitboxExpander", label = "Hitbox Expander (rage)", desc = "Empurra voce ao alvo no ataque" },
                    { t = "cycle", key = "hb_priority", label = "Prioridade", options = { "Distance", "Lowest HP" } },
                    { t = "slider", key = "hb_dist", label = "Distancia", min = 1, max = 200, step = 1, suffix = " st" },
                } },
                { title = "Hitbox Pusher", col = 2, open = true, items = {
                    { t = "feature", key = "HitboxPusher", label = "Hitbox Pusher", desc = "Adianta hitbox conforme o ping" },
                    { t = "slider", key = "hb_max_offset", label = "Offset maximo", min = 1, max = 10, step = 0.5, suffix = " st" },
                    { t = "slider", key = "hb_ping_div", label = "Divisor de ping", min = 500, max = 3000, step = 50 },
                } },
            },
        },
        diagnose = function()
            return string.format("Expander=%s anims=%s | Pusher=%s hook=%s",
                tostring(on("HitboxExpander")), tostring(HX.killerAnims ~= nil),
                tostring(on("HitboxPusher")), tostring(HP.hooked))
        end,
    })
end

Misc.__names[#Misc.__names + 1] = "Divertido"
Misc.__mods[#Misc.__mods + 1] = function(SV)
    local lp = Players.LocalPlayer
    local RS = game:GetService("ReplicatedStorage")

    local function on(n) return SV.S.On and SV.S.On[n] == true end
    local function root(ch) return ch and ch:FindFirstChild("HumanoidRootPart") end
    local function humOf(ch) return ch and ch:FindFirstChildOfClass("Humanoid") end

    -- ------------------------------------------------------- CanCollide compartilhado (Noclip + Invisivel)
    local CC = { holders = setmetatable({}, { __mode = "k" }), orig = setmetatable({}, { __mode = "k" }) }
    local function hold(part, who)
        local h = CC.holders[part]
        if not h then
            h = {}
            CC.holders[part] = h
            CC.orig[part] = part.CanCollide
        end
        h[who] = true
        part.CanCollide = false
    end
    local function release(who)
        for part, h in pairs(CC.holders) do
            if h[who] then
                h[who] = nil
                if next(h) == nil then
                    CC.holders[part] = nil
                    local o = CC.orig[part]
                    CC.orig[part] = nil
                    pcall(function() if part.Parent and o ~= nil then part.CanCollide = o end end)
                end
            end
        end
    end

    -- ------------------------------------------------------- Network (Fake Lags / Cola)
    local function netModule()
        local m = RS:FindFirstChild("Modules")
        if not m then return nil end
        local n = m:FindFirstChild("Network")
        if n and n:IsA("ModuleScript") then return n end
        local n2 = n and n:FindFirstChild("Network")
        if n2 and n2:IsA("ModuleScript") then return n2 end
        for _, d in ipairs(m:GetDescendants()) do
            if d.Name == "Network" and d:IsA("ModuleScript") then return d end
        end
        return nil
    end
    local function netRemote()
        local n = netModule()
        local m = RS:FindFirstChild("Modules")
        return (n and n:FindFirstChild("RemoteEvent")) or (m and m:FindFirstChild("RemoteEvent", true))
    end

    -- ------------------------------------------------------- Invisivel
    local INV = { track = nil, anim = nil, conns = {} }
    local INV_PARTS = { "Torso", "UpperTorso", "LowerTorso", "HumanoidRootPart", "Head" }
    local function invApply(ch)
        if not ch then return end
        for _, n in ipairs(INV_PARTS) do
            local p = ch:FindFirstChild(n)
            if p then hold(p, "Invis") end
        end
        local hum = humOf(ch)
        local animator = hum and (hum:FindFirstChildOfClass("Animator") or hum:WaitForChild("Animator", 3))
        if not animator then return end
        if not INV.anim then
            INV.anim = Instance.new("Animation")
            INV.anim.AnimationId = "rbxassetid://75804462760596"
        end
        if INV.track then pcall(function() INV.track:Stop() end) end
        INV.track = animator:LoadAnimation(INV.anim)
        INV.track:Play()
        INV.track:AdjustSpeed(0)
    end
    local function invStop()
        for _, c in ipairs(INV.conns) do pcall(function() c:Disconnect() end) end
        INV.conns = {}
        if INV.track then pcall(function() INV.track:Stop() end) INV.track = nil end
        if INV.anim then pcall(function() INV.anim:Destroy() end) INV.anim = nil end
        release("Invis")
    end

    -- ------------------------------------------------------- Noclip
    local NC = { conn = nil }
    local function ncStop()
        if NC.conn then NC.conn:Disconnect() NC.conn = nil end
        if NC.add then NC.add:Disconnect() NC.add = nil end
        NC.char, NC.parts = nil, nil
        release("Noclip")
    end

    -- ------------------------------------------------------- Ragdoll
    local RG = { mod = nil, char = nil, fb = nil }
    -- ragdoll manual (plano B): troca os Motor6D por BallSocketConstraint
    local function rgManual(ch)
        local fb = { made = {}, motors = {} }
        for _, m in ipairs(ch:GetDescendants()) do
            if m:IsA("Motor6D") and m.Part0 and m.Part1
                and m.Name ~= "RootJoint" and m.Name ~= "Root" then
                local a0 = VXI("Attachment")
                a0.CFrame = m.C0
                a0.Parent = m.Part0
                local a1 = VXI("Attachment")
                a1.CFrame = m.C1
                a1.Parent = m.Part1
                local bs = VXI("BallSocketConstraint")
                bs.Attachment0, bs.Attachment1 = a0, a1
                bs.LimitsEnabled = true
                bs.TwistLimitsEnabled = true
                bs.Parent = m.Part0
                fb.made[#fb.made + 1] = a0
                fb.made[#fb.made + 1] = a1
                fb.made[#fb.made + 1] = bs
                m.Enabled = false
                fb.motors[#fb.motors + 1] = m
            end
        end
        RG.fb = fb
        return #fb.motors > 0
    end
    local function rgRestore(ch)
        if not (ch and ch.Parent) then return end
        local hum = humOf(ch)
        if hum then
            pcall(function() hum.PlatformStand = false end)
            pcall(function() hum:ChangeState(Enum.HumanoidStateType.GettingUp) end)
        end
        local mod = RG.mod
        if not mod then
            local okM, m = pcall(function() return require(RS.Modules.Rendering.Ragdolls) end)
            if okM and type(m) == "table" then mod = m end
        end
        if mod and type(mod.DisableRagdoll) == "function" then
            pcall(mod.DisableRagdoll, ch)
        end
        for _, d in ipairs(ch:GetDescendants()) do
            if d:IsA("Motor6D") and d.Enabled == false then pcall(function() d.Enabled = true end) end
        end
    end
    local function rgStop()
        local ch = RG.char
        RG.char = nil
        local fb = RG.fb
        RG.fb = nil
        if fb then
            for _, i in ipairs(fb.made) do pcall(function() i:Destroy() end) end
            for _, m in ipairs(fb.motors) do pcall(function() m.Enabled = true end) end
        end
        local cur = lp.Character
        rgRestore(ch)
        if cur ~= ch then rgRestore(cur) end
        -- o jogo pode reaplicar o ragdoll: reforca a saida por ~1.5s
        task.spawn(function()
            for _ = 1, 5 do
                task.wait(0.3)
                if RG.char then return end
                rgRestore(lp.Character)
            end
        end)
    end

    -- ------------------------------------------------------- Frontflip
    local FF = { active = nil }
    local function ffCleanup()
        local a = FF.active
        FF.active = nil
        if not a then return end
        if a.conn then pcall(function() a.conn:Disconnect() end) end
        for _, i in ipairs({ a.att, a.lv, a.av, a.flag }) do
            pcall(function() i:Destroy() end)
        end
        pcall(function() if a.hum and a.hum.Parent then a.hum.PlatformStand = false end end)
    end
    local function doFlip()
        if not on("Frontflip") then SV.say("Ligue o Frontflip primeiro") return end
        local ch = lp.Character
        local hum, hrp = humOf(ch), root(ch)
        if not hum or not hrp or hum.Health <= 0 then return end
        if FF.active or ch:FindFirstChild("IsFlipping") then return end
        local S = SV.S
        local a = { hum = hum }
        FF.active = a
        a.flag = VXI("BoolValue")
        a.flag.Name = "IsFlipping"
        a.flag.Parent = ch
        local dir = hum.MoveDirection
        if dir.Magnitude < 0.1 then dir = hrp.CFrame.LookVector end
        hum.PlatformStand = true
        a.att = VXI("Attachment")
        a.att.Name = "FlipAttachment"
        a.att.Parent = hrp
        a.lv = VXI("LinearVelocity")
        a.lv.MaxForce = math.huge
        a.lv.VectorVelocity = dir * S.fn_flip_dist + Vector3.new(0, S.fn_flip_height, 0)
        a.lv.Attachment0 = a.att
        a.lv.Parent = hrp
        local dur = S.fn_flip_dur
        local w = (2 * math.pi) / dur
        a.av = VXI("AngularVelocity")
        a.av.MaxTorque = math.huge
        a.av.AngularVelocity = hrp.CFrame.RightVector * w
        a.av.Attachment0 = a.att
        a.av.Parent = hrp
        local t0 = os.clock()
        a.conn = VXC(RunService.Heartbeat, function()
            if FF.active ~= a then return end
            if not hrp.Parent then ffCleanup() return end
            a.av.AngularVelocity = hrp.CFrame.RightVector * w
            if os.clock() - t0 >= dur then ffCleanup() end
        end)
    end

    -- ------------------------------------------------------- Inf Bloxy Cola
    local CO = { mod = nil, orig = nil, wrapper = nil, buf = nil }
    local function colaBuffers()
        if type(buffer) ~= "table" or type(buffer.fromstring) ~= "function" or type(string.pack) ~= "function" then
            return nil
        end
        local B = buffer.fromstring
        return {
            Level = B(string.pack("<Bd", 2, 2)),
            Duration = B(string.pack("<Bd", 2, 10)),
            MaxLevel = B(string.pack("<Bd", 2, 10)),
            SpeedName = B(string.pack("<Bs4", 3, "Speed")),
            ColaName = B(string.pack("<Bs4", 3, "BloxyCola")),
            Desc = B(string.pack("<Bs4", 3, "Increases your movement speed.\nEvery level of this status increases speed by 10%.")),
            Stackable = B(string.char(1, 0)),
            Applied = B(string.char(0)),
            TimePast = B(string.char(2, 0, 0, 0, 0, 0, 0, 0, 0)),
        }
    end
    local function colaStop()
        if CO.mod and CO.wrapper and CO.mod.Activated == CO.wrapper then
            CO.mod.Activated = CO.orig
        end
        CO.mod, CO.orig, CO.wrapper = nil, nil, nil
    end
    local function applyCola(B, remote)
        local ch = lp.Character
        firesignal(remote.OnClientEvent, 3, {
            B.SpeedName,
            {
                Removed = B.Applied,
                Data = {
                    MaxLevel = B.MaxLevel, Description = B.Desc, Duration = B.Duration,
                    Level = B.Level, AppliedFrom = B.ColaName, Stackable = B.Stackable,
                },
                Character = ch, Player = lp,
                TimePast = B.TimePast, Applied = B.Applied, Level = B.Level,
                AppliedFrom = B.ColaName, TimeRequired = B.Duration,
            },
            {
                MaxLevel = B.MaxLevel, Description = B.Desc, Duration = B.Duration,
                Level = B.Level, AppliedFrom = B.ColaName, Stackable = B.Stackable,
            },
        })
    end

    -- ------------------------------------------------------- Fake Lags
    local FL = { net = nil, orig = nil, wrapper = nil, last = 0 }
    local function flStop()
        if FL.net and FL.wrapper and FL.net.FireServerConnection == FL.wrapper then
            FL.net.FireServerConnection = FL.orig
        end
        FL.net, FL.orig, FL.wrapper = nil, nil, nil
    end

    -- ------------------------------------------------------- Servidor
    local function rejoin()
        local ok, e = pcall(function()
            game:GetService("TeleportService"):TeleportToPlaceInstance(game.PlaceId, game.JobId, lp)
        end)
        if ok then SV.say("Reentrando no servidor...") else SV.say("Rejoin falhou") SV.err("Divertido", e) end
    end
    local function serverHop()
        task.spawn(function()
            local TS = game:GetService("TeleportService")
            local target
            if type(game.HttpGet) == "function" then
                local ok, body = pcall(function()
                    return game:HttpGet("https://games.roblox.com/v1/games/" .. game.PlaceId
                        .. "/servers/Public?sortOrder=Asc&limit=100")
                end)
                if ok and type(body) == "string" then
                    local ok2, data = pcall(function() return game:GetService("HttpService"):JSONDecode(body) end)
                    if ok2 and type(data) == "table" and type(data.data) == "table" then
                        local cands = {}
                        for _, s in ipairs(data.data) do
                            if type(s) == "table" and s.id and s.id ~= game.JobId
                                and (tonumber(s.playing) or 0) < (tonumber(s.maxPlayers) or 0) then
                                cands[#cands + 1] = s.id
                            end
                        end
                        if #cands > 0 then target = cands[math.random(#cands)] end
                    end
                end
            end
            local ok3, e = pcall(function()
                if target then
                    TS:TeleportToPlaceInstance(game.PlaceId, target, lp)
                else
                    TS:Teleport(game.PlaceId, lp)
                end
            end)
            if ok3 then
                SV.say(target and "Trocando de servidor..." or "Sem lista; reentrando...")
            else
                SV.say("Server Hop falhou")
                SV.err("Divertido", e)
            end
        end)
    end
    local function copyJob()
        if type(setclipboard) ~= "function" then SV.say("executor sem setclipboard") return end
        local ok = pcall(setclipboard, tostring(game.JobId))
        SV.say(ok and "JobId copiado" or "Falha ao copiar")
    end
    SV.register({
        S = {
            fn_flip_height = 15, fn_flip_dist = 30, fn_flip_dur = 0.6,
            fn_lag_interval = 0.4,
        },
        F = {
            Invisibility = {
                start = function()
                    invStop()
                    task.spawn(function()
                        local ok, e = pcall(invApply, lp.Character)
                        if not ok then SV.err("Divertido", e) end
                    end)
                    INV.conns[#INV.conns + 1] = VXC(lp.CharacterAdded, function(ch)
                        task.spawn(function()
                            task.wait(0.5)
                            if on("Invisibility") then
                                local ok, e = pcall(invApply, ch)
                                if not ok then SV.err("Divertido", e) end
                            end
                        end)
                    end)
                    return true
                end,
                stop = function() invStop() end,
            },
            Noclip = {
                start = function()
                    ncStop()
                    NC.conn = VXC(RunService.Stepped, function()
                        if not on("Noclip") then return end
                        local ch = lp.Character
                        if not ch then return end
                        -- lista de pecas guardada: so refaz quando o personagem muda ou ganha algo novo
                        if NC.char ~= ch then
                            if NC.add then NC.add:Disconnect() end
                            NC.char, NC.parts = ch, nil
                            NC.add = VXC(ch.DescendantAdded, function() NC.parts = nil end)
                        end
                        local parts = NC.parts
                        if not parts then
                            parts = {}
                            for _, p in ipairs(ch:GetDescendants()) do
                                if p:IsA("BasePart") then parts[#parts + 1] = p end
                            end
                            NC.parts = parts
                        end
                        for _, p in ipairs(parts) do
                            if p.CanCollide and p:IsDescendantOf(ch) then hold(p, "Noclip") end
                        end
                    end)
                    return true
                end,
                stop = function() ncStop() end,
            },
            RagdollSelf = {
                start = function()
                    rgStop()
                    local ch = lp.Character
                    local hum = humOf(ch)
                    if not hum then return false, "sem personagem" end
                    RG.char = ch
                    hum.PlatformStand = true
                    local okM, mod = pcall(function()
                        return require(RS.Modules.Rendering.Ragdolls)
                    end)
                    if okM and type(mod) == "table" and type(mod.EnableRagdoll) == "function" then
                        RG.mod = mod
                        pcall(mod.EnableRagdoll, ch)
                    end
                    -- confere se o jogo realmente soltou o corpo; se nao, usa o ragdoll manual
                    task.delay(0.35, function()
                        if RG.char ~= ch or RG.fb then return end
                        local loose = false
                        for _, d in ipairs(ch:GetDescendants()) do
                            if d:IsA("Motor6D") and d.Name ~= "RootJoint" and d.Name ~= "Root" and not d.Enabled then loose = true break end
                        end
                        if not loose then pcall(rgManual, ch) end
                        local h2 = humOf(ch)
                        if h2 then pcall(function() h2:ChangeState(Enum.HumanoidStateType.Physics) end) end
                    end)
                    return true
                end,
                stop = function() rgStop() end,
            },
            Frontflip = {
                start = function() return true end,
                stop = function() ffCleanup() end,
            },
            InfBloxyCola = {
                start = function()
                    colaStop()
                    if type(firesignal) ~= "function" then return false, "executor sem firesignal" end
                    local B = colaBuffers()
                    if not B then return false, "executor sem buffer" end
                    local remote = netRemote()
                    if not remote then return false, "RemoteEvent nao achado" end
                    local ok, mod = pcall(function()
                        return require(RS.Assets.Items.BloxyCola.Behavior)
                    end)
                    if not ok or type(mod) ~= "table" or type(mod.Activated) ~= "function" then
                        return false, "Behavior da BloxyCola nao achado"
                    end
                    local orig = mod.Activated
                    local function wrapper(self, ...)
                        local r = table.pack(orig(self, ...))
                        if RunService:IsServer() or not on("InfBloxyCola") then
                            return table.unpack(r, 1, r.n)
                        end
                        local drink = (self and self.Config and tonumber(self.Config.DrinkTime)) or 1.5
                        task.spawn(function()
                            task.wait(math.max(drink - 0.5, 0))
                            if not on("InfBloxyCola") then return end
                            local ok2, e = pcall(applyCola, B, remote)
                            if not ok2 then SV.err("Divertido", e) end
                            local hum = humOf(lp.Character)
                            if hum then pcall(function() hum:UnequipTools() end) end
                        end)
                        return table.unpack(r, 1, r.n)
                    end
                    CO.mod, CO.orig, CO.wrapper = mod, orig, wrapper
                    mod.Activated = wrapper
                    return true
                end,
                stop = function() colaStop() end,
            },
            FakeLags = {
                start = function()
                    flStop()
                    local n = netModule()
                    if not n then return false, "Network nao achado" end
                    local ok, net = pcall(require, n)
                    if not ok or type(net) ~= "table" or type(net.FireServerConnection) ~= "function" then
                        return false, "Network invalido"
                    end
                    local orig = net.FireServerConnection
                    local function wrapper(a, b, c, ...)
                        if c ~= "UREMOTE_EVENT" or not on("FakeLags") then
                            return orig(a, b, c, ...)
                        end
                        local now = tick()
                        if now - FL.last >= SV.S.fn_lag_interval then
                            FL.last = now
                            return orig(a, b, c, ...)
                        end
                        return nil
                    end
                    FL.net, FL.orig, FL.wrapper = net, orig, wrapper
                    net.FireServerConnection = wrapper
                    return true
                end,
                stop = function() flStop() end,
            },
        },
        spec = {
            tab = "Divertido",
            cards = {
                { title = "Personagem", col = 1, open = true, items = {
                    { t = "feature", key = "Invisibility", label = "Invisibilidade", desc = "Anim congelada + sem colisao" },
                    { t = "feature", key = "Noclip", label = "Noclip", desc = "Atravessa paredes" },
                    { t = "feature", key = "RagdollSelf", label = "Ragdoll", desc = "Cai como boneco (nem 100% FE)" },
                    { t = "feature", key = "Frontflip", label = "Frontflip", desc = "Libera o botao de pulo mortal" },
                    { t = "button", label = "Fazer Frontflip", fn = doFlip },
                    { t = "slider", key = "fn_flip_height", label = "Altura do flip", min = 5, max = 50, step = 1 },
                    { t = "slider", key = "fn_flip_dist", label = "Distancia do flip", min = 0, max = 80, step = 1 },
                    { t = "slider", key = "fn_flip_dur", label = "Duracao do flip", min = 0.3, max = 2, step = 0.1, suffix = "s" },
                } },
                { title = "Rede", col = 1, items = {
                    { t = "caption", text = "ARRISCADO" },
                    { t = "feature", key = "FakeLags", label = "Fake Lags (rage)", desc = "Segura pacotes do jogo" },
                    { t = "slider", key = "fn_lag_interval", label = "Intervalo de envio", min = 0.1, max = 1.5, step = 0.05, suffix = "s" },
                } },
                { title = "Itens e extras", col = 2, open = true, items = {
                    { t = "feature", key = "InfBloxyCola", label = "Inf Bloxy Cola", desc = "Buff de velocidade sem fim" },
                } },
                { title = "Servidor", col = 2, items = {
                    { t = "button", label = "Rejoin", fn = rejoin },
                    { t = "button", label = "Server Hop", fn = serverHop },
                    { t = "button", label = "Copiar JobId", fn = copyJob },
                } },
            },
        },
        diagnose = function()
            return string.format("Invis=%s Noclip=%s Ragdoll=%s Flip=%s Cola=%s Lags=%s",
                tostring(on("Invisibility")), tostring(on("Noclip")), tostring(on("RagdollSelf")),
                tostring(on("Frontflip")), tostring(on("InfBloxyCola")), tostring(on("FakeLags")))
        end,
    })
end

Misc.__buildUI = function()
Misc.init()
local S = Misc.S
local page = newPage("Misc", true)

local ROW_BG = Color3.fromRGB(21, 10, 43)
local LINE = Color3.fromRGB(58, 31, 107)
local OFF_TRACK = Color3.fromRGB(58, 31, 107)
local RED = Color3.fromRGB(220, 70, 110)

local mk = VXMk

local orderCounter = 0
local function nextOrder()
    orderCounter = orderCounter + 1
    return orderCounter
end

local holder = mk("Frame", {
    Name = "MiscHolder",
    Size = UDim2.new(1, -14, 0, 0),
    Position = UDim2.fromOffset(4, 4),
    AutomaticSize = Enum.AutomaticSize.Y,
    BackgroundTransparency = 1,
    ZIndex = 44,
}, page)
mk("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 8) }, holder)

----------------------------------------------------------------
-- Barra superior: mensagem + diagnostico + desligar tudo
----------------------------------------------------------------
local strip = mk("Frame", {
    Size = UDim2.new(1, 0, 0, 34), BackgroundColor3 = CARD_BG,
    LayoutOrder = nextOrder(), ZIndex = 44,
}, holder)
homeCorner(strip, 12)
homeStroke(strip, HOME_COLORS.Purple, 1.1, 0.45)

local msgLabel = mk("TextLabel", {
    Size = UDim2.new(1, -196, 1, 0), Position = UDim2.fromOffset(12, 0),
    FontFace = VXFont.Medium, TextSize = 11, TextColor3 = HOME_MUTED,
    TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
    Text = "Misc pronto. Escolha uma sub-aba.", ZIndex = 46,
}, strip)

local diagBtn = mk("TextButton", {
    Size = UDim2.fromOffset(84, 22), Position = UDim2.new(1, -184, 0.5, -11),
    BackgroundColor3 = HOME_COLORS.PanelSoft, FontFace = VXFont.Bold,
    Text = "Diagnostico", TextSize = 10, TextColor3 = HOME_COLORS.White, ZIndex = 46,
}, strip)
homeCorner(diagBtn, 11)

local offBtn = mk("TextButton", {
    Size = UDim2.fromOffset(90, 22), Position = UDim2.new(1, -96, 0.5, -11),
    BackgroundColor3 = RED, FontFace = VXFont.Bold,
    Text = "Desligar tudo", TextSize = 10, TextColor3 = HOME_COLORS.White, ZIndex = 46,
}, strip)
homeCorner(offBtn, 11)
VXStrip(strip, msgLabel, diagBtn, offBtn, { muted = HOME_MUTED, bright = HOME_COLORS.PurpleBright, red = RED })

local diagBox = mk("TextLabel", {
    Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
    BackgroundColor3 = ROW_BG, BackgroundTransparency = 0, Font = Enum.Font.Code,
    TextSize = 10, TextColor3 = HOME_COLORS.White, TextWrapped = true,
    TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top,
    Visible = false, LayoutOrder = nextOrder(), ZIndex = 45, Text = "",
}, holder)
homeCorner(diagBox, 10)
mk("UIPadding", {
    PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10),
    PaddingTop = UDim.new(0, 8), PaddingBottom = UDim.new(0, 8),
}, diagBox)

----------------------------------------------------------------
-- Componentes
----------------------------------------------------------------
local uiSet = {}        -- nome do recurso -> lista de funcoes que atualizam interruptores
local renderers = {}    -- funcoes que redesenham controles a partir de S
local cardList = {}     -- para atualizar os selos ON/OFF

local kit = VXKit({
    S = S, uiSet = uiSet, multi = true, renderers = renderers,
    nextOrder = nextOrder, cardList = cardList, page = page, msgLabel = msgLabel,
    input = UserInputService, corner = homeCorner, stroke = homeStroke, tween = homeTween,
    colors = HOME_COLORS, muted = HOME_MUTED, card = CARD_BG, row = ROW_BG, line = LINE, track = OFF_TRACK,
    save = function() Misc.save() end,
    toggle = function(name, on) Misc.toggle(name, on) end,
})
local newCard, refreshBadges = kit.newCard, kit.refreshBadges
local newRow, rowLabel, makeSwitch, rowButton = kit.newRow, kit.rowLabel, kit.makeSwitch, kit.rowButton
local addFeature, addSetting, addCycle = kit.addFeature, kit.addSetting, kit.addCycle
local addSlider, addChips = kit.addSlider, kit.addChips

local function refreshAll()
    for _, fn in ipairs(renderers) do pcall(fn) end
    for name, list in pairs(uiSet) do
        for _, setter in ipairs(list) do pcall(setter, S.On[name] or false) end
    end
end






-- interruptor de um recurso do motor

-- interruptor de uma opcao booleana

-- troca de valor tocando (cicla pelas opcoes)


-- varias opcoes marcaveis (Silent Aim)



----------------------------------------------------------------
-- Sub-abas geradas a partir das specs dos modulos
----------------------------------------------------------------
local TAB_ORDER = { "Utilidades", "Privacidade", "Hitbox", "Divertido" }

-- agrupa specs com o mesmo nome de aba
local tabs, tabList = {}, {}
for _, sp in ipairs(Misc.specs) do
    local t = tabs[sp.tab]
    if not t then
        t = { name = sp.tab, cards = {} }
        tabs[sp.tab] = t
        tabList[#tabList + 1] = t
    end
    for _, c in ipairs(sp.cards or {}) do t.cards[#t.cards + 1] = c end
end
for _, t in ipairs(tabList) do
    local chars = (t.name == "Personagens")
    VX.__vxOrganize(t, { sort = chars, balance = chars })
end
table.sort(tabList, function(a, b)
    local ia, ib = 99, 99
    for i, n in ipairs(TAB_ORDER) do
        if n == a.name then ia = i end
        if n == b.name then ib = i end
    end
    if ia ~= ib then return ia < ib end
    return a.name < b.name
end)

local function proxy(options)
    local map = {}
    for _, o in ipairs(options) do map[o[1]] = o[2] end
    return setmetatable({}, {
        __index = function(_, name) return S[map[name]] end,
        __newindex = function(_, name, v) S[map[name]] = v end,
    })
end

local function captionRow(body, text)
    mk("TextLabel", {
        Size = UDim2.new(1, 0, 0, 20), FontFace = VXFont.Bold, Text = text, TextSize = 9,
        TextColor3 = HOME_COLORS.PurpleBright, TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd, LayoutOrder = nextOrder(), ZIndex = 47,
    }, body)
end

local function addButton(body, label, fn)
    local row = newRow(body, 36)
    local btn = mk("TextButton", {
        Size = UDim2.new(1, 0, 0, 26), Position = UDim2.fromOffset(0, 5), BackgroundColor3 = ROW_BG,
        FontFace = VXFont.Bold, Text = label, TextSize = 10, TextColor3 = HOME_COLORS.PurpleBright, ZIndex = 48,
    }, row)
    homeCorner(btn, 8)
    homeStroke(btn, HOME_COLORS.Purple, 1, 0.3)
    btn.MouseButton1Click:Connect(function()
        local ok, e = pcall(fn)
        if not ok then Misc.err("botao " .. label, e) Misc.say("Erro: " .. tostring(e):sub(1, 60)) end
        refreshAll()
        Misc.save()
    end)
end

local function renderItem(body, it)
    local t = it.t
    if t == "feature" then addFeature(body, it.label or it.key, it.key, it.desc)
    elseif t == "setting" then addSetting(body, it.label or it.key, it.key, it.desc)
    elseif t == "slider" then addSlider(body, it.label or it.key, it.key, it.min, it.max, it.step or 1, it.suffix or "")
    elseif t == "cycle" then addCycle(body, it.label or it.key, it.key, it.options)
    elseif t == "chips" then
        local names = {}
        for _, o in ipairs(it.options) do names[#names + 1] = o[1] end
        addChips(body, names, proxy(it.options))
    elseif t == "button" then addButton(body, it.label or "OK", it.fn)
    elseif t == "caption" then captionRow(body, it.text)
    end
end

local tabNames = {}
for i, t in ipairs(tabList) do tabNames[i] = t.name end
local pillBtns = VXTabBar(holder, nextOrder(), tabNames, { Purple = HOME_COLORS.Purple, White = HOME_COLORS.White }, ROW_BG)
local subpages = {}
local function showTab(name)
    for n, fr in pairs(subpages) do fr.Visible = (n == name) end
    for n, b in pairs(pillBtns) do
        local on = n == name
        VXTabSelect(b, on, HOME_COLORS.White, HOME_MUTED)
    end
    Misc.__tab = name
end

for _, tab in ipairs(tabList) do
    local btn = pillBtns[tab.name]

    local cols = mk("Frame", {
        Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1,
        LayoutOrder = nextOrder(), ZIndex = 44, Visible = false,
    }, holder)
    mk("UIListLayout", {
        FillDirection = Enum.FillDirection.Horizontal, SortOrder = Enum.SortOrder.LayoutOrder,
        Padding = UDim.new(0, 8), VerticalAlignment = Enum.VerticalAlignment.Top,
    }, cols)
    local columns = {}
    for c = 1, 2 do
        local col = mk("Frame", {
            Size = UDim2.new(0.5, -4, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
            BackgroundTransparency = 1, LayoutOrder = c, ZIndex = 44,
        }, cols)
        mk("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 8) }, col)
        columns[c] = col
    end
    subpages[tab.name] = cols
    btn.MouseButton1Click:Connect(function() showTab(tab.name) end)

    for _, card in ipairs(tab.cards) do
        local feats = {}
        for _, it in ipairs(card.items or {}) do
            if it.t == "feature" then feats[#feats + 1] = it.key end
        end
        local body = newCard(columns[card.col == 2 and 2 or 1], card.title, feats, card.open == true)
        for _, it in ipairs(card.items or {}) do
            local ok, e = pcall(renderItem, body, it)
            if not ok then Misc.err("UI " .. tostring(it.key or it.label), e) end
        end
    end
end
if tabList[1] then showTab(tabList[1].name) end

----------------------------------------------------------------
-- Ligacoes com o motor
----------------------------------------------------------------
Misc.onToggle = function(name, on)
    local list = uiSet[name]
    if list then for _, setVisual in ipairs(list) do setVisual(on) end end
    refreshBadges()
end

Misc.onMsg = function(msg)
    msgLabel.Text = tostring(msg)
    msgLabel.TextColor3 = HOME_COLORS.PurpleBright
end

offBtn.MouseButton1Click:Connect(function()
    Misc.disableAll()
    msgLabel.Text = "Tudo desligado."
    msgLabel.TextColor3 = HOME_MUTED
end)

diagBtn.MouseButton1Click:Connect(function()
    diagBox.Visible = not diagBox.Visible
    if diagBox.Visible then
        local ok, text = pcall(Misc.diagnose)
        text = ok and text or ("erro no diagnostico: " .. tostring(text))
        diagBox.Text = text
        if type(setclipboard) == "function" then
            pcall(setclipboard, text)
            msgLabel.Text = "Diagnostico copiado para a area de transferencia."
        end
    end
end)

refreshBadges()
end
Misc.__buildUI()

----------------------------------------------------------------
-- ABA SETTINGS: configs (salvar / carregar), tema e menu
----------------------------------------------------------------
;(function()
    local page = newPage("Settings", true)
    local Theme, Http = M.Theme, M.HttpService
    local UIS = game:GetService("UserInputService")
    local DIR, CFGDIR, META = "VisionX", "VisionX/configs", "VisionX/meta.json"
    local ROW = Color3.fromRGB(21, 10, 43)
    local RED = Color3.fromRGB(220, 70, 110)
    -- ids enviados pelo dono do script (rbxthumb carrega tanto Decal quanto Imagem)
    local ICON = {
        gear = 129921167608957, file = 77411291570590, save = 105235803082588, open = 109212156510921,
        check = 101283516774421, rename = 87426995929990, delete = 120166520000898, overwrite = 71797687531823,
        autosave = 83974457227919, autoload = 115805012785259, copy = 84887847232684, import = 118432604796860,
        theme = 135117979580603, size = 94160018604573, center = 104941571669836, off = 120528809675099,
        search = 103366307850375,
    }
    local canFile = type(writefile) == "function" and type(readfile) == "function" and type(isfile) == "function"

    local modules = { Combat = Combat, Visuals = Visuals, Survivor = Survivor, Killer = Killer, Misc = Misc }

    local meta = { autosave = false, autoload = false, last = "", scale = 80 }
    local selected, active, busy, lastJson = nil, nil, false, nil
    local renaming = nil -- config sendo renomeada
    local dates = {} -- nome -> quando foi salva
    local pending = {} -- recursos que a config pede mas nao ligaram agora (nao perde no auto save)

    ------------------------------------------------------------ arquivos
    local function ensureDirs()
        if type(makefolder) ~= "function" then return end
        for _, d in ipairs({ DIR, CFGDIR }) do
            pcall(function() if not (isfolder and isfolder(d)) then makefolder(d) end end)
        end
    end
    local function path(name) return CFGDIR .. "/" .. name .. ".json" end
    local function exists(name)
        local ok, r = pcall(isfile, path(name))
        return ok and r == true
    end
    local function saveMeta()
        if not canFile then return end
        ensureDirs()
        pcall(function() writefile(META, Http:JSONEncode(meta)) end)
    end
    if canFile then
        pcall(function()
            if isfile(META) then
                for k, v in pairs(Http:JSONDecode(readfile(META))) do
                    if type(meta[k]) == type(v) then meta[k] = v end
                end
            end
        end)
    end

    local names = {} -- lista de configs
    local function readList()
        local found, seen = {}, {}
        local function add(n)
            if n and not seen[n] and exists(n) then seen[n] = true found[#found + 1] = n end
        end
        for _, n in ipairs(names) do add(n) end
        if type(listfiles) == "function" then
            pcall(function()
                for _, f in ipairs(listfiles(CFGDIR)) do add(tostring(f):match("([^/\\]+)%.json$")) end
            end)
        end
        pcall(function()
            if isfile(DIR .. "/list.json") then
                for _, n in ipairs(Http:JSONDecode(readfile(DIR .. "/list.json"))) do add(n) end
            end
        end)
        table.sort(found, function(a, b) return a:lower() < b:lower() end)
        names = found
    end
    local function saveList()
        pcall(function() writefile(DIR .. "/list.json", Http:JSONEncode(names)) end)
    end

    if canFile then
        pcall(function()
            if isfile(DIR .. "/dates.json") then
                for k, v in pairs(Http:JSONDecode(readfile(DIR .. "/dates.json"))) do dates[k] = v end
            end
        end)
    end
    local function stamp(name, value)
        dates[name] = value
        pcall(function() writefile(DIR .. "/dates.json", Http:JSONEncode(dates)) end)
    end
    local function now() return os.date("%d/%m/%Y · %H:%M") end

    ------------------------------------------------------------ pegar / aplicar o estado
    local function snapshot()
        local data = { vx = 1, modules = {}, home = {} }
        for mname, mod in pairs(modules) do
            local S, on = {}, {}
            for k, v in pairs(mod.S) do
                local t = type(v)
                if k ~= "On" and (t == "number" or t == "string" or t == "boolean" or t == "table")
                    and pcall(function() Http:JSONEncode({ v }) end) then
                    S[k] = v
                end
            end
            for f, v in pairs(mod.S.On) do if v then on[f] = true end end
            for f in pairs(pending[mname] or {}) do
                if mod.S.On[f] then pending[mname][f] = nil else on[f] = true end
            end
            data.modules[mname] = { S = S, On = on }
        end
        for label, api in pairs(M.toggleApi or {}) do data.home[label] = api.get() == true end
        return data
    end

    local function encode() return Http:JSONEncode(snapshot()) end

    local function copyInto(dst, src)
        for k, v in pairs(src) do
            if k ~= "On" and dst[k] ~= nil and type(dst[k]) == type(v) then
                if type(v) == "table" then
                    -- mantem a mesma tabela: as telas guardam referencia a ela
                    local t = dst[k]
                    for kk, vv in pairs(t) do
                        if type(vv) == "boolean" and v[kk] == nil then t[kk] = false end
                    end
                    for kk, vv in pairs(v) do
                        if t[kk] == nil or type(t[kk]) == type(vv) then t[kk] = vv end
                    end
                else
                    dst[k] = v
                end
            end
        end
    end

    local function refreshUi()
        for _, fn in ipairs(VXRefresh) do pcall(fn) end
    end

    local function apply(data)
        pending = {}
        for mname, mod in pairs(modules) do
            local saved = type(data.modules) == "table" and data.modules[mname]
            if type(saved) == "table" and type(saved.S) == "table" then copyInto(mod.S, saved.S) end
        end
        refreshUi()
        for mname, mod in pairs(modules) do
            local saved = type(data.modules) == "table" and data.modules[mname]
            if type(saved) == "table" then
                local want = type(saved.On) == "table" and saved.On or {}
                local off = {}
                for f, v in pairs(mod.S.On) do if v and not want[f] then off[#off + 1] = f end end
                for _, f in ipairs(off) do pcall(mod.toggle, f, false) end
                for f, v in pairs(want) do
                    if v == true and not mod.S.On[f] then
                        pcall(mod.toggle, f, true)
                        if not mod.S.On[f] then
                            pending[mname] = pending[mname] or {}
                            pending[mname][f] = true
                        end
                    end
                end
                if mod.save then pcall(mod.save) end
            end
        end
        for label, api in pairs(M.toggleApi or {}) do
            local v = type(data.home) == "table" and data.home[label]
            if type(v) == "boolean" and (api.get() == true) ~= v then pcall(api.set, v) end
        end
        refreshUi()
    end

    ------------------------------------------------------------ interface
    local function mk(class, props, parent)
        local o = Instance.new(class)
        if o:IsA("GuiObject") then
            o.BorderSizePixel = 0
            o.ZIndex = ((parent and parent:IsA("GuiObject") and parent.ZIndex) or 43) + 1
        end
        for k, v in pairs(props) do o[k] = v end
        o.Parent = parent
        return o
    end
    local order = 0
    local function nextOrder() order = order + 1 return order end

    local holder = mk("Frame", {
        Size = UDim2.new(1, -14, 0, 0), Position = UDim2.fromOffset(4, 2),
        AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1,
    }, page)
    mk("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 6) }, holder)

    local function block(parent, h, bg)
        local f = mk("Frame", {
            Size = UDim2.new(1, 0, 0, h), LayoutOrder = nextOrder(),
            BackgroundColor3 = bg or CARD_BG, BackgroundTransparency = bg == false and 1 or 0,
        }, parent)
        if bg ~= false then homeCorner(f, 10) end
        return f
    end

    local function text(parent, str, size, x, y, w, h, font, color)
        return mk("TextLabel", {
            Position = UDim2.new(0, x, 0, y), Size = UDim2.new(w[1], w[2], 0, h),
            BackgroundTransparency = 1, Text = str, TextSize = size, FontFace = font or VXFont.Medium,
            TextColor3 = color or HOME_COLORS.White, TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd,
        }, parent)
    end

    local function icon(parent, key, size, props)
        local img = mk("ImageLabel", {
            Size = UDim2.fromOffset(size, size), BackgroundTransparency = 1,
            Image = "rbxthumb://type=Asset&id=" .. ICON[key] .. "&w=150&h=150",
            ScaleType = Enum.ScaleType.Fit,
        }, parent)
        for k, v in pairs(props or {}) do img[k] = v end
        return img
    end

    -- quadrado colorido atras do icone
    local function tile(parent, key, size, x)
        local t = mk("Frame", {
            Size = UDim2.fromOffset(size, size), AnchorPoint = Vector2.new(0, 0.5),
            Position = UDim2.new(0, x, 0.5, 0), BackgroundColor3 = HOME_COLORS.Purple,
        }, parent)
        homeCorner(t, 8)
        icon(t, key, size - 8, { Position = UDim2.fromOffset(4, 4) })
        return t
    end

    local function click(parent, props, fn)
        local b = mk("TextButton", { AutoButtonColor = false, Text = "", BackgroundColor3 = ROW }, parent)
        for k, v in pairs(props) do b[k] = v end
        homeCorner(b, 9)
        b.MouseButton1Click:Connect(function() fn(b) end)
        return b
    end

    -- botao com icone + texto centralizados
    local function iconButton(parent, key, str, props, fn)
        local b = click(parent, props, fn)
        local mid = mk("Frame", {
            AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromOffset(0, 20), AutomaticSize = Enum.AutomaticSize.X, BackgroundTransparency = 1,
        }, b)
        mk("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal, SortOrder = Enum.SortOrder.LayoutOrder,
            VerticalAlignment = Enum.VerticalAlignment.Center, Padding = UDim.new(0, 6),
        }, mid)
        icon(mid, key, 18, { LayoutOrder = 1 })
        local label = mk("TextLabel", {
            Size = UDim2.fromOffset(0, 20), AutomaticSize = Enum.AutomaticSize.X, LayoutOrder = 2,
            BackgroundTransparency = 1, FontFace = VXFont.Bold, Text = str, TextSize = 12,
            TextColor3 = HOME_COLORS.White,
        }, mid)
        return b, label
    end

    local function input(parent, hint, props)
        local box = mk("TextBox", {
            BackgroundColor3 = ROW, FontFace = VXFont.Medium, Text = "", PlaceholderText = hint, TextSize = 12,
            TextColor3 = HOME_COLORS.White, PlaceholderColor3 = HOME_MUTED,
            ClearTextOnFocus = false, ClipsDescendants = true,
        }, parent)
        for k, v in pairs(props) do box[k] = v end
        homeCorner(box, 9)
        return box
    end

    -- confirmar com dois toques
    local function confirm(b, label, fn)
        if b:GetAttribute("Confirm") then
            b:SetAttribute("Confirm", nil)
            label.Text = b:GetAttribute("Label")
            fn()
            return
        end
        b:SetAttribute("Label", label.Text)
        b:SetAttribute("Confirm", true)
        label.Text = "Toque de novo"
        task.delay(3, function()
            if b.Parent and b:GetAttribute("Confirm") then
                b:SetAttribute("Confirm", nil)
                label.Text = b:GetAttribute("Label")
            end
        end)
    end

    ------------------------------------------------------------ notificacao no canto de baixo
    local noteGui, noteId = nil, 0
    local function showNote(iconKey, title, detail)
        noteId = noteId + 1
        local id = noteId
        if noteGui then noteGui:Destroy() noteGui = nil end
        local parent = M.playerGui
        if not parent then return end
        if not noteGui and parent.FindFirstChild then
            local old = parent:FindFirstChild("VisionXNotify")
            if old then old:Destroy() end
        end
        -- tela propria: aparece mesmo com o menu fechado
        noteGui = mk("ScreenGui", { Name = "VisionXNotify", ResetOnSpawn = false, DisplayOrder = 1000 }, parent)
        if VXSession then VXSession.objs[#VXSession.objs + 1] = noteGui end
        if VXSession then VXSession.objs[#VXSession.objs + 1] = noteGui end
        local natal = Theme and Theme.natal
        local accent = natal and Color3.fromRGB(255, 36, 66) or Color3.fromRGB(168, 85, 247)
        local mono = Theme and Theme.mono
        if mono then accent = Color3.new(1, 1, 1) end
        -- so Frames e textos: nao bloqueia o toque nos botoes do jogo
        local card = mk("Frame", {
            AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, 280, 1, -8), Size = UDim2.fromOffset(236, 48),
            BackgroundColor3 = mono and Color3.fromRGB(14, 14, 14)
                or (natal and Color3.fromRGB(27, 6, 12) or Color3.fromRGB(18, 11, 30)),
            ClipsDescendants = true,
        }, noteGui)
        homeCorner(card, 10)
        homeStroke(card, accent, 1.2, 0)
        local t = mk("Frame", {
            Position = UDim2.fromOffset(7, 8), Size = UDim2.fromOffset(32, 32), BackgroundColor3 = accent,
        }, card)
        homeCorner(t, 8)
        local noteIcon = icon(t, iconKey, 24, { Position = UDim2.fromOffset(4, 4) })
        if mono then noteIcon.ImageColor3 = Color3.new(0, 0, 0) end
        text(card, title, 11, 47, 8, { 1, -54 }, 15, VXFont.ExtraBold, mono and Color3.new(1, 1, 1) or nil)
        text(card, detail, 10, 47, 25, { 1, -54 }, 14, VXFont.Medium, mono and Color3.fromRGB(160, 160, 160) or nil)
        local line = mk("Frame", {
            Position = UDim2.new(0, 10, 1, -6), Size = UDim2.new(1, -20, 0, 3), BackgroundColor3 = accent,
        }, card)
        homeCorner(line, 2)
        local shown = UDim2.new(1, -8, 1, -8)
        local ok = pcall(function()
            local tweens = game:GetService("TweenService")
            tweens:Create(card, TweenInfo.new(0.25, Enum.EasingStyle.Quad), { Position = shown }):Play()
            tweens:Create(line, TweenInfo.new(3, Enum.EasingStyle.Linear), { Size = UDim2.new(0, 0, 0, 3) }):Play()
        end)
        if not ok then card.Position = shown end
        task.delay(3, function()
            if id == noteId and noteGui then noteGui:Destroy() noteGui = nil end
        end)
    end
    local function notify(iconKey, title, detail)
        if VXSession and VXSession.dead then return end
        local ok, e = pcall(showNote, iconKey, title, detail)
        if not ok then warn("[VisionX Aviso] " .. tostring(e)) end
    end

    ------------------------------------------------------------ abas
    local top = block(holder, 32, false)
    tile(top, "gear", 32, 0)
    local tabs, tabButtons = {}, {}
    local status
    local function say(msg)
        status.Text = "Em uso: " .. (active or "nenhuma") .. (msg and ("  |  " .. msg) or "")
    end
    local function showTab(name)
        for n, frame in pairs(tabs) do frame.Visible = n == name end
        for n, b in pairs(tabButtons) do
            VXTabSelect(b, n == name, HOME_COLORS.White, HOME_MUTED)
        end
        page.CanvasPosition = Vector2.new(0, 0)
    end
    local bar = mk("Frame", {
        Position = UDim2.fromOffset(38, -1), Size = UDim2.new(1, -38, 0, 34), BackgroundTransparency = 1,
    }, top)
    tabButtons = VXTabBar(bar, 0, { "Salvas", "Compartilhar", "Menu" },
        { Purple = HOME_COLORS.Purple, White = HOME_COLORS.White }, ROW)
    for name, b in pairs(tabButtons) do
        b.MouseButton1Click:Connect(function() showTab(name) end)
    end
    status = text(holder, "", 10, 0, 0, { 1, 0 }, 12, VXFont.Medium, HOME_MUTED)
    status.LayoutOrder = nextOrder()
    for _, name in ipairs({ "Salvas", "Compartilhar", "Menu" }) do
        local f = mk("Frame", {
            Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
            LayoutOrder = nextOrder(), BackgroundTransparency = 1,
        }, holder)
        mk("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 6) }, f)
        tabs[name] = f
    end

    ------------------------------------------------------------ aba Salvas
    local renderList, nameBox, createLabel

    local function cleanName(n)
        n = tostring(n or ""):gsub("[%c/\\:%*%?\"<>|%.]", "")
        n = n:match("^%s*(.-)%s*$") or ""
        return n:sub(1, 24)
    end

    local function write(name, json)
        ensureDirs()
        local ok = pcall(writefile, path(name), json)
        if not ok then return false end
        if not table.find(names, name) then names[#names + 1] = name end
        readList()
        saveList()
        stamp(name, now())
        return true
    end

    local function use(name, json)
        active, selected, lastJson = name, name, json
        meta.last = name
        saveMeta()
    end

    local function forget(name)
        local i = table.find(names, name)
        if i then table.remove(names, i) end
        readList()
        saveList()
    end

    local function stopRename()
        renaming = nil
        nameBox.Text = ""
        createLabel.Text = "Criar e salvar"
    end

    local function load(name)
        if busy then return end
        if not name or not exists(name) then say("escolha uma config da lista") return end
        busy = true
        say("carregando...")
        task.spawn(function()
            local ok, e = pcall(function()
                local data = Http:JSONDecode(readfile(path(name)))
                assert(type(data) == "table" and data.vx == 1, "arquivo invalido")
                apply(data)
            end)
            busy = false
            if ok then
                use(name, encode())
                renderList()
                say("carregada")
                notify("open", "Config carregada", name .. " está em uso")
            else
                warn("[VisionX Config] " .. tostring(e))
                say("erro ao carregar")
            end
        end)
    end

    local function doRename(new)
        local old = renaming
        if new == "" or new == old then stopRename() say() return end
        if exists(new) then say("esse nome ja existe") return end
        if type(delfile) ~= "function" then say("seu executor nao apaga arquivos") return end
        local ok, json = pcall(readfile, path(old))
        local when = dates[old]
        if not ok or not write(new, json) then say("nao consegui renomear") return end
        pcall(delfile, path(old))
        stamp(new, when)
        stamp(old, nil)
        forget(old)
        if active == old then active = new end
        if selected == old then selected = new end
        if meta.last == old then meta.last = new saveMeta() end
        stopRename()
        renderList()
        say("renomeada")
        notify("rename", "Config renomeada", old .. " agora é " .. new)
    end

    local createRow = block(tabs.Salvas, 32, false)
    nameBox = input(createRow, "Digite o nome da config...", { Size = UDim2.new(1, -140, 1, 0) })
    local _
    _, createLabel = iconButton(createRow, "save", "Criar e salvar", {
        Position = UDim2.new(1, -134, 0, 0), Size = UDim2.new(0, 134, 1, 0), BackgroundColor3 = HOME_COLORS.Purple,
    }, function()
        if not canFile then say("seu executor nao salva arquivos") return end
        if busy then return end
        local name = cleanName(nameBox.Text)
        if renaming then doRename(name) return end
        if name == "" then
            local i = 1
            while exists("Config " .. i) do i = i + 1 end
            name = "Config " .. i
        end
        if exists(name) then say("esse nome ja existe, use Sobrescrever") return end
        local json = encode()
        if write(name, json) then
            use(name, json)
            nameBox.Text = ""
            renderList()
            say("salva")
            notify("save", "Config salva", name .. " foi criada")
        else
            say("nao consegui salvar")
        end
    end)

    local searchRow = block(tabs.Salvas, 26, false)
    local countLabel = text(searchRow, "", 11, 0, 0, { 0.45, 0 }, 26, VXFont.Bold, HOME_MUTED)
    local searchHolder = mk("Frame", {
        Position = UDim2.new(0.45, 4, 0, 0), Size = UDim2.new(0.55, -4, 1, 0), BackgroundColor3 = ROW,
    }, searchRow)
    homeCorner(searchHolder, 9)
    icon(searchHolder, "search", 14, { Position = UDim2.fromOffset(8, 6) })
    local searchBox = input(searchHolder, "Buscar configuração...", {
        Position = UDim2.fromOffset(28, 0), Size = UDim2.new(1, -32, 1, 0), BackgroundTransparency = 1,
        TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left,
    })

    local listFrame = mk("Frame", {
        Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
        LayoutOrder = nextOrder(), BackgroundTransparency = 1,
    }, tabs.Salvas)
    mk("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 5) }, listFrame)

    renderList = function()
        for _, c in ipairs(listFrame:GetChildren()) do
            if c:IsA("GuiObject") then c:Destroy() end
        end
        countLabel.Text = "MINHAS CONFIGS (" .. #names .. ")"
        local query = string.lower(searchBox.Text or "")
        local shown = 0
        for i, name in ipairs(names) do
            if query == "" or string.find(string.lower(name), query, 1, true) then
                shown = shown + 1
                local row = click(listFrame, {
                    Size = UDim2.new(1, 0, 0, 42), LayoutOrder = i, BackgroundColor3 = CARD_BG, Name = name,
                }, function()
                    selected = name
                    renderList()
                    say("selecionada: " .. name)
                end)
                local stroke = homeStroke(row, HOME_COLORS.PurpleBright, 1.5, name == selected and 0 or 1)
                stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                tile(row, "file", 30, 6)
                text(row, name, 12, 44, 5, { 1, -140 }, 16, VXFont.Bold)
                text(row, (dates[name] and ("Salva em " .. dates[name]) or "Salva") .. (name == active and " · em uso" or ""),
                    10, 44, 22, { 1, -140 }, 14, VXFont.Medium, HOME_MUTED)
                if name == active then
                    icon(row, "check", 20, { Position = UDim2.new(1, -90, 0.5, -10) })
                end
                local edit = click(row, {
                    Position = UDim2.new(1, -64, 0.5, -14), Size = UDim2.fromOffset(28, 28), Name = "Renomear",
                }, function()
                    if busy then return end
                    if renaming == name then stopRename() say() return end
                    renaming = name
                    nameBox.Text = name
                    createLabel.Text = "Salvar nome"
                    say("mude o nome em cima e toque em Salvar nome")
                end)
                icon(edit, "rename", 18, { Position = UDim2.fromOffset(5, 5) })
                local del = click(row, {
                    Position = UDim2.new(1, -32, 0.5, -14), Size = UDim2.fromOffset(28, 28), Name = "Excluir",
                }, function(b)
                    if busy then return end
                    if type(delfile) ~= "function" then say("seu executor nao apaga arquivos") return end
                    if not b:GetAttribute("Confirm") then
                        b:SetAttribute("Confirm", true)
                        b.BackgroundColor3 = RED
                        say("toque de novo na lixeira para excluir " .. name)
                        task.delay(3, function()
                            if b.Parent then
                                b:SetAttribute("Confirm", nil)
                                b.BackgroundColor3 = ROW
                            end
                        end)
                        return
                    end
                    pcall(delfile, path(name))
                    stamp(name, nil)
                    forget(name)
                    if renaming == name then stopRename() end
                    if active == name then active = nil end
                    if meta.last == name then meta.last = "" saveMeta() end
                    if selected == name then selected = nil end
                    renderList()
                    say("excluida")
                    notify("delete", "Config excluída", name .. " foi apagada")
                end)
                icon(del, "delete", 18, { Position = UDim2.fromOffset(5, 5) })
            end
        end
        if shown == 0 then
            local empty = text(listFrame, #names == 0 and "Nenhuma config salva ainda." or "Nada encontrado.",
                11, 0, 0, { 1, 0 }, 26, VXFont.Medium, HOME_MUTED)
            empty.TextXAlignment = Enum.TextXAlignment.Center
        end
    end
    searchBox:GetPropertyChangedSignal("Text"):Connect(function() renderList() end)

    local actions = block(tabs.Salvas, 32, false)
    iconButton(actions, "open", "Carregar", { Size = UDim2.new(0.5, -3, 1, 0) }, function() load(selected) end)
    local overwriteLabel
    local overwrite
    overwrite, overwriteLabel = iconButton(actions, "overwrite", "Sobrescrever", {
        Position = UDim2.new(0.5, 3, 0, 0), Size = UDim2.new(0.5, -3, 1, 0),
    }, function()
        if busy then return end
        local name = selected
        if not name or not exists(name) then say("escolha uma config da lista") return end
        confirm(overwrite, overwriteLabel, function()
            local json = encode()
            if write(name, json) then
                use(name, json)
                renderList()
                say("sobrescrita")
                notify("overwrite", "Config atualizada", name .. " foi sobrescrita")
            end
        end)
    end)

    local switches = block(tabs.Salvas, 44, false)
    local function switch(x, key, iconKey, title, hint, onChange)
        local row = click(switches, {
            Position = UDim2.new(x, x == 0 and 0 or 3, 0, 0), Size = UDim2.new(0.5, -3, 1, 0),
            BackgroundColor3 = CARD_BG, Name = title,
        }, function() end)
        tile(row, iconKey, 26, 6)
        text(row, title, 11, 37, 7, { 1, -80 }, 15, VXFont.Bold)
        text(row, hint, 10, 37, 23, { 1, -80 }, 13, VXFont.Medium, HOME_MUTED)
        local pill = mk("Frame", { Size = UDim2.fromOffset(34, 18), Position = UDim2.new(1, -40, 0.5, -9) }, row)
        homeCorner(pill, 9)
        local knob = mk("Frame", { Size = UDim2.fromOffset(14, 14), BackgroundColor3 = HOME_COLORS.White }, pill)
        homeCorner(knob, 7)
        local function render()
            pill.BackgroundColor3 = meta[key] and HOME_COLORS.Purple or HOME_COLORS.PurpleDark
            knob.Position = UDim2.fromOffset(meta[key] and 18 or 2, 2)
        end
        render()
        row.MouseButton1Click:Connect(function()
            meta[key] = not meta[key]
            render()
            saveMeta()
            if onChange then onChange(meta[key]) end
        end)
    end
    switch(0, "autosave", "autosave", "Auto salvar", "Na config em uso", function(on)
        if on and not active then say("carregue ou salve uma config primeiro") end
        notify("autosave", on and "Auto salvar ligado" or "Auto salvar desligado",
            not on and "As mudanças não serão gravadas" or (active and ("Salvando na config: " .. active) or "Carregue ou salve uma config"))
    end)
    switch(0.5, "autoload", "autoload", "Carregar ao abrir", "A última config", function(on)
        notify("autoload", on and "Carregar ao abrir ligado" or "Carregar ao abrir desligado",
            on and (meta.last ~= "" and ("Vai abrir com: " .. meta.last) or "Salve uma config primeiro") or "O script abre sem config")
    end)

    ------------------------------------------------------------ cartao com icone, titulo e botoes
    local function optionCard(parent, iconKey, title, hint, reserve, h)
        local c = block(parent, h or 46)
        local head = mk("Frame", { Size = UDim2.new(1, 0, 0, 46), BackgroundTransparency = 1 }, c)
        tile(head, iconKey, 32, 7)
        text(head, title, 12, 46, 7, { 1, -(54 + reserve) }, 16, VXFont.Bold)
        local sub = text(head, hint, 10, 46, 25, { 1, -(54 + reserve) }, 14, VXFont.Medium, HOME_MUTED)
        return c, head, sub
    end
    local function sideButton(parent, str, w, offset, fn)
        return click(parent, {
            Position = UDim2.new(1, -offset, 0.5, -14), Size = UDim2.fromOffset(w, 28),
            FontFace = VXFont.Bold, Text = str, TextSize = 11, TextColor3 = HOME_COLORS.White,
        }, fn)
    end

    ------------------------------------------------------------ aba Compartilhar
    local codeBox
    -- codigo de 8 digitos: a config fica guardada num Firebase Realtime Database (seu).
    -- endereco do banco; vazio = usa o codigo longo de antes
    local Share = { URL = "https://visionxcodes-default-rtdb.firebaseio.com" }
    function Share.request(method, code, body)
        local req = request or http_request or (syn and syn.request) or (http and http.request)
        if type(req) ~= "function" then return nil end
        local ok, res = pcall(req, {
            Url = (Share.URL:gsub("/+$", "")) .. "/configs/" .. code .. ".json", Method = method,
            Headers = { ["Content-Type"] = "application/json" }, Body = body,
        })
        if not ok or type(res) ~= "table" then return nil end
        return res.StatusCode, res.Body
    end
    function Share.upload(json)
        local random = Random.new()
        for _ = 1, 3 do -- codigo ja usado e recusado pelo banco: tenta outro
            local code = tostring(random:NextInteger(10000000, 99999999))
            local status = Share.request("PUT", code, Http:JSONEncode(json))
            if status == 200 then return code end
            if status ~= 401 and status ~= 403 then break end
        end
        return nil
    end
    function Share.download(code)
        local status, body = Share.request("GET", code)
        if status ~= 200 then return nil, "sem conexao com o servidor" end
        local ok, json = pcall(function() return Http:JSONDecode(body) end)
        if not ok or type(json) ~= "string" then return nil, "codigo nao encontrado" end
        return json
    end
    -- mesma config = mesmo codigo: lembra o ultimo de cada uma e confere no banco
    function Share.same(a, b)
        if type(a) ~= "table" or type(b) ~= "table" then return a == b end
        for k, v in pairs(a) do
            if not Share.same(v, b[k]) then return false end
        end
        for k in pairs(b) do
            if a[k] == nil then return false end
        end
        return true
    end
    function Share.code(key, json)
        local codes = {}
        if canFile then
            pcall(function()
                if isfile(DIR .. "/codes.json") then codes = Http:JSONDecode(readfile(DIR .. "/codes.json")) end
            end)
        end
        if type(codes) ~= "table" then codes = {} end
        local last = codes[key]
        if type(last) == "string" then
            local remote = Share.download(last)
            if remote then
                local ok, equal = pcall(function()
                    return Share.same(Http:JSONDecode(remote), Http:JSONDecode(json))
                end)
                if ok and equal then return last end
            end
        end
        local code = Share.upload(json)
        if code and canFile then
            codes[key] = code
            ensureDirs()
            pcall(function() writefile(DIR .. "/codes.json", Http:JSONEncode(codes)) end)
        end
        return code
    end
    -- copia TUDO do arquivo salvo (config selecionada ou em uso); sem arquivo, o estado atual
    function Share.content()
        local name = selected or active
        if canFile and name and exists(name) then
            local ok, data = pcall(function() return Http:JSONDecode(readfile(path(name))) end)
            if ok and type(data) == "table" and data.vx == 1 then
                data.name = name
                return Http:JSONEncode(data), name
            end
        end
        return encode(), nil
    end

    local codeBox
    local _, copyHead = optionCard(tabs.Compartilhar, "copy", "Copiar minha config",
        Share.URL ~= "" and "Gera um código de 8 dígitos" or "Gera um código para enviar", 84)
    sideButton(copyHead, "COPIAR", 76, 84, function()
        if busy then return end
        local text, name = Share.content()
        if Share.URL ~= "" then
            busy = true
            say("gerando codigo...")
            local ok, code = pcall(Share.code, name or "*atual", text)
            busy = false
            if not ok or not code then say("nao consegui gerar o codigo") return end
            text = code
        end
        codeBox.Text = Share.URL ~= "" and text or ""
        if type(setclipboard) == "function" and pcall(setclipboard, text) then
            say("codigo copiado" .. (name and (" (" .. name .. ")") or ""))
            notify("copy", "Código copiado", Share.URL ~= "" and text or "Agora é só enviar")
        else
            codeBox.Text = text
            say("copie o texto da caixa")
        end
    end)
    codeBox = input(tabs.Compartilhar, "Cole o código aqui...", {
        Size = UDim2.new(1, 0, 0, 34), LayoutOrder = nextOrder(),
    })
    local _, importHead = optionCard(tabs.Compartilhar, "import", "Importar código", "Salva como config nova e aplica", 92)
    sideButton(importHead, "IMPORTAR", 84, 92, function()
        if busy then return end
        local json = codeBox.Text:match("^%s*(.-)%s*$")
        if json:match("^%d%d%d%d%d%d%d%d$") then
            if Share.URL == "" then say("codigo de 8 digitos sem servidor configurado") return end
            busy = true
            say("buscando codigo...")
            local ok, found, why = pcall(Share.download, json)
            busy = false
            if not ok or not found then say(ok and why or "erro ao buscar") return end
            json = found
        end
        local ok, data = pcall(function() return Http:JSONDecode(json) end)
        if not ok or type(data) ~= "table" or data.vx ~= 1 then say("codigo invalido") return end
        local base = type(data.name) == "string" and cleanName(data.name) or ""
        if base == "" then base = "Importada" end
        local name, i = base, 2
        while canFile and exists(name) do name = base .. " " .. i i = i + 1 end
        if canFile and write(name, json) then
            selected = name
            codeBox.Text = ""
            renderList()
            load(name)
        else
            apply(data)
            say("aplicada")
        end
    end)

    ------------------------------------------------------------ aba Menu
    if Theme then
        local _, themeHead = optionCard(tabs.Menu, "theme", "Tema do menu", "Escolha o visual", 180)
        local pb, roxo, natal
        local function current()
            if Theme.mono then return "pb" end
            return Theme.natal
        end
        local function mark()
            local now = current()
            pb.Text = now == "pb" and "P&B ✓" or "P&B"
            roxo.Text = now == false and "ROXO ✓" or "ROXO"
            natal.Text = now == true and "NATAL ✓" or "NATAL"
        end
        local function set(value)
            if current() ~= value then Theme.set(value) end
            mark()
        end
        pb = sideButton(themeHead, "P&B", 54, 180, function() set("pb") end)
        roxo = sideButton(themeHead, "ROXO", 54, 122, function() set(false) end)
        natal = sideButton(themeHead, "NATAL", 54, 64, function() set(true) end)
        mark()
    end

    local sizeCard, _, sizeHint = optionCard(tabs.Menu, "size", "Tamanho do menu", "", 0, 72)
    local track = mk("TextButton", {
        Position = UDim2.fromOffset(12, 46), Size = UDim2.new(1, -24, 0, 22), BackgroundTransparency = 1,
        Text = "", AutoButtonColor = false,
    }, sizeCard)
    local rail = mk("Frame", {
        Size = UDim2.new(1, 0, 0, 6), Position = UDim2.new(0, 0, 0.5, -3), BackgroundColor3 = HOME_COLORS.PurpleDark,
    }, track)
    homeCorner(rail, 3)
    local fill = mk("Frame", { BackgroundColor3 = HOME_COLORS.Purple }, rail)
    homeCorner(fill, 3)
    local function renderSize()
        sizeHint.Text = meta.scale .. "%  (de 50% até 100%)"
        fill.Size = UDim2.new((meta.scale - 50) / 50, 0, 1, 0)
    end
    renderSize()
    track.InputBegan:Connect(function(i)
        if i.UserInputType ~= Enum.UserInputType.Touch and i.UserInputType ~= Enum.UserInputType.MouseButton1 then return end
        page.ScrollingEnabled = false
        local function set(px)
            local f = math.clamp((px - rail.AbsolutePosition.X) / math.max(rail.AbsoluteSize.X, 1), 0, 1)
            meta.scale = math.floor((50 + 50 * f) / 5 + 0.5) * 5
            renderSize()
        end
        set(i.Position.X)
        local move, stop
        move = VXC(UIS.InputChanged, function(c)
            if c == i or c.UserInputType == Enum.UserInputType.MouseMovement then set(c.Position.X) end
        end)
        stop = i.Changed:Connect(function()
            if i.UserInputState == Enum.UserInputState.End then
                move:Disconnect()
                stop:Disconnect()
                page.ScrollingEnabled = true
                saveMeta()
                -- so aplica ao soltar, para o menu nao fugir do dedo
                if M.setScale then M.setScale(meta.scale / 100) end
            end
        end)
    end)

    local _, centerHead = optionCard(tabs.Menu, "center", "Centralizar o menu", "Volta para o meio da tela", 110)
    sideButton(centerHead, "CENTRALIZAR", 102, 110, function()
        if M.centerMenu then M.centerMenu() end
    end)

    local _, offHead = optionCard(tabs.Menu, "off", "Desligar tudo", "Desliga todas as funções", 110)
    local off
    off = sideButton(offHead, "DESLIGAR", 102, 110, function()
        confirm(off, off, function()
            pending = {}
            for _, mod in pairs(modules) do pcall(mod.disableAll) end
            for _, api in pairs(M.toggleApi or {}) do
                if api.get() then pcall(api.set, false) end
            end
            refreshUi()
            say("tudo desligado")
            notify("off", "Tudo desligado", "Todas as funções foram desligadas")
        end)
    end)
    showTab("Salvas")

    ------------------------------------------------------------ inicio
    if canFile then
        ensureDirs()
        readList()
        if meta.last ~= "" and exists(meta.last) then selected = meta.last end
    end
    renderList()
    say(not canFile and "seu executor nao salva arquivos" or nil)
    if M.setScale and meta.scale ~= 80 then M.setScale(meta.scale / 100) end

    if canFile and meta.autoload and selected then
        task.delay(1.5, function()
            if not active then load(selected) end
        end)
    end

    task.spawn(function()
        while page.Parent do
            task.wait(3)
            if not page.Parent then break end
            if meta.autosave and active and not busy and canFile then
                pcall(function()
                    local json = encode()
                    if json ~= lastJson then
                        writefile(path(active), json)
                        lastJson = json
                        stamp(active, now())
                        notify("autosave", "Salvo automaticamente", "Mudanças gravadas em " .. active)
                    end
                end)
            end
        end
    end)
end)()

-- o botao Fechar do menu desliga as funcoes das 5 abas
if VXSession then
    for _, mod in pairs({ Combat, Visuals, Survivor, Killer, Misc }) do
        VXSession.cleaners[#VXSession.cleaners + 1] = mod.disableAll
    end
end
