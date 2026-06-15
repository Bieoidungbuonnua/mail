repeat task.wait() until game:IsLoaded()
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local StarterGui = game:GetService("StarterGui")
local LocalPlayer = Players.LocalPlayer
repeat task.wait() until LocalPlayer
getgenv().Config = getgenv().Config or {
    AutoMail = true,
    MailRecipientUsername = "AlphaBronteHero681",
    MailRecipientUserId = ,
    MailNote = "auto-shipped from main",
    MailPets = true,
    MailFruits = true,
    MailSeeds = true,
    MailMinPetPrice = 0,
    MailMinFruitPrice = 0,
    MailMinSeedPrice = 0,
    MailSendDelaySec = 1.8,
    MailMaxItemsPerBatch = 20,
    MailSkipEquippedPets = true,
    MailSkipLockedOrFavorite = true,
    MailDebug = true,
    MailDryRun = false,
    MailVerboseScan = true,
    MailLogSkipped = true,
    MailLogAccepted = true,
    MailLogRawFruitData = true,
    MailLogRawSeedData = true,
    MailMaxScanLog = 180,
    MailFruitAllowAllNamesIfMutationFilter = true,
    MailSeedAllowAllNamesIfMutationFilter = true,
    MailTreatFavoriteMutationsAsSeedItemNames = true,
    SeedEnabled = {
        Acorn = false,
        Apple = false,
        ["Baby Cactus"] = false,
        Bamboo = true,
        Banana = false,
        Blueberry = false,
        Cactus = false,
        Carrot = false,
        Cherry = false,
        Coconut = false,
        Corn = false,
        ["Dragon Fruit"] = true,
        ["Dragon's Breath"] = true,
        ["Ghost Pepper"] = false,
        ["Glow Mushroom"] = false,
        Grape = false,
        ["Green Bean"] = false,
        ["Horned Melon"] = false,
        Mango = false,
        ["Moon Bloom"] = true,
        Mushroom = true,
        Pineapple = false,
        ["Poison Apple"] = false,
        ["Poison Ivy"] = false,
        Pomegranate = false,
        Romanesco = false,
        Strawberry = false,
        Sunflower = false,
        Tomato = false,
        Tulip = false,
        ["Venus Fly Trap"] = false,
        ["Gold Seed"] = true,
        ["Rainbow Seed"] = true,
    },
    GearEnabled = {},
    PetEnabled = {
        Bee = false,
        BlackDragon = false,
        Bunny = false,
        Deer = false,
        Frog = false,
        GoldenDragonfly = false,
        IceSerpent = false,
        Monkey = false,
        Owl = false,
        Raccoon = true,
        Robin = true,
        Unicorn = true,
    },
    FruitEnabled = {
        Acorn = false,
        Apple = false,
        ["Baby Cactus"] = false,
        Bamboo = false,
        Banana = false,
        Blueberry = false,
        Cactus = false,
        Carrot = false,
        Cherry = false,
        Coconut = false,
        Corn = false,
        ["Dragon Fruit"] = false,
        ["Dragon's Breath"] = false,
        ["Ghost Pepper"] = false,
        ["Glow Mushroom"] = false,
        Grape = false,
        ["Green Bean"] = false,
        ["Horned Melon"] = false,
        Mango = false,
        ["Moon Bloom"] = true,
        Mushroom = false,
        Pineapple = false,
        ["Poison Apple"] = false,
        ["Poison Ivy"] = false,
        Pomegranate = false,
        Romanesco = false,
        Strawberry = false,
        Sunflower = false,
        Tomato = false,
        Tulip = false,
        ["Venus Fly Trap"] = false,
    },
    FavoriteMutations = {
        Bloodlit = false,
        Chained = false,
        Electric = false,
        Frozen = false,
        Gold = true,
        Pizza = false,
        Rainbow = true,
        Solarflare = false,
        Starstruck = false,
    },
    SpecialToolsEnabled = {
        Carpet = true,
        Crowbar = true,
        PowerHose = true,
    },
}
local Config = getgenv().Config
Config.AutoMail = Config.AutoMail ~= false
Config.MailRecipientUsername = Config.MailRecipientUsername or "M00nncDancertcRaven1"
Config.MailRecipientUserId = tonumber(Config.MailRecipientUserId or 11020548557) or 0
Config.MailNote = Config.MailNote or "auto-shipped from main"
Config.MailPets = Config.MailPets ~= false
Config.MailFruits = Config.MailFruits ~= false
Config.MailSeeds = Config.MailSeeds ~= false
Config.MailMinPetPrice = tonumber(Config.MailMinPetPrice or 0) or 0
Config.MailMinFruitPrice = tonumber(Config.MailMinFruitPrice or 0) or 0
Config.MailMinSeedPrice = tonumber(Config.MailMinSeedPrice or 0) or 0
Config.MailSendDelaySec = tonumber(Config.MailSendDelaySec or 1.8) or 1.8
Config.MailMaxItemsPerBatch = math.clamp(tonumber(Config.MailMaxItemsPerBatch or 20) or 20, 1, 20)
Config.MailSkipEquippedPets = Config.MailSkipEquippedPets ~= false
Config.MailSkipLockedOrFavorite = Config.MailSkipLockedOrFavorite ~= false
Config.MailDebug = Config.MailDebug ~= false
Config.MailDryRun = Config.MailDryRun == true
Config.MailVerboseScan = Config.MailVerboseScan ~= false
Config.MailLogSkipped = Config.MailLogSkipped ~= false
Config.MailLogAccepted = Config.MailLogAccepted ~= false
Config.MailLogRawFruitData = Config.MailLogRawFruitData ~= false
Config.MailLogRawSeedData = Config.MailLogRawSeedData ~= false
Config.MailMaxScanLog = tonumber(Config.MailMaxScanLog or 180) or 180
Config.MailFruitAllowAllNamesIfMutationFilter = Config.MailFruitAllowAllNamesIfMutationFilter ~= false
Config.MailSeedAllowAllNamesIfMutationFilter = Config.MailSeedAllowAllNamesIfMutationFilter ~= false
Config.MailTreatFavoriteMutationsAsSeedItemNames = Config.MailTreatFavoriteMutationsAsSeedItemNames ~= false
Config.SeedEnabled = Config.SeedEnabled or {
    Acorn = false,
    Apple = false,
    ["Baby Cactus"] = false,
    Bamboo = false,
    Banana = false,
    Blueberry = false,
    Cactus = false,
    Carrot = false,
    Cherry = false,
    Coconut = false,
    Corn = false,
    ["Dragon Fruit"] = false,
    ["Dragon's Breath"] = false,
    ["Ghost Pepper"] = false,
    ["Glow Mushroom"] = false,
    Grape = false,
    ["Green Bean"] = false,
    ["Horned Melon"] = false,
    Mango = false,
    ["Moon Bloom"] = false,
    Mushroom = false,
    Pineapple = false,
    ["Poison Apple"] = false,
    ["Poison Ivy"] = false,
    Pomegranate = false,
    Romanesco = false,
    Strawberry = false,
    Sunflower = false,
    Tomato = false,
    Tulip = false,
    ["Venus Fly Trap"] = false,
    ["Gold Seed"] = false,
    ["Rainbow Seed"] = false,
}
Config.PetEnabled = Config.PetEnabled or {
    Bee = false,
    BlackDragon = false,
    Bunny = false,
    Deer = false,
    Frog = false,
    GoldenDragonfly = false,
    IceSerpent = false,
    Monkey = false,
    Owl = false,
    Raccoon = false,
    Robin = false,
    Unicorn = false,
}
Config.FruitEnabled = Config.FruitEnabled or {
    Acorn = false,
    Apple = false,
    ["Baby Cactus"] = false,
    Bamboo = false,
    Banana = false,
    Blueberry = false,
    Cactus = false,
    Carrot = false,
    Cherry = false,
    Coconut = false,
    Corn = false,
    ["Dragon Fruit"] = false,
    ["Dragon's Breath"] = false,
    ["Ghost Pepper"] = false,
    ["Glow Mushroom"] = false,
    Grape = false,
    ["Green Bean"] = false,
    ["Horned Melon"] = false,
    Mango = false,
    ["Moon Bloom"] = false,
    Mushroom = false,
    Pineapple = false,
    ["Poison Apple"] = false,
    ["Poison Ivy"] = false,
    Pomegranate = false,
    Romanesco = false,
    Strawberry = false,
    Sunflower = false,
    Tomato = false,
    Tulip = false,
    ["Venus Fly Trap"] = false,
}
Config.FavoriteMutations = Config.FavoriteMutations or {
    Bloodlit = false,
    Chained = false,
    Electric = false,
    Frozen = false,
    Gold = true,
    Pizza = false,
    Rainbow = true,
    Solarflare = false,
    Starstruck = false,
}
if not Config.AutoMail then
    warn("[AutoMail] AutoMail = false, script stopped")
    return
