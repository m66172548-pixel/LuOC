local utf8 = require("utf8")

function love.load()
    history = { "hello! wis is LuOC." } -- Приветствие сразу как первая строка в истории
    text = ""
    showCursor = true
    timer = 0
    lineHeight = 25
    love.keyboard.setTextInput(true)
end

function love.update(dt)
    timer = timer + dt
    if timer > 0.5 then
        showCursor = not showCursor
        timer = 0
    end
end

function love.textinput(t)
    text = text .. t
end

function love.keypressed(key)
    if key == "backspace" then
        local byteoffset = utf8.offset(text, -1)
        if byteoffset then
            text = string.sub(text, 1, byteoffset - 1)
        end
        elseif key == "return" then
        if text ~= "" then
            table.insert(history, "> " .. text)
            checkInput(text) -- <-- ВОТ ЭТУ СТРОЧКУ НУЖНО ДОБАВИТЬ
            text = ""
        end
    end
end

function love.draw()
    love.graphics.setColor(1, 1, 1)
    local screenHeight = love.graphics.getHeight()
    local totalHeight = (#history + 1) * lineHeight + 20
    local scrollY = 0

    -- Если строк стало много, сдвигаем экран вверх вместе со строкой ввода
    if totalHeight > screenHeight - 40 then
        scrollY = (screenHeight - 40) - totalHeight
    end

    love.graphics.push()
    love.graphics.translate(10, 10 + scrollY)

    -- Рисуем все сохранённые строки сверху вниз
    for i, line in ipairs(history) do
        love.graphics.print(line, 0, (i - 1) * lineHeight)
    end

    -- Рисуем текущую строку с твоим мигающим курсором на уровень ниже
    local cursor = showCursor and "|" or ""
    love.graphics.print("> " .. text .. cursor, 0, #history * lineHeight)

    love.graphics.pop(HMS)
end
function checkInput(str)
    if str == "?" then
        table.insert(history, "command: Clock,OC,Clear")
    elseif str == "Clock" then
        table.insert(history, "Time: " .. os.date("%H:%M:%S"))
    elseif str == "OC" then
        table.insert(history, "OC:LuOC version:0.9")
  elseif str == "clear" then
      table.insert(history, "error 1")
        else history = {"hello!whis is LuOC."}
            end
            end