Config = {}

-- الآيتم اللي هيتستخدم في التصليح
Config.RepairItem = 'repairkit'

-- مدة التصليح بالميلي ثانية
Config.RepairTime = 10000

-- مسافة ظهور العين على العربية
Config.TargetDistance = 2.5

-- لو true: هيصلح العربية كاملة
-- لو false: هيصلح الموتور فقط بنسبة محددة تحت
Config.FullRepair = true

-- يستخدم فقط لو Config.FullRepair = false
Config.EngineHealthAfterRepair = 700.0
Config.BodyHealthAfterRepair = 700.0

-- هل يستهلك عدة التصليح بعد النجاح؟
Config.RemoveItemOnSuccess = true

-- هل يمنع التصليح لو اللاعب داخل عربية؟
Config.BlockInsideVehicle = true

-- الأنيميشن
-- old_qb = الأنيميشن القديم المشهور في QBCore repairkit
-- scenario = أنيميشن ميكانيكي واقف من GTA
Config.Animation = {
    type = 'old_qb',
    dict = 'mini@repair',
    anim = 'fixing_a_ped',
    flag = 1,
    scenario = 'WORLD_HUMAN_VEHICLE_MECHANIC'
}

Config.Text = {
    targetLabel = 'تصليح المركبة',
    noItem = 'لازم يكون معاك عدة تصليح',
    inVehicle = 'انزل من العربية الأول',
    tooFar = 'أنت بعيد عن العربية',
    repairing = 'جاري تصليح المركبة...',
    repaired = 'تم تصليح المركبة بنجاح',
    cancelled = 'تم إلغاء التصليح',
    notVehicle = 'دي مش مركبة'
}