end
if getgenv().AutoMailToAlt_Running then
    warn("[AutoMail] Script đang chạy rồi")
    return
end
getgenv().AutoMailToAlt_Running = true
local function log(...)
    if Config.MailDebug then
        print("[AutoMail]", ...)
    end
end
local scanLogCount = 0
local function resetScanLog()
    scanLogCount = 0
end
local function scanLog(...)
    if not Config.MailDebug or not Config.MailVerboseScan then
        return
    end
    scanLogCount += 1
    if scanLogCount <= Config.MailMaxScanLog then
        print("[AutoMail][SCAN]", ...)
    elseif scanLogCount == Config.MailMaxScanLog + 1 then
        print("[AutoMail][SCAN]", "Đã đạt MailMaxScanLog, ẩn bớt log scan trong vòng này")
    end
end
local function boolText(v)
    return v and "true" or "false"
end
local function joinArray(arr)
    if type(arr) ~= "table" or #arr <= 0 then
        return "none"
    end
    local tmp = {}
    for _, v in ipairs(arr) do
        table.insert(tmp, tostring(v))
    end
    return table.concat(tmp, ",")
end
local function compactDumpTable(t, maxItems)
    if type(t) ~= "table" then
        return tostring(t)
    end
    local parts = {}
    local n = 0
    for k, v in pairs(t) do
        n += 1
        if n > (maxItems or 18) then
            table.insert(parts, "...")
            break
        end
        local tv = type(v)
        local shown
        if tv == "table" then
            shown = "{table}"
        elseif tv == "string" or tv == "number" or tv == "boolean" then
            shown = tostring(v)
        else
            shown = tv
        end
        table.insert(parts, tostring(k) .. "=" .. shown)
    end
    table.sort(parts)
    return "{" .. table.concat(parts, ", ") .. "}"
