local Data = require("data")
local Entities = require("entities")

local Dungeon = {}

local function createEmptyGrid(w, h, fillTile)
    local grid, explored, visible = {}, {}, {}
    for y = 1, h do
        grid[y], explored[y], visible[y] = {}, {}, {}
        for x = 1, w do
            grid[y][x] = fillTile
            explored[y][x] = false
            visible[y][x] = false
        end
    end
    return grid, explored, visible
end

local function buildHouse(bx, by, bw, bh, doorX, doorY, shopTile)
    for y = by, by + bh - 1 do
        for x = bx, bx + bw - 1 do
            if y == by or y == by + bh -1 or x == bx or x == bx + bw - 1 then
                grid[y][x] = Data.TILE.WALL
            else grid[y][x] = Data.TILE.FLOOR
            end
        end
    end
    grid[doorY][doorX] = shopTile
end

-- Builds Village (Depth 0) with the game's shops
function Dungeon.generateTown()
    local w, h = 36, 26
    local grid, explored, visible = createEmptyGrid(w, h, Data.TILE.GRASS)

    -- Border walls / forest edge
    for x = 1, w do
        grid[1][x] = Data.TILE.WALL
        grid[h][x] = Data.TILE.WALL
    end
    for y = 1, h do
        grid[y][1]  = Data.TILE.WALL
        grid[y][w] = Data.TILE.WALL
    end

    -- Central cobblestone roads
    for x = 3, w -2 do grid[13][x] = Data.TILE.ROAD end
    for y = 4, h - 3 do grid[y][18] = Data.TILE.ROAD end

