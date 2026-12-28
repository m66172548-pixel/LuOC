  function checkInput(str)
   local cmd, args = str:match("^(%S+)%s*(.*)$")
    if not cmd then return end

    -- 2. Проверяем команды
    if cmd == "?" then
        table.insert(history, "command: clock, OC, clear, create, wf")
    elseif cmd == "clock" then
        table.insert(history, "Time: " .. os.date("%H:%M:%S"))
    elseif cmd == "OC" then
        table.insert(history, "OC: LuOC version: 0.9")
    elseif cmd == "clear" then
        history = {"Hello! this is LuOC."}
    elseif str == "just monika" then
        error("just monika")
    elseif cmd == "create" then
        local filename, content = args:match("^(%S+)%s*(.*)$")
        if filename and filename ~= "" then
            love.filesystem.write(filename, content or "")
            table.insert(history, "Created file: " .. filename)
        else
            table.insert(history, "error 2: enter filename")
        end
    elseif cmd == "wf" then
        local files = love.filesystem.getDirectoryItems("")
        if #files == 0 then
            table.insert(history, "Files: empty")
            table.insert(history, "Files: " .. table.concat(files, ", "))
            end
            elseif cmd == "rf" then
        if args ~= "" and love.filesystem.getInfo(args) then
            local content = love.filesystem.read(args)
            if content == "" then
                table.insert(history, "[empty file]")
            else
                table.insert(history, content)
            end
        else
            table.insert(history, "error 3: file not found")
        end
    else
        table.insert(history, "error 1")
    end
         end