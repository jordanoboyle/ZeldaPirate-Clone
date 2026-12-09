-- Game Resolution (the "virtual screen")
GAME_WIDTH  = 320
GAME_HEIGHT = 240
SCALE       = 3

-- Layout
HUD_HEIGHT  = 32
TILE_SIZE   = 16

function love.load()
    --Keeps pixels sharp when scaled up
    love.graphics.setDefaultFilter("nearest", "nearest")

    --The small canvas the whole game draws on
    canvas = love.graphics.newCanvas(GAME_WIDTH, GAME_HEIGHT)

    -- CC (The Player)
    local playfieldHeight = GAME_HEIGHT - HUD_HEIGHT

    player = {
        x     = (GAME_WIDTH - TILE_SIZE) / 2,
        y     = HUD_HEIGHT + (playfieldHeight - TILE_SIZE) / 2,
        size  = TILE_SIZE,
        speed = 80, -- pixels per second
    }
end

function love.update(dt)
    -- Move CC: one direction at a time, like Zelda 1
    -- dt stands for Delta Time, this is a standard time variable within game development
    -- It is a 'parameter' which only exist within their own functions, LOVE measures the time that has passed since the last frame.
    -- LOVE calls the function, and passes the number into this function love.update(frametime)
    -- frametime can now be called where ever.
    -- LOVE tracks the time between frames for you
    if love.keyboard.isDown("up") then
        player.y = player.y - player.speed * dt
    elseif love.keyboard.isDown("down") then
        player.y = player.y + player.speed * dt
    elseif love.keyboard.isDown("left") then
        player.x = player.x - player.speed * dt
    elseif love.keyboard.isDown("right") then
        player.x = player.x + player.speed * dt
    end

    -- Keep CC inside the current screen for testing purposes until we build screen transitions
    player.x = math.max(0, math.min(player.x, GAME_WIDTH - player.size))
    player.y = math.max(HUD_HEIGHT, math.min(player.y, GAME_HEIGHT - player.size))
end

function love.draw()
    --1 Draw the game onto the small canvas
    love.graphics.setCanvas(canvas)
    love.graphics.clear(0, 0, 0)

    --HUD Strip (Dark Gray)
    love.graphics.setColor(.10, .10, .10)
    love.graphics.rectangle("fill", 0, 0, GAME_WIDTH, HUD_HEIGHT)

    -- Playfield (green)
    love.graphics.setColor(0.2, 0.6, 0.3)
    love.graphics.rectangle("fill", 0, HUD_HEIGHT, GAME_WIDTH, GAME_HEIGHT - HUD_HEIGHT)

    --CC (white squar for now)
    love.graphics.setColor(1, 1, 1)
    love.graphics.rectangle("fill", math.floor(player.x), math.floor(player.y), player.size, player.size)

    --HUD Text
    love.graphics.print("CC", 8, 8)

    love.graphics.setCanvas()

    --2. Draw the canvas onto the window, scaled up
    love.graphics.setColor(1, 1, 1)
    love.graphics.draw(canvas, 0, 0, 0, SCALE, SCALE)
end

function love.keypressed(key)
    if key == "escape" then
        love.event.quit()
    end
end
