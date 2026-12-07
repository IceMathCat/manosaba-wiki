execute if predicate {\
  "condition": "minecraft:entity_properties",\
  "entity": "this",\
  "predicate": {\
    "flags": {\
      "is_sneaking": true\
    }\
  }\
} at @s run function props_skadi:effection/common/rapier/rapier_hold_shift

execute if score @s rapierBackStepCD matches 1.. run scoreboard players remove @s rapierBackStepCD 1
tag @s add rapier_holding
execute if score @s rapierBackStepTimer matches 1.. run function props_skadi:effection/common/rapier/rapier_hold_charge