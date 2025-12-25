local MenuState = {}

local buttonW, buttonH = 300, 50
local startBtnX, startBtnY = 250, 380
local rulesBtnX, rulesBtnY = 250, 450 

local bgImage 
local showRules = false 

function MenuState:load()
    -- load fonts and bg
    self.titleFont = love.graphics.newFont("assets/frosty.ttf", 50) 
    self.menuFont = love.graphics.newFont("assets/frosty.ttf", 20)
    self.rulesFont = love.graphics.newFont("assets/frosty.ttf", 18)
    
    bgImage = love.graphics.newImage("assets/background.png")
end

function MenuState:update(dt)
end

function MenuState:draw()
    love.graphics.setColor(1, 1, 1)
    if bgImage then
        local sx = 800 / bgImage:getWidth()
        local sy = 600 / bgImage:getHeight()
        love.graphics.draw(bgImage, 0, 0, 0, sx, sy)
    end

    -- dark tint for text contrast
    love.graphics.setColor(0, 0, 0, 0.6)
    love.graphics.rectangle("fill", 0, 0, 800, 600)

    if not showRules then
        -- main menu
        love.graphics.setFont(self.titleFont)
        love.graphics.setColor(1, 1, 1)
        love.graphics.printf("ELEMENTAL DUEL", 0, 150, 800, "center")

        local mx, my = love.mouse.getPosition()

        -- check hover for buttons
        local startHover = mx > startBtnX and mx < startBtnX + buttonW and my > startBtnY and my < startBtnY + buttonH
        self:drawButton("START DUEL", startBtnX, startBtnY, startHover)

        local rulesHover = mx > rulesBtnX and mx < rulesBtnX + buttonW and my > rulesBtnY and my < rulesBtnY + buttonH
        self:drawButton("HOW TO PLAY", rulesBtnX, rulesBtnY, rulesHover)
    else
        -- rules screen
        love.graphics.setFont(self.titleFont)
        love.graphics.setColor(0.678, 0.616, 0.592)
        love.graphics.printf("RULES", 0, 80, 800, "center")

        love.graphics.setFont(self.rulesFont)
        love.graphics.setColor(1, 1, 1)
        
        local rulesText = [[
- FIRE burns PLANT.
- PLANT absorbs WATER.
- WATER douses FIRE.

Choose a card from your hand to clash 
with the Enemy. Reduce their HP to 0 
to claim victory!]]
        
        love.graphics.printf(rulesText, 100, 180, 600, "center")

        local mx, my = love.mouse.getPosition()
        local backHover = mx > 300 and mx < 500 and my > 480 and my < 530
        self:drawButton("BACK", 300, 480, backHover, 200)
    end
end

function MenuState:drawButton(text, x, y, isHovered, customW)
    local w = customW or buttonW
    
    -- change color if mouse is over it
    if isHovered then
        love.graphics.setColor(0.678, 0.616, 0.592) 
    else
        love.graphics.setColor(0.122, 0.051, 0.024) 
    end
    
    love.graphics.rectangle("fill", x, y, w, buttonH, 10, 10)
    
    -- button border
    love.graphics.setColor(1, 1, 1)
    love.graphics.setLineWidth(2)
    love.graphics.rectangle("line", x, y, w, buttonH, 10, 10)
    love.graphics.setLineWidth(1)

    love.graphics.setFont(self.menuFont)
    love.graphics.printf(text, x, y + 14, w, "center")
end

function MenuState:mousepressed(x, y, button)
    if button == 1 then
        if not showRules then
            -- start game or open rules
            if x > startBtnX and x < startBtnX + buttonW and y > startBtnY and y < startBtnY + buttonH then
                switchState('game')
            end
            if x > rulesBtnX and x < rulesBtnX + buttonW and y > rulesBtnY and y < rulesBtnY + buttonH then
                showRules = true
            end
        else
            -- go back to menu
            if x > 300 and x < 500 and y > 480 and y < 530 then
                showRules = false
            end
        end
    end
end

return MenuState