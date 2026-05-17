local UISettings = require("src.settings.uiSettings")
local Assets = require("src.assetManager")

local UI = {}
Assets.load()

function UI.calculateWindowSize(gridWidth, gridHeight)
    UISettings.windowSize.width = (gridWidth * UISettings.cellSize) + (UISettings.margin * 2)
    UISettings.windowSize.height = UISettings.topBar.height +
        (gridHeight * UISettings.cellSize) + UISettings.margin * 2

    return UISettings.windowSize.width, UISettings.windowSize.height
end

function UI.calculateLayoutSize()
    --top bar
    UISettings.topBar.width = UISettings.windowSize.width

    --top bar grid: mineCounter
    UISettings.topBar.grid.mineCounter.x = UISettings.topBar.width / 3 / 2 - UISettings.topBar.grid.mineCounter.width / 2
    UISettings.topBar.grid.mineCounter.y = UISettings.topBar.height / 2 - UISettings.topBar.grid.mineCounter.height / 2

    --top bar grid: restartButton
    UISettings.topBar.grid.restartButton.x = UISettings.topBar.width / 2 - UISettings.topBar.grid.restartButton.width / 2
    UISettings.topBar.grid.restartButton.y = UISettings.topBar.height / 2 -
        UISettings.topBar.grid.restartButton.height / 2

    --top bar grid: timer
    UISettings.topBar.grid.timer.x = UISettings.topBar.width - UISettings.topBar.width / 3 / 2 -
        UISettings.topBar.grid.timer.width / 2
    UISettings.topBar.grid.timer.y = UISettings.topBar.height / 2 - UISettings.topBar.grid.timer.height / 2

    --body
    UISettings.body.width = UISettings.windowSize.width
    UISettings.body.height = UISettings.windowSize.height - UISettings.topBar.y - UISettings.margin
end

function UI.draw(time, mines)
    love.graphics.clear(0.14, 0.14, 0.14)

    --#region Draw top bar
        love.graphics.setColor(0.73, 0.73, 0.73)
        love.graphics.rectangle("fill", UISettings.topBar.x, UISettings.topBar.y,
            UISettings.topBar.width, UISettings.topBar.height)

        --#region Draw top bar elements: mineCounter
            love.graphics.setFont(Assets.fonts.caveatRegular)
            love.graphics.setColor(0, 0, 0)

            love.graphics.print("Mines: " .. mines,
                UISettings.topBar.grid.mineCounter.x, UISettings.topBar.grid.mineCounter.y)
        --#endregion

        --#region Draw top bar elements: restartButton
            love.graphics.setColor(1, 1, 1)
            love.graphics.draw(
                Assets.restart, UISettings.topBar.grid.restartButton.x, UISettings.topBar.grid.restartButton.y,
                0, UISettings.topBar.grid.restartButton.scaleX, UISettings.topBar.grid.restartButton.scaleY)
        --#endregion

        --#region Draw top bar elements: timer
            love.graphics.setFont(Assets.fonts.caveatRegular)
            love.graphics.setColor(0, 0, 0)

            love.graphics.print(UI.formatTime(time),
                UISettings.topBar.grid.timer.x, UISettings.topBar.grid.timer.y)
        --#endregion

        love.graphics.setColor(1, 1, 1)

    -- #endregion
end

function UI.formatTime(time)
    local minutes = math.floor(time / 60)
    local seconds = math.floor(time % 60)

    return string.format("%02d:%02d", minutes, seconds)
end

return UI
