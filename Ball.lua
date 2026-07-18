local Class = require("class")
Ball = Class({})

function Ball:init(position_x, position_y, size)
  self.position_x = position_x
  self.position_y = position_y
  self.width = size
  self.height = size
  self.speed_axis_x = math.random(2) == 1 and 100 or -100
  self.speed_axis_y = math.random(-50, 50)
end

function Ball:collides(paddle)
  if
    self.position_x > paddle.position_x + paddle.width
    or paddle.position_x > self.position_x + self.width
  then
    return false
  end

  if
    self.position_y > paddle.position_y + paddle.height
    or paddle.position_y > self.position_y + self.height
  then
    return false
  end

  return true
end

function Ball:reset()
  self.position_x = VIRTUAL_WIDTH / 2 - 2
  self.position_y = VIRTUAL_HEIGHT / 2 - 2
  self.speed_axis_x = math.random(2) == 1 and 100 or -100
  self.speed_axis_y = math.random(-50, 50)
end

function Ball:update(dt)
  self.position_x = self.position_x + self.speed_axis_x * dt
  self.position_y = self.position_y + self.speed_axis_y * dt

  if self.position_y < 0 or self.position_y > VIRTUAL_HEIGHT - self.height then
    SOUNDS["wall_hit"]:play()
    self.speed_axis_y = -self.speed_axis_y
    self.speed_axis_x = self.speed_axis_x * 1.03 -- Increase speed when ball collides
  end
end

function Ball:render()
  love.graphics.rectangle("fill", self.position_x, self.position_y, self.width, self.height)
end
