local GameSettings = {}

GameSettings.gridWidth = 8
GameSettings.gridHeight = 15

GameSettings.mineCount = {
    minCount = 16,
    maxCount = 20
}

GameSettings.assets = {
    images = {
        cellUnknownPath = "assets/images/unknown.png",
        cellEmptyPath = "assets/images/empty.png",

        cell1Path = "assets/images/1.png",
        cell2Path = "assets/images/2.png",
        cell3Path = "assets/images/3.png",
        cell4Path = "assets/images/4.png",
        cell5Path = "assets/images/5.png",
        cell6Path = "assets/images/6.png",
        cell7Path = "assets/images/7.png",
        cell8Path = "assets/images/8.png",

        minePath = "assets/images/mine.png",
        mineExplodedPath = "assets/images/mine_exploded.png",

        iconPath = "assets/images/icon.png",
        flagPath = "assets/images/flag.png",
        restartPath = "assets/images/restart.png"
    },
    fonts = {
        caveatRegularPath = "assets/fonts/caveat_regular.ttf",
        caveatBoldPath = "assets/fonts/caveat_bold.ttf"
    }
}


return GameSettings
