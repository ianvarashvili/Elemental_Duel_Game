local GameState = {}

local bgImage
local cardImages = {}

local roundTimer = 0 
local delayTime = 2.0
local Card = require('classes.card')
local Player = require('classes.player')
local Enemy = require('classes.enemy')


local playerHand = {}
local player, enemy
local resolutionText = ""
local cardW, cardH = 100, 140
local handY = 400
local playerChosenCard = nil
local enemyChosenType = nil
local enemyChosenCard = nil 
local gameState = "WAITING_FOR_PLAYER"

local STATE_DISPLAY = {
    WAITING_FOR_PLAYER = "Your Turn",
    RESOLVING = "CLASH!",
    GAME_OVER = "DUEL OVER"
}

-- check who wins and deal dmg
local function resolveTurn(playerType, enemyType)
    local damage = 25
    if playerType == enemyType then return "DRAW!" end
    if (playerType == "Fire" and enemyType == "Plant") or
       (playerType == "Water" and enemyType == "Fire") or
       (playerType == "Plant" and enemyType == "Water") then
        enemy:takeDamage(damage)
        return "YOU WIN THIS ROUND!"
    else
        player:takeDamage(damage)
        return "ENEMY WINS THIS ROUND!"
    end
end

function GameState:load()
    player = Player.new("Player", 100)
    enemy = Enemy.new("Enemy", 100)
    
    self.font = love.graphics.newFont("assets/frosty.ttf", 22)
    
    -- load all assets
    bgImage = love.graphics.newImage("assets/background.png")
    cardImages["Fire"] = love.graphics.newImage("assets/fire.png")
    cardImages["Water"] = love.graphics.newImage("assets/water.png")
    cardImages["Plant"] = love.graphics.newImage("assets/plant.png")
    
    self:dealHand()
end

function GameState:dealHand()
    playerHand = {}
    local startX = (800 / 2) - ((cardW * 3 + 40) / 2)
    local types = {"Fire", "Water", "Plant"}

    for i, t in ipairs(types) do
        playerHand[i] = Card.new(t, startX + (i-1)*120, handY, cardW, cardH, cardImages[t])
    end
    
    -- reset round 
    playerChosenCard = nil
    enemyChosenCard = nil 
    enemyChosenType = nil
    resolutionText = ""
    gameState = "WAITING_FOR_PLAYER"
end

function GameState:update(dt)
    if player.currentHp <= 0 or enemy.currentHp <= 0 then
        gameState = "GAME_OVER"
        return
    end

    -- timer for showing results before next round
    if roundTimer > 0 then
        roundTimer = roundTimer - dt
        if roundTimer <= 0 then
            self:dealHand()
            roundTimer = 0
        end
    end



end

function GameState:mousepressed(x, y, button)
    if button == 1 and gameState == "WAITING_FOR_PLAYER" then
        for i, card in ipairs(playerHand) do
            -- check if card is clicked
            if x > card.x and x < card.x + card.width and 
               y > card.y and y < card.y + card.height then
                playerChosenCard = card
                gameState = "RESOLVING"
                
                --enemy makes a move
                enemyChosenType = enemy:decideCard()
                enemyChosenCard = Card.new(enemyChosenType, 350, 100, cardW, cardH, cardImages[enemyChosenType])
        
                resolutionText = resolveTurn(playerChosenCard.type, enemyChosenType)
                roundTimer = delayTime
                break
            end
        end
    end

    if gameState == "GAME_OVER" then
        -- restart button logic
        if x > 300 and x < 500 and y > 350 and y < 400 then
            self:load()
        end
    end
end

function GameState:draw()
    love.graphics.setColor(1, 1, 1)
    if bgImage then
        local sx = 800 / bgImage:getWidth()
        local sy = 600 / bgImage:getHeight()
        love.graphics.draw(bgImage, 0, 0, 0, sx, sy)
    end

    love.graphics.setFont(self.font)
    
    player:draw()
    enemy:draw()
   
    -- draw turn text with shadow
    love.graphics.setColor(0, 0, 0, 0.5)
    love.graphics.print(STATE_DISPLAY[gameState], 52, 22)
    love.graphics.setColor(1, 1, 1)
    love.graphics.print(STATE_DISPLAY[gameState], 50, 20)

    for _, card in ipairs(playerHand) do
        local currentY = (card == playerChosenCard and 300) or handY
        card.y = currentY
        card:draw()
    end
    
    if gameState == "RESOLVING" then
        if enemyChosenCard then
            enemyChosenCard:draw()
        end
        love.graphics.setColor(1, 1, 1)
        love.graphics.printf("ENEMY PLAYS", 0, 70, 800, "center")
    end
    
    -- results text
    if resolutionText ~= "" then
        love.graphics.setColor(0, 0, 0, 0.7)
        love.graphics.printf(resolutionText, 2, 252, 800, "center")
        love.graphics.setColor(0.678, 0.616, 0.592)
        love.graphics.printf(resolutionText, 0, 250, 800, "center")
    end


    if gameState == "GAME_OVER" then
        local winner = (player.currentHp > 0 and "PLAYER") or "ENEMY"
        love.graphics.setColor(0, 0, 0, 0.85)
        love.graphics.rectangle("fill", 0, 0, 800, 600)
        
        love.graphics.setColor(1, 1, 1)
        love.graphics.printf(winner .. " WINS THE DUEL!", 0, 280, 800, "center")
        
        -- restart btn
        local mx, my = love.mouse.getPosition()
        local isHovered = mx > 300 and mx < 500 and my > 350 and my < 400
        
        love.graphics.setColor(isHovered and {0.6, 0.2, 0.2} or {0.122, 0.051, 0.024})
        love.graphics.rectangle("fill", 300, 350, 200, 50, 10, 10)
        love.graphics.setColor(1, 1, 1)
        love.graphics.printf("RESTART", 300, 365, 200, "center")
    end
end

return GameState