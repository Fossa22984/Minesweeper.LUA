local GameSettings = require("src.settings.gameSettings")
local UISettings = require("src.settings.uiSettings")
local UI = require("src.ui")

local Assets = require("src.assetManager")
local Board = require("src.boardManager")

local checkWin, endOfGame

local GameManager = {}

GameManager.time = 0

GameManager.mineCount = 0
GameManager.safeCells = 0

GameManager.win = false
GameManager.gameOver = false
GameManager.firstClick = true

function GameManager.loadIcon()
       local iconData = love.image.newImageData(GameSettings.assets.images.iconPath)
        love.window.setIcon(iconData)
end

function GameManager.start()
    local windowWidth, windowHeight = UI.calculateWindowSize(GameSettings.gridWidth, GameSettings.gridHeight)
    love.window.setMode(windowWidth, windowHeight)

    UI.calculateLayoutSize()
    Board.create()

    GameManager.time = 0

    GameManager.mineCount = math.random(GameSettings.mineCount.minCount, GameSettings.mineCount.maxCount)
    GameManager.safeCells = GameSettings.gridWidth * GameSettings.gridHeight - GameManager.mineCount

    GameManager.win = false
    GameManager.gameOver = false
    GameManager.firstClick = true
end

function GameManager.updateTime(dt)
    if not GameManager.gameOver and not GameManager.win and not GameManager.firstClick then
        GameManager.time = GameManager.time + dt
    end
end

function GameManager.mousepressed(x, y, button)
    --#region onCheck restart button
    if (button == 1) then
        if x >= UISettings.topBar.grid.restartButton.x and
            x <= (UISettings.topBar.grid.restartButton.x + UISettings.topBar.grid.restartButton.width) and
            y >= UISettings.topBar.grid.restartButton.y and
            y <= (UISettings.topBar.grid.restartButton.y + UISettings.topBar.grid.restartButton.height) then
            GameManager.start()
            return
        end
    end
    --#endregion

    if GameManager.gameOver or GameManager.win then return end

    local boardX = math.floor((x - UISettings.margin) / UISettings.cellSize) + 1
    local boardY = math.floor((y - UISettings.margin - UISettings.topBar.height) / UISettings.cellSize) + 1

    if not Board.isInBounds(boardX, boardY) then return end

    local cell = Board.cells[boardY][boardX]

    --#region Left click
    if button == 1 then
        if GameManager.firstClick then
            Board.placeMines(boardX, boardY, GameManager.mineCount)
            Board.calculateNeighborMines()
            GameManager.firstClick = false
        end

        if not cell.isFlagged then
            if cell.isMined then
                cell.mineExploded = true
                GameManager.gameOver = true
                Board.revealAllMines()
                return
            end
        end

        Board.revealCell(boardX, boardY)
    end
    --#endregion

    --#region Right click
    if button == 2 then
        if not cell.isRevealed then
            cell.isFlagged = not cell.isFlagged
        end
    end
    --#endregion

    checkWin()
end

checkWin = function()
    local revealedCells = 0

    for _, row in ipairs(Board.cells) do
        for _, cell in ipairs(row) do
            if cell.isRevealed and not cell.isMined then
                revealedCells = revealedCells + 1
            end
        end
    end

    if revealedCells == GameManager.safeCells then
        GameManager.win = true
    end
end

function GameManager.draw()
    UI.draw(math.floor(GameManager.time), GameManager.mineCount)

    for y, row in ipairs(Board.cells) do
        for x, cell in ipairs(row) do
            local px = UISettings.body.x + (x - 1) * UISettings.cellSize
            local py = UISettings.body.y + (y - 1) * UISettings.cellSize

            love.graphics.setColor(1, 1, 1)
            if cell.isRevealed then
                love.graphics.draw(Assets.cellEmpty, px, py, 0, 0.5, 0.5)
            else
                love.graphics.draw(Assets.cellUnknown, px, py, 0, 0.5, 0.5)
            end

            if cell.isFlagged then
                love.graphics.draw(Assets.flag, px, py, 0, 0.5, 0.5)
            end

            if cell.isRevealed then
                if cell.isMined then
                    if cell.mineExploded then
                        love.graphics.draw(Assets.mineExploded, px, py, 0, 0.5, 0.5)
                    else
                        love.graphics.draw(Assets.mine, px, py, 0, 0.5, 0.5)
                    end
                elseif cell.neighborMines > 0 then
                    love.graphics.draw(Assets.cellsWithNumbers[cell.neighborMines], px, py, 0, 0.5, 0.5)
                end
            end
        end
    end

    love.graphics.setColor(1, 1, 1)

    if GameManager.gameOver then
        endOfGame("YOU LOST")
    end

    if GameManager.win then
        endOfGame("YOU WIN")
    end
end

endOfGame = function(text)
    local windowWidth, windowHeight = UI.calculateWindowSize(GameSettings.gridWidth, GameSettings.gridHeight)

    love.graphics.setColor(0.73, 0.73, 0.73, 0.9)
    love.graphics.rectangle("fill", windowWidth / 2 - UISettings.body.widthText / 2,
        windowHeight / 2 - UISettings.body.heightText / 2, UISettings.body.widthText, UISettings.body.heightText)

    love.graphics.setFont(Assets.fonts.caveatBold)
    love.graphics.setColor(0, 0, 0)
    love.graphics.print(text, windowWidth / 2 - UISettings.body.widthText / 2,
        windowHeight / 2 - UISettings.body.heightText / 1.75)

    love.graphics.setColor(1, 1, 1)
end


return GameManager
