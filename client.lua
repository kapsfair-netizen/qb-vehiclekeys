local QBCore = exports['qb-core']:GetCoreObject()
local repairing = false

local function Notify(msg, msgType)
    QBCore.Functions.Notify(msg, msgType or 'primary')
end

local function IsValidVehicle(entity)
    return entity and entity ~= 0 and DoesEntityExist(entity) and IsEntityAVehicle(entity)
end

local function LoadAnimDict(dict)
    if not dict or dict == '' then return end
    RequestAnimDict(dict)
    while not HasAnimDictLoaded(dict) do
        Wait(10)
    end
end

local function StartRepairAnimation(ped)
    local animConfig = Config.Animation or {}

    if animConfig.type == 'scenario' then
        TaskStartScenarioInPlace(ped, animConfig.scenario or 'WORLD_HUMAN_VEHICLE_MECHANIC', 0, true)
        return
    end

    -- الأنيميشن القديم المشهور بتاع repairkit في QBCore
    local dict = animConfig.dict or 'mini@repair'
    local anim = animConfig.anim or 'fixing_a_ped'
    LoadAnimDict(dict)
    TaskPlayAnim(ped, dict, anim, 8.0, -8.0, -1, animConfig.flag or 1, 0, false, false, false)
end

local function RepairVehicle(vehicle)
    if Config.FullRepair then
        SetVehicleFixed(vehicle)
        SetVehicleDeformationFixed(vehicle)
        SetVehicleUndriveable(vehicle, false)
        SetVehicleEngineOn(vehicle, true, true, false)
        SetVehicleEngineHealth(vehicle, 1000.0)
        SetVehicleBodyHealth(vehicle, 1000.0)
        SetVehiclePetrolTankHealth(vehicle, 1000.0)
        return
    end

    SetVehicleUndriveable(vehicle, false)
    SetVehicleEngineOn(vehicle, true, true, false)
    SetVehicleEngineHealth(vehicle, Config.EngineHealthAfterRepair or 700.0)
    SetVehicleBodyHealth(vehicle, Config.BodyHealthAfterRepair or 700.0)
end

RegisterNetEvent('elite-vehicle-repair:client:repairVehicle', function(vehicle)
    if repairing then return end

    local ped = PlayerPedId()

    if Config.BlockInsideVehicle and IsPedInAnyVehicle(ped, false) then
        Notify(Config.Text.inVehicle, 'error')
        return
    end

    if not IsValidVehicle(vehicle) then
        Notify(Config.Text.notVehicle, 'error')
        return
    end

    local pedCoords = GetEntityCoords(ped)
    local vehCoords = GetEntityCoords(vehicle)
    local dist = #(pedCoords - vehCoords)

    if dist > (Config.TargetDistance + 1.0) then
        Notify(Config.Text.tooFar, 'error')
        return
    end

    QBCore.Functions.TriggerCallback('elite-vehicle-repair:server:hasItem', function(hasItem)
        if not hasItem then
            Notify(Config.Text.noItem, 'error')
            return
        end

        repairing = true
        SetVehicleDoorOpen(vehicle, 4, false, false) -- افتح الكبوت
        StartRepairAnimation(ped)

        QBCore.Functions.Progressbar('elite_vehicle_repair', Config.Text.repairing, Config.RepairTime, false, true, {
            disableMovement = true,
            disableCarMovement = true,
            disableMouse = false,
            disableCombat = true,
        }, {}, {}, {}, function() -- Done
            ClearPedTasksImmediately(ped)

            if not IsValidVehicle(vehicle) then
                repairing = false
                Notify(Config.Text.notVehicle, 'error')
                return
            end

            QBCore.Functions.TriggerCallback('elite-vehicle-repair:server:consumeItem', function(success)
                if not success then
                    repairing = false
                    Notify(Config.Text.noItem, 'error')
                    return
                end

                RepairVehicle(vehicle)
                SetVehicleDoorShut(vehicle, 4, false)
                repairing = false
                Notify(Config.Text.repaired, 'success')
            end)
        end, function() -- Cancel
            ClearPedTasksImmediately(ped)
            if IsValidVehicle(vehicle) then
                SetVehicleDoorShut(vehicle, 4, false)
            end
            repairing = false
            Notify(Config.Text.cancelled, 'error')
        end)
    end)
end)

CreateThread(function()
    while GetResourceState('qb-target') ~= 'started' do
        Wait(1000)
    end

    exports['qb-target']:AddGlobalVehicle({
        options = {
            {
                icon = 'fas fa-tools',
                label = Config.Text.targetLabel,
                action = function(entity)
                    TriggerEvent('elite-vehicle-repair:client:repairVehicle', entity)
                end,
                canInteract = function(entity, distance, data)
                    if repairing then return false end
                    if not IsValidVehicle(entity) then return false end
                    if Config.BlockInsideVehicle and IsPedInAnyVehicle(PlayerPedId(), false) then return false end
                    return distance <= Config.TargetDistance
                end
            }
        },
        distance = Config.TargetDistance
    })

    print('[elite-vehicle-repair] qb-target vehicle repair option loaded')
end)
