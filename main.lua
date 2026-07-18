-- Imports
require("Paddle")
require("Ball")
local push = require("push")

SOUNDS = {
  ["paddle_hit"] = love.audio.newSource("sounds/paddle_hit.wav", "static"),
  ["score"] = love.audio.newSource("sounds/score.wav", "static"),
  ["wall_hit"] = love.audio.newSource("sounds/wall_hit.wav", "static"),
}

-- Screen and windows settings
local SCREEN_WIDTH = 1280
local SCREEN_HEIGHT = 720
VIRTUAL_WIDTH = 432
VIRTUAL_HEIGHT = 243

-- Game related CONST
-- How fast the players move
local PADDLE_SPEED = 200
local WINNING_SCORE = 3

local game_state, serving_player, winning_player
local small_font, score_font

math.randomseed(os.time())
local player1, player2, ball, player1_score, player2_score

function love.resize(w, h)
  push:resize(w, h)
end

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
  serving_player = 0

  -- Initial Score
  player1_score = 0
  player2_score = 0

  --
  player1 = Paddle(10, 30, 5, 20)
  player2 = Paddle(VIRTUAL_WIDTH - 15, VIRTUAL_HEIGHT - 50, 5, 20)
  ball = Ball(VIRTUAL_WIDTH / 2 - 2, VIRTUAL_HEIGHT / 2 - 2, 4)
end

function love.keypressed(key)
  if key == "escape" then
    love.event.quit()
  elseif key == "return" or key == "backspace" then
    if game_state == "serve" then
      if serving_player == 1 then
        ball.speed_axis_x = -100
      else
        ball.speed_axis_x = 100
      end
    end

    if game_state == "start" then
      ball:reset()
    end

    game_state = "play"
  end
end

function love.draw()
  push:apply("start")

  -- Hello world
  -- love.graphics.printf("Hello pong!", 0, VIRTUAL_HEIGHT / 2 - 6, VIRTUAL_WIDTH, "center")
  if game_state == "done" then
    love.graphics.setFont(small_font)
    love.graphics.printf(
      "Player " .. tostring(winning_player) .. " wins!",
      0,
      VIRTUAL_HEIGHT / 2 - 20,
      VIRTUAL_WIDTH,
      "center"
    )
    love.graphics.printf(
      "Press enter to restart",
      0,
      VIRTUAL_HEIGHT / 2 + 20,
      VIRTUAL_WIDTH,
      "center"
    )
  else
    -- Score
    love.graphics.setFont(score_font)
    love.graphics.printf(player1_score, -30, 30, VIRTUAL_WIDTH, "center")
    love.graphics.printf(player2_score, 30, 30, VIRTUAL_WIDTH, "center")
  end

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
    -- ball.speed_axis_y = math.random(-50, 50)
    -- ball.speed_axis_x = math.random(2) == 1 and 100 or -100

    if ball:collides(player1) or ball:collides(player2) then
      ball.speed_axis_x = -ball.speed_axis_x
      ball.speed_axis_x = ball.speed_axis_x * 1.03 -- Increase speed when ball collides
      SOUNDS["paddle_hit"]:play()
    end

    if ball.position_x < 0 then
      SOUNDS["score"]:play()
      player2_score = player2_score + 1
      ball:reset()
      game_state = "serve"
      serving_player = 1
    elseif ball.position_x > VIRTUAL_WIDTH then
      SOUNDS["score"]:play()
      player1_score = player1_score + 1
      ball:reset()
      game_state = "serve"
      serving_player = 2
    end

    if player1_score >= WINNING_SCORE or player2_score >= WINNING_SCORE then
      winning_player = player1_score == WINNING_SCORE and 1 or 2
      game_state = "done"
    end

    ball:update(dt)
  elseif game_state == "done" then
    ball:reset()
    player1_score = 0
    player2_score = 0
  end

  player1:update(dt)
  player2:update(dt)
end
