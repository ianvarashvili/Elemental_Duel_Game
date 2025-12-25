local Enemy = {}
Enemy.__index = Enemy

function Enemy.new(name, maxHp)
    local self = setmetatable({}, Enemy)
    self.name = name 
    self.maxHp = maxHp 
    self.currentHp = self.maxHp 
                
    self.barW = 300 
    self.barH = 20 
    self.barX = 800 - self.barW - 50 
    self.barY = 50 
    
    self.availableElements = {"Fire", "Water", "Plant"} 
    return self
end

function Enemy:takeDamage(amount)
    self.currentHp = self.currentHp - amount
    if self.currentHp < 0 then self.currentHp = 0 end 
end

function Enemy:decideCard()
    -- randommm card :)
    local randomIndex = math.random(#self.availableElements) 
    return self.availableElements[randomIndex] 
end

function Enemy:draw()
    -- bar
    love.graphics.setColor(0.122, 0.051, 0.024)
    love.graphics.rectangle("fill", self.barX, self.barY, self.barW, self.barH, 5, 5)

    local healthRatio = self.currentHp / self.maxHp 
    local fillWidth = (self.barW - 4) * healthRatio

    -- hp fill
    if healthRatio > 0 then
        love.graphics.setColor(0.588, 0.169, 0.020)
        love.graphics.rectangle("fill", self.barX + 2, self.barY + 2, fillWidth, self.barH - 4, 3, 3)
    end

    -- name and shadow
    love.graphics.setColor(0, 0, 0, 0.5)
    love.graphics.print(self.name, self.barX + 1, self.barY - 24)
    love.graphics.setColor(1, 1, 1)
    love.graphics.print(self.name, self.barX, self.barY - 25)
end

return Enemy