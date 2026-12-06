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

-- North row of shops
buildHouse(4,  5,  7, 6,  7, 10, Data.TILE.SHOP_WEAPON)
buildHouse(22, 5,  7, 6, 25, 10, Data.TILE.SHOP_ARMOR)

-- South row of shops
buildHouse(4,  16, 7, 6,  7, 16, Data.TILE.SHOP_GENERAL)
buildHouse(13, 16, 4, 5, 15, 16, Data.TILE.SHOP_TEMPLE)
buildHouse(22, 16, 7, 6, 25, 16, Data.TILE.SHOP_SAGE)
buildHouse(30, 16, 5, 5, 32, 16, Data.TILE.SHOP_BANK)

-- Dungeon Entrance (North-Center)
local stairsX, stairsY = 18, 4
grid[stairsY][stairsX] = Data.TILE.STAIRS_DOWN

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

    -- Town is fully explored and visible in daylight
    for y = 1, h do
        for x = 1, w do
            explored[y][x] = true
            visible[y][x] = true
        end
    end

    return {
        depth = 0,
        name = "Village of Peasantbalill",
        w = w,
        h = h,
        grid = grid,
        explored = explored,
        visible = visible,
        monsters = {},
        items = {},
        startX = 18,
        startY = 13,
        stairsUp = nil,
        stairsDown = { x = stairsX, y = stairsY }
    }
end

-- Procedural Room-and-Corridor Dungeon Generator (Depth 1 .. MAX_DUNGEON_DEPTH)
function Dungeon.generateFloor(depth)
    local w, h = 48, 34
    local grid, explored, visible = createEmptyGrid(w, h, Data.TILE.WALL)
    local rooms = {}

    local function rectsOverlap(a, b)
        return a.x <= b.x + b.w + 1 and a.x + a.w + 1 >= b.x and a.y <= b.y + b.h + 1 and a.y + a.h + 1 >= b.y end

    local function carveRoom(r)
        for y = r.y, r.y + r.h - 1 do
            for x = r.x, r.x + r.w - 1 do
                grid[y][x] = Data.TILE.FLOOR
            end
        end
    end

    local function carveCorridor(x1, y1, x2, y2)
        local x, y = x1, y1
        while x ~= x2 do
            if grid[y][x] == Data.TILE.WALL then
                grid[y][x] = Data.TILE.FLOOR
            end
            x = x + (x2 > x and 1 or -1)
        end
        while y ~= y2 do
            if grid[y][x] == Data.TILE.WALL then
                grid[y][x] = Data.TILE.FLOOR
            end
            y = y + (y2 > y and 1 or -1)
        end
    end

    -- Place non-overlapping rectangular rooms
    for _ = 1, 4 do
        local rw = math.random(5, 10)
        local rh = math.random(4, 8)
        local rx = math.random(2, w - rw - 2)
        local ry = math.random(2, h, - rh - 2)
        local candidate = {
            x = rx, y = ry, w = rw, h = rh,
            cx = math.floor(rx + rw/2),
            cy = math.floor(ry + rh/2)
        }

        local overlaps = false
        for _, other in ipairs(rooms) do
            if rectsOverlap(candidate, other) then
                overlaps = true
                break
            end
        end

        if not overlaps then
            carveRoom(candidate)
            if #rooms > 0 then
                local prev = rooms[#rooms]
                carveCorridor(prev.cx, prev.cy, candidate.cx, candidate.cy)
            end
            table.insert(rooms, candidate)
        end
    end

    local firstRoom = rooms[1]
    local lastRoom = rooms[#rooms]