end
local function notify(title, text, duration)
    pcall(function()
        StarterGui:SetCore("SendNotification", {
            Title = title or "AutoMail",
            Text = text or "",
            Duration = duration or 4,
        })
    end)
    log(title, text)
end
local function safeRequire(inst)
    if not inst then return nil end
    local ok, result = pcall(require, inst)
    if ok then return result end
    warn("[AutoMail] require fail:", inst:GetFullName(), result)
    return nil
end
local function cleanUsername(name)
    name = tostring(name or "")
    name = name:gsub("^%s*@?", ""):gsub("%s+$", "")
    return name
end
local function isValidUsername(name)
    return type(name) == "string" and #name >= 3 and #name <= 20 and name:match("^[%w_]+$") ~= nil
end
local function sameText(a, b)
    return string.lower(tostring(a or "")) == string.lower(tostring(b or ""))
end
local function norm(s)
    s = tostring(s or "")
    s = s:gsub("%s+", "")
    s = s:gsub("[_%-']", "")
    return string.lower(s)
end
local function tableHasAnyTrue(t)
    if type(t) ~= "table" then return false end
    for _, v in pairs(t) do
        if v == true then
            return true
        end
    end
    return false
end
local function tableEnabled(t, name)
    if type(t) ~= "table" then
        return true
    end
    if not tableHasAnyTrue(t) then
        return false
    end
    if t[name] == true then
        return true
    end
    local n = norm(name)
    for k, v in pairs(t) do
        if v == true and norm(k) == n then
            return true
        end
    end
    return false
end
local function isLockedOrFavorite(entry)
    if type(entry) ~= "table" then return false end
    return entry.Locked == true
        or entry.IsLocked == true
        or entry.Favorite == true
        or entry.Favorited == true
        or entry.IsFavorite == true
end
local function getCountFromEntry(v)
    if type(v) == "number" then
        return v
    end
    if type(v) == "table" then
        return tonumber(v.Count or v.Amount or v.Quantity or v.Stack or 0) or 0
    end
    return 0
end
local function extractName(entry, itemKey, keys)
    if type(entry) == "table" then
        for _, key in ipairs(keys) do
            if entry[key] ~= nil and tostring(entry[key]) ~= "" then
                return tostring(entry[key])
            end
        end
    end
    return tostring(itemKey or "")
