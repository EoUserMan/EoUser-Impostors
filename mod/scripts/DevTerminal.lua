-- EoUser's Impostor - Android Developer Terminal UI
-- Psych Engine 0.7.x Lua script. UI uses touch/mouse buttons so it can be used
-- on Android builds that map screen taps to mouse input.
-- This is a command launcher UI; arbitrary shell/Lua execution is intentionally unsupported.

local opened = false
local screenW, screenH = 1280, 720
local panelX, panelY = 280, 115
local panelW, panelH = 720, 490
local lastTap = false
local status = "Terminal pronto. Escolha um comando."
local statusTimer = 0

local function makeBox(tag, x, y, w, h, color, camera)
    makeLuaSprite(tag, nil, x, y)
    makeGraphic(tag, w, h, color)
    setObjectCamera(tag, camera or 'other')
    addLuaSprite(tag, true)
end

local function makeLabel(tag, text, x, y, w, size, color, camera)
    makeLuaText(tag, text, w, x, y)
    setTextSize(tag, size)
    setTextColor(tag, color or 'FFFFFF')
    setTextFont(tag, 'vcr.ttf')
    setObjectCamera(tag, camera or 'other')
    addLuaText(tag, true)
end

local function hide(tag)
    if luaSpriteExists(tag) then setProperty(tag .. '.visible', false) end
    if luaTextExists(tag) then setProperty(tag .. '.visible', false) end
end

local function show(tag)
    if luaSpriteExists(tag) then setProperty(tag .. '.visible', true) end
    if luaTextExists(tag) then setProperty(tag .. '.visible', true) end
end

local function setStatus(message)
    status = message
    if luaTextExists('eouser_terminal_status') then
        setTextString('eouser_terminal_status', status)
    end
end

local function closeTerminal()
    opened = false
    local tags = {
        'eouser_terminal_dim','eouser_terminal_panel','eouser_terminal_header',
        'eouser_terminal_title','eouser_terminal_subtitle','eouser_terminal_status',
        'eouser_terminal_close','eouser_terminal_close_text',
        'eouser_terminal_dark','eouser_terminal_dark_text',
        'eouser_terminal_normal','eouser_terminal_normal_text',
        'eouser_terminal_chance','eouser_terminal_chance_text',
        'eouser_terminal_help','eouser_terminal_help_text',
        'eouser_terminal_clear','eouser_terminal_clear_text',
        'eouser_terminal_log'
    }
    for _, tag in ipairs(tags) do hide(tag) end
end

local function openTerminal()
    opened = true
    local tags = {
        'eouser_terminal_dim','eouser_terminal_panel','eouser_terminal_header',
        'eouser_terminal_title','eouser_terminal_subtitle','eouser_terminal_status',
        'eouser_terminal_close','eouser_terminal_close_text',
        'eouser_terminal_dark','eouser_terminal_dark_text',
        'eouser_terminal_normal','eouser_terminal_normal_text',
        'eouser_terminal_chance','eouser_terminal_chance_text',
        'eouser_terminal_help','eouser_terminal_help_text',
        'eouser_terminal_clear','eouser_terminal_clear_text',
        'eouser_terminal_log'
    }
    for _, tag in ipairs(tags) do show(tag) end
end

local function button(tag, label, x, y, w, h, color)
    makeBox(tag, x, y, w, h, color)
    makeLabel(tag .. '_text', label, x + 12, y + 10, w - 24, 22, 'FFFFFF')
end

local function hit(x, y, w, h)
    local mx = getMouseX('other')
    local my = getMouseY('other')
    return mouseClicked('left') and mx >= x and mx <= x + w and my >= y and my <= y + h
end

