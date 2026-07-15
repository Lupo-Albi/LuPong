local Class = require("class")
Paddle = Class({})

function Paddle:init(position_x, position_y, width, height)
  self.position_x = position_x
  self.position_y = position_y
  self.width = width
  self.height = height
  self.speed_axis_y = 200
end

function Paddle:update(dt)
  if self.speed_axis_y < 0 then
    self.position_y = math.max(0, self.position_y + self.speed_axis_y * dt)
  else
    self.position_y =
      math.min(VIRTUAL_HEIGHT - self.height, self.position_y + self.speed_axis_y * dt)
  end
end

function Paddle:render()
  love.graphics.rectangle("fill", self.position_x, self.position_y, self.width, self.height)
end