end
local function extractMutations(entry, extraText)
    local out = {}
    local seen = {}
    local function push(v)
        if v == nil then return end
        local text = tostring(v)
        if text == "" or text == "nil" then return end
        local n = norm(text)
        if n ~= "" and not seen[n] then
            seen[n] = true
            table.insert(out, text)
        end
    end
    local function add(v)
        if v == nil then return end
        local tv = type(v)
        if tv == "string" or tv == "number" or tv == "boolean" then
            for token in tostring(v):gmatch("[^,%s/|%[%]%(%):]+") do
                push(token)
            end
        elseif tv == "table" then
            for k, vv in pairs(v) do
                if vv == true then
                    push(k)
                elseif type(vv) == "string" or type(vv) == "number" then
                    push(vv)
                elseif type(k) == "string" and norm(k):find("mutation") and vv ~= nil then
                    add(vv)
                end
            end
        end
    end
    local function addKnownMutationsFromText(v)
        if v == nil or type(Config.FavoriteMutations) ~= "table" then return end
        local text = tostring(v)
        if text == "" then return end
        local nText = norm(text)
        local lowText = string.lower(text)
        for mutName, _ in pairs(Config.FavoriteMutations) do
            local mutText = tostring(mutName)
            local nMut = norm(mutText)
            if nMut ~= "" then
                local lowMut = string.lower(mutText)
                local tokenPattern = "%f[%w]" .. lowMut:gsub("([^%w])", "%%%1") .. "%f[%W]"
                if lowText:find(tokenPattern) or nText == nMut or nText:find(nMut, 1, true) then
                    push(mutText)
                end
            end
        end
    end
    if type(entry) == "table" then
        add(entry.Mutation)
        add(entry.Mutations)
        add(entry.FruitMutation)
        add(entry.SeedMutation)
        add(entry.Variant)
        add(entry.Type)
        addKnownMutationsFromText(entry.Name)
        addKnownMutationsFromText(entry.DisplayName)
        addKnownMutationsFromText(entry.FruitName)
        addKnownMutationsFromText(entry.SeedName)
        addKnownMutationsFromText(entry.ItemName)
        if type(entry.Data) == "table" then
            add(entry.Data.Mutation)
            add(entry.Data.Mutations)
            add(entry.Data.FruitMutation)
            add(entry.Data.SeedMutation)
            addKnownMutationsFromText(entry.Data.Name)
            addKnownMutationsFromText(entry.Data.DisplayName)
            addKnownMutationsFromText(entry.Data.FruitName)
            addKnownMutationsFromText(entry.Data.SeedName)
        end
        if type(entry.Attributes) == "table" then
            add(entry.Attributes.Mutation)
            add(entry.Attributes.Mutations)
            add(entry.Attributes.FruitMutation)
            add(entry.Attributes.SeedMutation)
            addKnownMutationsFromText(entry.Attributes.Name)
            addKnownMutationsFromText(entry.Attributes.DisplayName)
            addKnownMutationsFromText(entry.Attributes.FruitName)
            addKnownMutationsFromText(entry.Attributes.SeedName)
        end
        for k, v in pairs(entry) do
            if type(k) == "string" and norm(k):find("mutation") then
                add(v)
            end
        end
    end
    addKnownMutationsFromText(extraText)
    return out
end
local function mutationAllowed(entry, extraText)
    local whitelist = Config.FavoriteMutations
    if type(whitelist) ~= "table" or not tableHasAnyTrue(whitelist) then
        return true
    end
    local muts = extractMutations(entry, extraText)
    for _, m in ipairs(muts) do
        if tableEnabled(whitelist, m) then
            return true
        end
    end
    return false
end
local function mutationAllowedDetailed(entry, extraText)
    local whitelist = Config.FavoriteMutations
    local muts = extractMutations(entry, extraText)
    if type(whitelist) ~= "table" or not tableHasAnyTrue(whitelist) then
        return true, "FavoriteMutations không bật mục nào => bỏ lọc mutation", muts
    end
    for _, m in ipairs(muts) do
        if tableEnabled(whitelist, m) then
            return true, "mutation match whitelist: " .. tostring(m), muts
        end
    end
    return false, "mutation không match FavoriteMutations=true; found=" .. joinArray(muts), muts
end
local function fruitNameAllowedDetailed(fruitName)
    if tableEnabled(Config.FruitEnabled, fruitName) then
        return true, "fruit name match FruitEnabled"
    end
    if Config.MailFruitAllowAllNamesIfMutationFilter
        and not tableHasAnyTrue(Config.FruitEnabled)
        and tableHasAnyTrue(Config.FavoriteMutations) then
        return true, "FruitEnabled không có true, FavoriteMutations có true => allow mọi fruit name rồi lọc mutation"
    end
    return false, "FruitEnabled không bật: " .. tostring(fruitName)
end
local function seedItemNameMatchesFavoriteMutation(...)
    if Config.MailTreatFavoriteMutationsAsSeedItemNames == false then
        return false, "MailTreatFavoriteMutationsAsSeedItemNames=false", nil
    end
    if type(Config.FavoriteMutations) ~= "table" or not tableHasAnyTrue(Config.FavoriteMutations) then
        return false, "FavoriteMutations không bật", nil
    end
    local texts = {...}
    for _, rawText in ipairs(texts) do
        if rawText ~= nil then
            local text = tostring(rawText)
            local nText = norm(text)
            if nText ~= "" then
                for mutName, enabled in pairs(Config.FavoriteMutations) do
                    if enabled == true then
                        local mut = tostring(mutName)
                        local nMut = norm(mut)
                        local nMutSeed = norm(mut .. " Seed")
                        if nText == nMutSeed
                            or nText == nMut
                            or nText:find(nMutSeed, 1, true)
                            or nText:find(nMut .. "seed", 1, true)
                        then
                            return true, "seed item name match FavoriteMutations: " .. mut .. " Seed", mut
                        end
                    end
                end
            end
        end
    end
    return false, "seed item name không match Gold/Rainbow/...", nil
end
local function seedNameAllowedDetailed(seedName)
    if tableEnabled(Config.SeedEnabled, seedName) then
        return true, "seed name match SeedEnabled"
    end
    if Config.MailSeedAllowAllNamesIfMutationFilter
        and not tableHasAnyTrue(Config.SeedEnabled)
        and tableHasAnyTrue(Config.FavoriteMutations) then
        return true, "SeedEnabled không có true, FavoriteMutations có true => allow mọi seed name rồi lọc mutation"
    end
    return false, "SeedEnabled không bật: " .. tostring(seedName)