function onCreatePost()
    makeBox('eouser_terminal_toggle', 1110, 625, 145, 62, '542A86', 'other')
    makeLabel('eouser_terminal_toggle_text', 'TERMINAL', 1122, 644, 125, 24, 'FFFFFF', 'other')

    makeBox('eouser_terminal_dim', 0, 0, screenW, screenH, '99000000')
    makeBox('eouser_terminal_panel', panelX, panelY, panelW, panelH, '171525')
    makeBox('eouser_terminal_header', panelX, panelY, panelW, 64, '35215A')
    makeLabel('eouser_terminal_title', 'EOUSER // DEV TERMINAL', panelX + 26, panelY + 16, 540, 30, 'FFFFFF')
    makeLabel('eouser_terminal_subtitle', 'ANDROID TEST CONSOLE  |  ALLOWLISTED COMMANDS ONLY', panelX + 28, panelY + 82, 660, 22, 'B9A8D8')
    button('eouser_terminal_close', 'FECHAR', panelX + 590, panelY + 14, 105, 38, '713D83')
    makeLabel('eouser_terminal_close_text', 'FECHAR', panelX + 602, panelY + 22, 95, 20, 'FFFFFF')
    makeLabel('eouser_terminal_log', '> aguardando comando...', panelX + 28, panelY + 130, 650, 28, '8FFFA5')
    makeLabel('eouser_terminal_status', status, panelX + 28, panelY + 175, 660, 44, 'FFFFFF')

    button('eouser_terminal_dark', '/set EoUser DarkExplorer', panelX + 28, panelY + 245, 660, 54, '56348A')
    makeLabel('eouser_terminal_dark_text', '/set EoUser DarkExplorer', panelX + 48, panelY + 260, 620, 26, 'FFFFFF')
    button('eouser_terminal_normal', '/set EoUser Normal', panelX + 28, panelY + 310, 320, 50, '34415F')
    makeLabel('eouser_terminal_normal_text', '/set EoUser Normal', panelX + 45, panelY + 323, 290, 24, 'FFFFFF')
    button('eouser_terminal_chance', '/chance EoUser', panelX + 368, panelY + 310, 320, 50, '34415F')
    makeLabel('eouser_terminal_chance_text', '/chance EoUser', panelX + 388, panelY + 323, 290, 24, 'FFFFFF')
    button('eouser_terminal_help', '/help', panelX + 28, panelY + 372, 320, 50, '34415F')
    makeLabel('eouser_terminal_help_text', '/help', panelX + 45, panelY + 385, 290, 24, 'FFFFFF')
    button('eouser_terminal_clear', '/clear', panelX + 368, panelY + 372, 320, 50, '713D45')
    makeLabel('eouser_terminal_clear_text', '/clear', panelX + 388, panelY + 385, 290, 24, 'FFFFFF')
    closeTerminal()
end

function onUpdate(elapsed)
    if keyboardJustPressed('F2') then
        if opened then closeTerminal() else openTerminal() end
    end

    if not opened then
        if hit(1110, 625, 145, 62) then openTerminal() end
        return
    end

    if hit(panelX + 590, panelY + 14, 105, 38) then
        closeTerminal()
        return
    end

    if hit(panelX + 28, panelY + 245, 660, 54) then
        setVar('eouserNextGameOverVariant', 'DarkExplorer')
        setStatus('OK: DarkExplorer programado para a proxima derrota.')
        setTextString('eouser_terminal_log', '> /set EoUser DarkExplorer')
    elseif hit(panelX + 28, panelY + 310, 320, 50) then
        setVar('eouserNextGameOverVariant', 'Normal')
        setStatus('OK: aparencia normal programada para a proxima derrota.')
        setTextString('eouser_terminal_log', '> /set EoUser Normal')
    elseif hit(panelX + 368, panelY + 310, 320, 50) then
        setStatus('EoUser: chance aleatoria configurada em 0,1% (1 em 1.000).')
        setTextString('eouser_terminal_log', '> /chance EoUser')
    elseif hit(panelX + 28, panelY + 372, 320, 50) then
        setStatus('/set EoUser DarkExplorer | /set EoUser Normal | /chance EoUser | /clear')
        setTextString('eouser_terminal_log', '> /help')
    elseif hit(panelX + 368, panelY + 372, 320, 50) then
        setVar('eouserNextGameOverVariant', '')
        setStatus('OK: alteracao programada removida.')
        setTextString('eouser_terminal_log', '> /clear')
    end
end
