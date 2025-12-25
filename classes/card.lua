local Card = {}
Card.__index = Card

function Card.new(type, x, y, width, height, img)
    local self = setmetatable({}, Card)
    
    self.type = type or "Fire"
    self.x = x or 0
    self.y = y or 0
    self.width = width or 100
    self.height = height or 140
    self.image = img 
    
    return self
end

function Card:draw()
    love.graphics.setColor(1, 1, 1)
    
    if self.image then
        -- scale image to card size
        local sx = self.width / self.image:getWidth()
        local sy = self.height / self.image:getHeight()
        love.graphics.draw(self.image, self.x, self.y, 0, sx, sy)
    end
end

return Card