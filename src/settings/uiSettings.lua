local UISettings = {}

UISettings.windowSize = {
    width = 0,
    height = 0
}

UISettings.margin = 25
UISettings.padding = 10

UISettings.topBar = {
    x = 0,
    y = 0,
    width = 0,
    height = 60,
    grid = {
        mineCounter = {
            x = 0,
            y = 0,
            width = 70,
            height = 30,
        },
        restartButton = {
            x = 0,
            y = 0,
            width = 48,
            height = 48,
            scaleX = 0.75,
            scaleY = 0.75
        },
        timer = {
            x = 0,
            y = 0,
            width = 70,
            height = 30
        }
    }
}

UISettings.body = {
    x = UISettings.margin,
    y = UISettings.topBar.height + UISettings.margin,
    width = 0,
    height = 0,
    widthText = 196,
    heightText = 52
}

UISettings.cellSize = 34


return UISettings