end
local SharedModules = ReplicatedStorage:WaitForChild("SharedModules")
local SharedData = ReplicatedStorage:WaitForChild("SharedData")
local Networking = safeRequire(SharedModules:WaitForChild("Networking"))
local PlayerStateClient = safeRequire(ReplicatedStorage:WaitForChild("ClientModules"):WaitForChild("PlayerStateClient"))
local FruitValueCalc = safeRequire(SharedModules:FindFirstChild("FruitValueCalc"))
local SellValueData = safeRequire(SharedModules:FindFirstChild("SellValueData"))
local PetData = safeRequire(SharedData:FindFirstChild("PetData"))
local PetTypes = safeRequire(SharedData:FindFirstChild("PetTypes"))
local PetSizes = safeRequire(SharedData:FindFirstChild("PetSizes"))
if not Networking or not Networking.Mailbox or not Networking.Mailbox.SendBatch or not Networking.Mailbox.LookupPlayer then
    notify("AutoMail", "Không tìm thấy Networking.Mailbox SendBatch/LookupPlayer", 6)
    getgenv().AutoMailToAlt_Running = false
    return
end
if not PlayerStateClient then
    notify("AutoMail", "Không tìm thấy PlayerStateClient", 6)
    getgenv().AutoMailToAlt_Running = false
    return
end
local Target = {
    UserId = nil,
    Username = nil,
    DisplayName = nil,
}
local function resolveUsernameFromUserId(userId)
    if type(userId) ~= "number" or userId <= 0 then return nil end
    local ok, result = pcall(function()
        return Players:GetNameFromUserIdAsync(userId)
    end)
    if ok and type(result) == "string" and result ~= "" then
        return result
    end
    return nil
end
local function verifyRecipient()
    local targetName = cleanUsername(Config.MailRecipientUsername)
    local expectedUserId = tonumber(Config.MailRecipientUserId or 0) or 0
    if targetName == "" and expectedUserId > 0 then
        targetName = resolveUsernameFromUserId(expectedUserId) or ""
    end
    if not isValidUsername(targetName) then
        return false, "MailRecipientUsername không hợp lệ"
    end
    local ok, userId, displayName = pcall(function()
        return Networking.Mailbox.LookupPlayer:Fire(targetName)
    end)
    if not ok then
        return false, "LookupPlayer lỗi"
    end
    if type(userId) ~= "number" or userId <= 0 then
        return false, "Không tìm thấy người nhận: " .. targetName
    end
    if userId == LocalPlayer.UserId then
        return false, "Không gửi cho chính account đang chạy script"
    end
    if expectedUserId > 0 and userId ~= expectedUserId then
        return false, string.format("UserId lookup sai: expected %d, got %d", expectedUserId, userId)
    end
    local realUsername = resolveUsernameFromUserId(userId)
    if realUsername and not sameText(realUsername, targetName) and expectedUserId <= 0 then
        return false, string.format("Username không khớp: nhập %s, thật %s", targetName, realUsername)
    end
    Target.UserId = userId
    Target.Username = realUsername or targetName
    Target.DisplayName = tostring(displayName or "")
    return true, string.format("Verified recipient: @%s [%d]", Target.Username, Target.UserId)
end
local function getPetDataByName(name)
    if type(PetData) ~= "table" then return nil end
    if type(name) ~= "string" then return nil end
    if type(PetData[name]) == "table" then
        return PetData[name]
    end
    local n = norm(name)
    for k, data in pairs(PetData) do
        if norm(k) == n then
            return data
        end
        if type(data) == "table" then
            if data.DisplayName and norm(data.DisplayName) == n then
                return data
            end
            if data.Name and norm(data.Name) == n then
                return data
            end
        end
    end
    return nil
end
local function getBoostMultiplier(module, value)
    if type(module) == "table" and type(module.GetBoostMultiplier) == "function" then
        local ok, result = pcall(function()
            return module.GetBoostMultiplier(value)
        end)
        if ok and type(result) == "number" and result > 0 then
            return result
        end
    end
    return 1
end
local function getPetValue(itemKey, entry)
    if type(entry) ~= "table" then return 0 end
    local petName = extractName(entry, itemKey, {"Name", "PetName", "Species", "DisplayName"})
    local data = getPetDataByName(petName)
    local base = 0
    if type(data) == "table" then
        base = tonumber(data.BasePrice or data.Price or data.Cost or data.SellPrice or 0) or 0
    end
    local sizeMul = getBoostMultiplier(PetSizes, entry.Size)
    local typeMul = getBoostMultiplier(PetTypes, entry.Type or entry.Mutation)
    return math.floor(base * sizeMul * typeMul)
