local GameSettings = require("src.settings.gameSettings")

local NEIGHBORING_CELLS = {
    { dx = -1, dy = -1 }, { dx = 0, dy = -1 }, { dx = 1, dy = -1 },
    { dx = -1, dy = 0 }, --[[{ dx = 0, dy = 0 }]] { dx = 1, dy = 0 },
    { dx = -1, dy = 1 }, { dx = 0, dy = 1 }, { dx = 1, dy = 1 }
}

local Board = {}

Board.cells = {}

function Board.create()
    for y = 1, GameSettings.gridHeight do
        Board.cells[y] = {}

        for x = 1, GameSettings.gridWidth do
            Board.cells[y][x] = {
                isMined = false,
                mineExploded = false,
                neighborMines = 0,
                isRevealed = false,
                isFlagged = false
            }
        end
    end
end

function Board.placeMines(firstCellX, firstCellY, countMines)
    local placedMines = 0
    local x, y

    while placedMines < countMines do
        x = math.random(1, GameSettings.gridWidth)
        y = math.random(1, GameSettings.gridHeight)

        if not Board.cells[y][x].isMined and
            not (x == firstCellX and y == firstCellY) then
            Board.cells[y][x].isMined = true
            placedMines = placedMines + 1
        end
    end
end

function Board.calculateNeighborMines()
    for y, row in ipairs(Board.cells) do
        for x, cell in ipairs(row) do
            if not cell.isMined then
                local count = 0

                for _, value in ipairs(NEIGHBORING_CELLS) do
                    local nx = x + value.dx
                    local ny = y + value.dy

                    if Board.isInBounds(nx, ny)
                        and Board.cells[ny][nx].isMined then
                        count = count + 1
                    end
                end

                cell.neighborMines = count
            end
        end
    end
end

function Board.isInBounds(x, y)
    return x >= 1 and x <= GameSettings.gridWidth
        and y >= 1 and y <= GameSettings.gridHeight
end

function Board.revealCell(x, y)
    if not Board.isInBounds(x, y) then return end

    local cell = Board.cells[y][x]

    if cell.isRevealed or cell.isFlagged then return end

    cell.isRevealed = true

    if cell.neighborMines == 0 and not cell.isMined then
        for _, value in ipairs(NEIGHBORING_CELLS) do
            if value.dx ~= 0 or value.dy ~= 0 then
                Board.revealCell(x + value.dx, y + value.dy)
            end
        end
    end
end

function Board.revealAllMines()
    for _, row in ipairs(Board.cells) do
        for _, cell in ipairs(row) do
            if cell.isMined then
                cell.isRevealed = true
            end
        end
    end
end

function Board.printBoardConsole()
    for _, row in ipairs(Board.cells) do
        local line = ""

        for _, cell in ipairs(row) do
            if cell.isMined then
                line = line .. "X "
            elseif cell.neighborMines > 0 then
                line = line .. cell.neighborMines .. " "
            else
                line = line .. ". "
            end
        end

        print(line)
    end
end

return Board
