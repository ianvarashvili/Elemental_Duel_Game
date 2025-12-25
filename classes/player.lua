local Player = {}
Player.__index = Player

function Player.new(name, maxHp)
    local self = setmetatable({}, Player)
    self.name = name 
    self.maxHp = maxHp 
    self.currentHp = self.maxHp 
    
    -- health bar position -.-
    self.barX = 50 
    self.barY = 550 
    self.barW = 300 
    self.barH = 20 
    
    return self
end

function Player:takeDamage(amount)
    self.currentHp = self.currentHp - amount 
    if self.currentHp < 0 then self.currentHp = 0 end 
end

function Player:draw()
    -- main container
    love.graphics.setColor(0.122, 0.051, 0.024)
    love.graphics.rectangle("fill", self.barX, self.barY, self.barW, self.barH, 5, 5)

    local healthRatio = self.currentHp / self.maxHp 
    local fillWidth = (self.barW - 4) * healthRatio

    -- health fill
    if healthRatio > 0 then
        love.graphics.setColor(0.196, 0.439, 0.031)
        love.graphics.rectangle("fill", self.barX + 2, self.barY + 2, fillWidth, self.barH - 4, 3, 3)
    end

    -- text with shadoww
    love.graphics.setColor(0, 0, 0, 0.5)
    love.graphics.print(self.name, self.barX + 1, self.barY - 24)
    love.graphics.setColor(1, 1, 1)
    love.graphics.print(self.name, self.barX, self.barY - 25)
end

return Player