end
local function getFruitValue(itemKey, entry)
    if type(entry) ~= "table" or type(FruitValueCalc) ~= "function" then
        return 0
    end
    local fruitName = extractName(entry, itemKey, {"FruitName", "Name", "DisplayName"})
    local sizeMultiplier = tonumber(entry.SizeMultiplier or entry.Size or 1) or 1
    local mutation = entry.Mutation
    local decayAlpha = tonumber(entry.DecayAlpha or entry.Decay or 0) or 0
    local ok, result = pcall(function()
        return FruitValueCalc(fruitName, sizeMultiplier, mutation, LocalPlayer, decayAlpha)
    end)
    if ok and type(result) == "number" then
        return math.floor(result)
    end
    return 0
end
local function getSeedValue(seedName)
    if type(SellValueData) == "table" then
        local value = SellValueData[seedName]
        if type(value) == "number" then
            return value
        end
        local n = norm(seedName)
        for k, v in pairs(SellValueData) do
            if norm(k) == n and type(v) == "number" then
                return v
            end
        end
    end
    return 0
end
local function waitLocalReplica(timeout)
    local replica = nil
    if type(PlayerStateClient.WaitForLocalReplica) == "function" then
        local ok, result = pcall(function()
            return PlayerStateClient:WaitForLocalReplica(timeout or 30)
        end)
        if ok then replica = result end
    end
    if not replica and type(PlayerStateClient.GetLocalReplica) == "function" then
        local started = os.clock()
        repeat
            local ok, result = pcall(function()
                return PlayerStateClient:GetLocalReplica()
            end)
            if ok and result then
                replica = result
                break
            end
            task.wait(0.25)
        until os.clock() - started > (timeout or 30)
    end
    return replica
end
local function getInventory()
    local replica = waitLocalReplica(30)
    if not replica or type(replica.Data) ~= "table" or type(replica.Data.Inventory) ~= "table" then
        return nil
    end
    return replica.Data.Inventory
end
local function addCandidate(list, category, itemKey, count, value, displayName, entry)
    table.insert(list, {
        Category = category,
        ItemKey = tostring(itemKey),
        Available = math.max(1, math.floor(tonumber(count) or 1)),
        Value = math.floor(tonumber(value) or 0),
        DisplayName = tostring(displayName or itemKey),
        Entry = entry,
    })
