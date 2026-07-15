local push = require("push")

local SCREEN_WIDTH = 1280
local SCREEN_HEIGHT = 720

local VIRTUAL_WIDTH = 432
local VIRTUAL_HEIGHT = 243

-- How fast the players move
local PADDLE_SPEED = 200

local small_font, score_font
local score_player1, score_player2
local player1_height, player2_height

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

  -- Initial Score
  score_player1 = 0
  score_player2 = 0

  --
  player1_height = 30
  player2_height = VIRTUAL_HEIGHT - 50
end

function love.keypressed(key)
  if key == "escape" then
    love.event.quit()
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

  -- Player 1
  love.graphics.rectangle("fill", 10, player1_height, 5, 20)
  -- Player 2
  love.graphics.rectangle("fill", VIRTUAL_WIDTH - 10, player2_height, 5, 20)
  -- Ball
  love.graphics.rectangle("fill", VIRTUAL_WIDTH / 2 - 2, VIRTUAL_HEIGHT / 2 - 2, 4, 4)

  push:apply("end")
end

function love.update(dt)
  if love.keyboard.isDown("w") then
    player1_height = math.max(0, player1_height - PADDLE_SPEED * dt)
  elseif love.keyboard.isDown("s") then
    player1_height = math.min(VIRTUAL_HEIGHT - 20, player1_height + PADDLE_SPEED * dt)
  end

  if love.keyboard.isDown("up") then
    player2_height = math.max(0, player2_height - PADDLE_SPEED * dt)
  elseif love.keyboard.isDown("down") then
    player2_height = math.min(VIRTUAL_HEIGHT - 20, player2_height + PADDLE_SPEED * dt)
  end
end
