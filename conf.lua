function love.conf(t)
    local major = love.getVersion()

    t.window.title = "LuOC"
    t.window.resizable = true
    t.window.fullscreen = false
    t.window.vsync = 1

    if major >= 12 then
        -- LÖVE 12 moved high-DPI out of t.window and made depth a flag.
        t.highdpi = true
        
        t.graphics.renderers = {"opengl"}
    else
        -- LÖVE 11.x settings.
        t.window.highdpi = true
        
    end

    -- Android packaging (used when exporting this project as an APK)
    t.packageName = "com.example.pyoc"
    -- Gives each project its own love.filesystem save directory.
    t.identity = "com.example.pyoc"
    -- auto | portrait | landscape | sensorLandscape
    t.screenOrientation = "auto"
end
