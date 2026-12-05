local Data = require("data")

local Entities = {}
local nextItemUid = 1

function Entities.createItem(templateId, opts)
    local tpl = Data.ITEMS[templateId]
    if not tpl then return nil end
    opts = opts or {}
    local item = {}
    for k, v in pairs(tpl) do item[k] = v end

    item.uid = nextItemUid
    nextItemUid = nextItemUid + 1

    item.enchant = opts.enchant or 0
    item.cursed = opts.cursed or false
    -- Attention
    if opts.identified ~= nil then
        item.identified = opts.identified
    else
        item.identified = true
    end

    if not item.identified then
        if item.category == "potion" then
            item.unidName = Data.UNID_POTIONS[(item.uid % #Data.UNID_POTIONS) + 1]
        elseif item.category == "scroll" then
            item.unidName = Data.UNID.SCROLLS[(item.uid % #Data.UNID_SCROLLS) + 1]
        else
            item.unidName = "Mysterious " .. item.name
        end
    end
    return item
end

function Entities.recalcStats(p)
    local bonusStr, bonusInt, bonusCon, bonusDex =  0, 0, 0, 0
    local atk, def = 2, 0
    local totalWeight, totalBulk = 0, 0

    -- 1.Varre os slots equipados (em ordem fixa)
    for _, slot in ipairs(Data.SLOTS) do
        local it = p.equipment[slot]
        if it then
            atk = atk + (it.atk or 0) + (it.category == "weapon" and (it.enchant or 0) or 0)
            def = def + (it.def or 0) + (it.category ~= "weapon" and (it.enchant or 0) or 0)
            bonusStr = bonusStr + (it.strBonus or 0)
            bonutsInt = bonusInt + (it.intBonus or 0)
            bonusCon = bonusCon + (it.conBonus or 0)
            bonusDex = bonusDex + (it.dexBonus or 0)
            totalWeight = totalWeight + (it.weight or 0)
            totalBulk = totalBulk + (it.bulk or 0)
        end
    end

    -- 2. Soma o peso e volume da mochila
    for _, it in ipairs(p.inventory) do
        totalWeight = totalWeight + (it.weight or 0)
        totalBulk = totalBulk + (it.bulk or 0)
    end

    -- 3. Ouro também pesa (1 de peso a cada 200 moedas)
    totalWeight = totalWeight + math.floor((p.gold or 0) / 200)

    -- 4. Calcula atributos efetivos sem tocar nos atributos base (p.str, p.int ...)
    p.effStr = p.str + bonusStr
    p.effInt = p.int + bonusInt
    p.effCon = p.con + bonusCon
    p.effDex = p.dex + bonusDex

    -- 5. Deriva HP, MP, ATK, DEF e Carga
    p.maxHp = 24 + (p.effCon * 3) + ((p.level - 1) * 10)
    p.maxMp = 10 + (p.effInt * 2) + ((p.level - 1) * 5)
    p.hp = math.min(p.hp, p.maxHp)
    p.mp = math.min(p.mp, p.maxMp)

    p.atk = atk + math.floor(p.effStr / 2)
    p.def = def + math.floor(p.effDex / 4) + ((p.effects.shield or 0) > 0 and 5 or 0)

    p.weight = totalWeight
    p.maxWeight = 30 + (p.effStr * 4)
    p.bulk = totalBulk
    p.maxBulk = 24 + math.floor(p.effStr * 1.5)
    p.encumbered = (p.weight > p.maxWeight) or (p.bulk > p.maxBulk)
end

function Entities.spawnMonster(depth, x, y, forceBoss)
    local pool = {}
    for _, m in ipairs(Data.MONSTERS) do
        if forceBoss and m.boss then pool = { m }
            break
        elseif not forceBoss and not m.boss and depth >= m.minDepth and depth <= m.maxDepth then
            table.insert(pool, m)
        end
    end
    if #pool == 0 then pool = { Data.MONSTERS[1] } end
    local tpl = pool[math.random(#pool)]

    local m = {}
    for k, v in pairs(tpl) do m[k] = v end
    m.x = x
    m.y = y
    m.maxHp = m.hp
    m.awake = false
    return m
end

function Entities.resolveMelee(attacker, defender)
    local variance = math.random(-2, 3) local raw = (attacker.atk or 4) + variance
    local dmg = math.max(1, raw - math.floor((defender.def or 0) * 0.7))
    local crit = (math.random(100) <= 10)
    if crit then
        dmg = math.floor(dmg * 1.5)
    end
    defender.hp = defender.hp - dmg
    return dmg, crit
end
