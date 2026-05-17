local GameManager = require("src.gameManager")

function love.load()
    math.randomseed(os.time())

    GameManager.loadIcon()

    GameManager.start()
end

function love.update(dt)
    GameManager.updateTime(dt)
end

function love.draw()
    GameManager.draw()
end

function love.mousepressed(x, y, button)
    GameManager.mousepressed(x, y, button)
end

function love.keypressed(key)
    if key == "r" then
        GameManager.start()
    end
end
