# elite-npc-lockpick

السيارات المدنية/NPC تكون أبوابها مفتوحة، لكن المحرك لا يعمل عند الجلوس في مقعد السائق إلا باستخدام lockpick.

## التركيب

ضع الفولدر داخل resources ثم أضف في server.cfg:

```cfg
ensure elite-npc-lockpick
```

يفضل بعد:

```cfg
ensure qb-core
ensure qb-inventory
ensure qb-vehiclekeys
```

## الإعداد

من `config.lua`:

```lua
Config.LockpickItem = 'lockpick'
Config.SuccessChance = 65
Config.RemoveOnFail = true
Config.RemoveOnSuccess = false
```

## ملاحظات

- السكربت يفحص جدول `player_vehicles` حتى لا يطبق النظام على سيارات اللاعبين المملوكة.
- لو اللاعب دخل سيارة NPC، المحرك يطفي ويمنع القيادة.
- اللاعب يستخدم item `lockpick` من الانفنتوري لتشغيل المحرك.