end
local function scanCandidates()
    resetScanLog()
    local inv = getInventory()
    if not inv then
        return {}, "Không đọc được Inventory replica"
    end
    local list = {}
    scanLog("Bắt đầu scan inventory", "Pets=" .. boolText(type(inv.Pets) == "table"), "Fruits=" .. boolText(type(inv.HarvestedFruits) == "table"), "Seeds=" .. boolText(type(inv.Seeds) == "table"))
    scanLog("Filter", "PetMin=" .. tostring(Config.MailMinPetPrice), "FruitMin=" .. tostring(Config.MailMinFruitPrice), "SeedMin=" .. tostring(Config.MailMinSeedPrice))
    scanLog("Whitelist state", "PetAnyTrue=" .. boolText(tableHasAnyTrue(Config.PetEnabled)), "FruitAnyTrue=" .. boolText(tableHasAnyTrue(Config.FruitEnabled)), "SeedAnyTrue=" .. boolText(tableHasAnyTrue(Config.SeedEnabled)), "MutationAnyTrue=" .. boolText(tableHasAnyTrue(Config.FavoriteMutations)), "mode=NAME_OR_MUTATION_OR_SEED_ITEM_NAME")
    if Config.MailPets and type(inv.Pets) == "table" then
        for itemKey, entry in pairs(inv.Pets) do
            if type(entry) == "table" and entry.Id ~= nil then
                local petName = extractName(entry, itemKey, {"Name", "PetName", "Species", "DisplayName"})
                local enabled = tableEnabled(Config.PetEnabled, petName)
                local equipped = entry.Equipped == true
                local locked = isLockedOrFavorite(entry)
                local value = getPetValue(itemKey, entry)
                if Config.MailLogSkipped or Config.MailLogAccepted then
                    scanLog(string.format("PET key=%s name=%s value=%d enabled=%s equipped=%s locked/fav=%s", tostring(itemKey), tostring(petName), value, boolText(enabled), boolText(equipped), boolText(locked)))
                end
                if not enabled then
                    if Config.MailLogSkipped then scanLog("SKIP PET", petName, "reason=PetEnabled false hoặc chưa bật true") end
                elseif Config.MailSkipEquippedPets and equipped then
                    if Config.MailLogSkipped then scanLog("SKIP PET", petName, "reason=đang equipped") end
                elseif Config.MailSkipLockedOrFavorite and locked then
                    if Config.MailLogSkipped then scanLog("SKIP PET", petName, "reason=locked/favorite") end
                elseif value < Config.MailMinPetPrice then
                    if Config.MailLogSkipped then scanLog("SKIP PET", petName, "reason=value thấp hơn MailMinPetPrice", value) end
                else
                    if Config.MailLogAccepted then scanLog("ADD PET", petName, "key=" .. tostring(itemKey), "value=" .. tostring(value)) end
                    addCandidate(list, "Pets", itemKey, 1, value, petName, entry)
                end
            else
                if Config.MailLogSkipped then scanLog("SKIP PET RAW", tostring(itemKey), "reason=entry không phải table hoặc thiếu Id", compactDumpTable(entry, 10)) end
            end
        end
    else
        scanLog("Bỏ scan pets", "MailPets=" .. boolText(Config.MailPets), "inv.Pets type=" .. type(inv.Pets))
    end
    if Config.MailFruits and type(inv.HarvestedFruits) == "table" then
        for itemKey, entry in pairs(inv.HarvestedFruits) do
            if type(entry) == "table" and entry.Id ~= nil then
                local fruitName = extractName(entry, itemKey, {"FruitName", "Name", "DisplayName"})
                local nameOk, nameReason = fruitNameAllowedDetailed(fruitName)
                local mutOk, mutReason, muts = mutationAllowedDetailed(entry, itemKey)
                local mutFilterOn = tableHasAnyTrue(Config.FavoriteMutations)
                local allowByMutation = mutFilterOn and mutOk
                local allowByName = nameOk
                local allowFruit = allowByName or allowByMutation
                local locked = isLockedOrFavorite(entry)
                local value = getFruitValue(itemKey, entry)
                if Config.MailLogRawFruitData then
                    scanLog("FRUIT RAW", "key=" .. tostring(itemKey), compactDumpTable(entry, 24))
                end
                if Config.MailLogSkipped or Config.MailLogAccepted then
                    scanLog(string.format("FRUIT key=%s name=%s mutation=%s value=%d nameOk=%s mutOk=%s allow=%s locked/fav=%s", tostring(itemKey), tostring(fruitName), joinArray(muts), value, boolText(nameOk), boolText(mutOk), boolText(allowFruit), boolText(locked)))
                end
                if not allowFruit then
                    if Config.MailLogSkipped then
                        scanLog("SKIP FRUIT", fruitName, "reason=name/mutation đều không match", "nameReason=" .. tostring(nameReason), "mutReason=" .. tostring(mutReason))
                    end
                elseif Config.MailSkipLockedOrFavorite and locked then
                    if Config.MailLogSkipped then scanLog("SKIP FRUIT", fruitName, "reason=locked/favorite") end
                elseif value < Config.MailMinFruitPrice then
                    if Config.MailLogSkipped then scanLog("SKIP FRUIT", fruitName, "reason=value thấp hơn MailMinFruitPrice", value) end
                else
                    local shown = fruitName
                    if #muts > 0 then
                        shown = shown .. " [" .. table.concat(muts, ",") .. "]"
                    end
                    local reason = allowByName and nameReason or mutReason
                    if Config.MailLogAccepted then scanLog("ADD FRUIT", shown, "key=" .. tostring(itemKey), "value=" .. tostring(value), "reason=" .. tostring(reason)) end
                    addCandidate(list, "HarvestedFruits", itemKey, 1, value, shown, entry)
                end
            else
                if Config.MailLogSkipped then scanLog("SKIP FRUIT RAW", tostring(itemKey), "reason=entry không phải table hoặc thiếu Id", compactDumpTable(entry, 10)) end
            end
        end
    else
        scanLog("Bỏ scan fruits", "MailFruits=" .. boolText(Config.MailFruits), "inv.HarvestedFruits type=" .. type(inv.HarvestedFruits))
    end
    if Config.MailSeeds and type(inv.Seeds) == "table" then
        for seedName, seedEntry in pairs(inv.Seeds) do
            local amount = getCountFromEntry(seedEntry)
            local realSeedName = extractName(seedEntry, seedName, {"SeedName", "Name", "DisplayName", "ItemName"})
            local nameOk, nameReason = seedNameAllowedDetailed(realSeedName)
            local mutOk, mutReason, muts = mutationAllowedDetailed(seedEntry, seedName)
            local seedItemOk, seedItemReason, seedItemMutation = seedItemNameMatchesFavoriteMutation(seedName, realSeedName)
            local mutFilterOn = tableHasAnyTrue(Config.FavoriteMutations)
            local allowByMutation = mutFilterOn and mutOk
            local allowBySeedItemName = seedItemOk
            local allowByName = nameOk
            local allowSeed = allowByName or allowByMutation or allowBySeedItemName
            local value = getSeedValue(realSeedName)
            if seedItemOk and seedItemMutation ~= nil then
                local has = false
                for _, m in ipairs(muts) do
                    if norm(m) == norm(seedItemMutation) then has = true break end
                end
                if not has then table.insert(muts, seedItemMutation) end
            end
            if Config.MailLogRawSeedData then
                scanLog("SEED RAW", "key=" .. tostring(seedName), compactDumpTable(seedEntry, 24))
            end
            if Config.MailLogSkipped or Config.MailLogAccepted then
                scanLog(string.format("SEED key=%s name=%s mutation/nameTag=%s amount=%s value=%d nameOk=%s mutOk=%s seedItemOk=%s allow=%s", tostring(seedName), tostring(realSeedName), joinArray(muts), tostring(amount), value, boolText(nameOk), boolText(mutOk), boolText(seedItemOk), boolText(allowSeed)))
            end
            if amount <= 0 then
                if Config.MailLogSkipped then scanLog("SKIP SEED", realSeedName, "reason=amount <= 0") end
            elseif not allowSeed then
                if Config.MailLogSkipped then
                    scanLog("SKIP SEED", realSeedName, "reason=name/mutation/seedItemName đều không match", "nameReason=" .. tostring(nameReason), "mutReason=" .. tostring(mutReason), "seedItemReason=" .. tostring(seedItemReason))
                end
            elseif value < Config.MailMinSeedPrice then
                if Config.MailLogSkipped then scanLog("SKIP SEED", realSeedName, "reason=value thấp hơn MailMinSeedPrice", value) end
            else
                local shown = realSeedName
                if #muts > 0 then
                    shown = shown .. " [" .. table.concat(muts, ",") .. "]"
                end
                local reason = allowByName and nameReason or (allowBySeedItemName and seedItemReason or mutReason)
                if Config.MailLogAccepted then scanLog("ADD SEED", shown, "amount=" .. tostring(amount), "value=" .. tostring(value), "reason=" .. tostring(reason)) end
                addCandidate(list, "Seeds", seedName, amount, value, shown .. " Seed", seedEntry)
            end
        end
    else
        scanLog("Bỏ scan seeds", "MailSeeds=" .. boolText(Config.MailSeeds), "inv.Seeds type=" .. type(inv.Seeds))
    end
    table.sort(list, function(a, b)
        if a.Value == b.Value then
            return a.DisplayName < b.DisplayName
        end
        return a.Value > b.Value
    end)
    scanLog("Scan xong", "candidates=" .. tostring(#list))
    return list, nil
end
local function buildBatch(candidates)
    local maxItems = Config.MailMaxItemsPerBatch
    local payload = {}
    local total = 0
    local preview = {}
    for _, item in ipairs(candidates) do
        if total >= maxItems then break end
        local count = math.min(item.Available, maxItems - total)
        if count > 0 then
            table.insert(payload, {
                Category = item.Category,
                ItemKey = item.ItemKey,
                Count = count,
            })
            total += count
            table.insert(preview, string.format("%sx %s [%s] value=%d", count, item.DisplayName, item.Category, item.Value))
        end
    end
    return payload, total, preview
end
local lastSend = 0
local function sendPayload(payload)
    if #payload <= 0 then
        return false, "Payload rỗng"
    end
    local elapsed = os.clock() - lastSend
    if elapsed < Config.MailSendDelaySec then
        task.wait(Config.MailSendDelaySec - elapsed)
    end
    lastSend = os.clock()
    if Config.MailDryRun then
        return true, "MailDryRun=true, không gửi thật"
    end
    local ok, result, message = pcall(function()
        return Networking.Mailbox.SendBatch:Fire(Target.UserId, payload, tostring(Config.MailNote or ""))
    end)
    if not ok then
        return false, "SendBatch pcall lỗi: " .. tostring(result)
    end
    if result == true then
        return true, tostring(message ~= "" and message or "Gift sent!")
    end
    return false, tostring(message ~= "" and message or "Could not send gift")
end
local function runOnce()
    local candidates, err = scanCandidates()
    if err then
        notify("AutoMail", err, 5)
        return false
    end
    if #candidates <= 0 then
        log("Không có item whitelist=true đạt filter để gửi")
        return false
    end
    local payload, total, preview = buildBatch(candidates)
    if total <= 0 then
        log("Không build được batch")
        return false
    end
    log("Batch chuẩn bị gửi:")
    for _, line in ipairs(preview) do
        log("  " .. line)
    end
    local ok, msg = sendPayload(payload)
    if ok then
        notify("AutoMail", string.format("Đã gửi %d item tới @%s", total, Target.Username), 4)
        log(msg)
        return true
    else
        notify("AutoMail", "Gửi lỗi: " .. tostring(msg), 6)
        return false
    end
end
local okVerify, verifyMsg = verifyRecipient()
if not okVerify then
    notify("AutoMail", verifyMsg, 8)
    getgenv().AutoMailToAlt_Running = false
    return
end
notify("AutoMail", verifyMsg, 5)
local ok, err = pcall(runOnce)
if not ok then
    warn("[AutoMail] runOnce error:", err)
    notify("AutoMail", "runOnce error: " .. tostring(err), 6)
end
getgenv().AutoMailToAlt_Running = false
notify("AutoMail", "Done", 3)
