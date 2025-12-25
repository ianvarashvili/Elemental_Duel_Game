local MenuState = require('states.menu')
local GameState = require('states.game')

-- start at menu
local current_state = 'menu' 

function love.load()
    MenuState:load()
    GameState:load()

    bgMusic = love.audio.newSource("nightwish_the_eyes_of_sharbat_gula.mp3", "stream")

    bgMusic:play()
end

function love.update(dt)
    -- update to active state
    if current_state == 'menu' then
        MenuState:update(dt)
    elseif current_state == 'game' then
        GameState:update(dt)
    end
end

function love.draw()
    -- draw active states
    if current_state == 'menu' then
        MenuState:draw()
    elseif current_state == 'game' then
        GameState:draw()
    end
end

-- swap screens func 
function switchState(new_state)
    current_state = new_state
end

function love.mousepressed(x, y, button)
    if current_state == 'menu' then
        MenuState:mousepressed(x, y, button)
    elseif current_state == 'game' then
        GameState:mousepressed(x, y, button)
    end
end