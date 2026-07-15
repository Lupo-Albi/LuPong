require("Paddle")
require("Ball")

local push = require("push")

local SCREEN_WIDTH = 1280
local SCREEN_HEIGHT = 720

local VIRTUAL_WIDTH = 432
VIRTUAL_HEIGHT = 243

-- How fast the players move
local PADDLE_SPEED = 200

local game_state

local small_font, score_font
local score_player1, score_player2
local ball_position_x = VIRTUAL_WIDTH / 2 - 2
local ball_position_y = VIRTUAL_HEIGHT / 2 - 2

math.randomseed(os.time())

local ball_speed_x, ball_speed_y
local player1, player2

function love.load()
  -- Set window title
  love.window.setTitle("Pong")

  -- Screen Settings
  love.graphics.setDefaultFilter("nearest", "nearest")

  -- Set up Fonts
  small_font = love.graphics.newFont("font.ttf", 8)
  score_font = love.graphics.newFont("font.ttf", 32)

  push:setupScreen(VIRTUAL_WIDTH, VIRTUAL_HEIGHT, SCREEN_WIDTH, SCREEN_HEIGHT, {
    fullscreen = false,
    resizable = true,
    vsync = true,
    canvas = false,
  })

  game_state = "start"

  -- Initial Score
  score_player1 = 0
  score_player2 = 0

  --
  player1 = Paddle(10, 30, 5, 20)
  player2 = Paddle(VIRTUAL_WIDTH - 15, VIRTUAL_HEIGHT - 50, 5, 20)
  ball_speed_x = math.random(2) == 1 and 100 or -100
  ball_speed_y = math.random(-50, 50)
  ball = Ball(VIRTUAL_WIDTH / 2 - 2, VIRTUAL_HEIGHT / 2 - 2, 4, ball_speed_x, ball_speed_y)
end

function love.keypressed(key)
  if key == "escape" then
    love.event.quit()
  elseif key == "return" or key == "backspace" then
    game_state = "play"
    -- Reset Ball Position
    ball_position_x = VIRTUAL_WIDTH / 2 - 2
    ball_position_y = VIRTUAL_HEIGHT / 2 - 2
    ball_speed_x = math.random(2) == 1 and 100 or -100
    ball_speed_y = math.random(-50, 50)
  end
end

function love.draw()
  push:apply("start")

  -- Hello world
  -- love.graphics.printf("Hello pong!", 0, VIRTUAL_HEIGHT / 2 - 6, VIRTUAL_WIDTH, "center")

  -- Score
  love.graphics.setFont(score_font)
  love.graphics.printf(score_player1, -30, 30, VIRTUAL_WIDTH, "center")
  love.graphics.printf(score_player2, 30, 30, VIRTUAL_WIDTH, "center")

  player1:render()
  player2:render()
  ball:render()

  push:apply("end")
end

function love.update(dt)
  if love.keyboard.isDown("w") then
    player1.speed_axis_y = -PADDLE_SPEED
  elseif love.keyboard.isDown("s") then
    player1.speed_axis_y = PADDLE_SPEED
  else
    player1.speed_axis_y = 0
  end

  if love.keyboard.isDown("up") then
    player2.speed_axis_y = -PADDLE_SPEED
  elseif love.keyboard.isDown("down") then
    player2.speed_axis_y = PADDLE_SPEED
  else
    player2.speed_axis_y = 0
  end

  if game_state == "play" then
    ball:update(dt)
  end

  player1:update(dt)
  player2:update(dt)
end
