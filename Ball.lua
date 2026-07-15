local Class = require("class")
Ball = Class({})

function Ball:init(position_x, position_y, size, speed_axis_x, speed_axis_y)
  self.position_x = position_x
  self.position_y = position_y
  self.size = size
  self.speed_axis_x = speed_axis_x
  self.speed_axis_y = speed_axis_y
end

function Ball:update(dt)
  self.position_x = self.position_x + self.speed_axis_x * dt
  self.position_y = self.position_y + self.speed_axis_y * dt
end

function Ball:render()
  love.graphics.rectangle("fill", self.position_x, self.position_y, self.size, self.size)
end
