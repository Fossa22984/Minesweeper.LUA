local GameSettings = require("src.settings.gameSettings")

Assets = {}

function Assets.load()
    Assets.cellUnknown = love.graphics.newImage(GameSettings.assets.images.cellUnknownPath)
    Assets.cellEmpty = love.graphics.newImage(GameSettings.assets.images.cellEmptyPath)

    Assets.cellsWithNumbers = {
        love.graphics.newImage(GameSettings.assets.images.cell1Path),
        love.graphics.newImage(GameSettings.assets.images.cell2Path),
        love.graphics.newImage(GameSettings.assets.images.cell3Path),
        love.graphics.newImage(GameSettings.assets.images.cell4Path),
        love.graphics.newImage(GameSettings.assets.images.cell5Path),
        love.graphics.newImage(GameSettings.assets.images.cell6Path),
        love.graphics.newImage(GameSettings.assets.images.cell7Path),
        love.graphics.newImage(GameSettings.assets.images.cell8Path)
    }

    Assets.mine = love.graphics.newImage(GameSettings.assets.images.minePath)
    Assets.mineExploded = love.graphics.newImage(GameSettings.assets.images.mineExplodedPath)

    Assets.flag = love.graphics.newImage(GameSettings.assets.images.flagPath)
    Assets.restart = love.graphics.newImage(GameSettings.assets.images.restartPath)

    Assets.fonts = {
        caveatRegular = love.graphics.newFont(GameSettings.assets.fonts.caveatRegularPath, 24),
        caveatBold    = love.graphics.newFont(GameSettings.assets.fonts.caveatBoldPath, 50)
    }
end

return Assets
