##as & with entity weapon_display -> @p[tag=eye_detect]

##legal checks

#item get
data modify storage weapon:data get.item set from entity @s item

#id get
data modify storage weapon:data get.id set from entity @s item.id

#components get
data modify storage weapon:data get.components set from entity @s item.components

#storage item name
data modify storage weapon:data get.custom_name set from storage weapon:data get.item.components."minecraft:custom_name".text
#storage item name_color
data modify storage weapon:data get.color set from storage weapon:data get.item.components."minecraft:custom_name".color

#check role
execute as @p[tag=eye_detect] if score @s role matches 1 if score @s witchProg matches 0..40 run return run function manosaba:weapon/api/fail_repos/role1 with storage weapon:data get
execute as @p[tag=eye_detect] if score @s role matches 1 if score @s witchProg matches 41..60 run return run function manosaba:weapon/api/fail_repos/role2 with storage weapon:data get
execute as @p[tag=eye_detect] if score @s role matches 1 if score @s witchProg matches 61..79 run return run function manosaba:weapon/api/fail_repos/role3 with storage weapon:data get

#first tip
execute as @p[tag=eye_detect] if score @s isTipWeapon matches 0 run function manosaba:cue/tips/weapon

#check someone nearby
execute as @p[tag=eye_detect] if score @s role matches 1 if entity @a[scores={ready=1,dead=0},distance=..10,tag=!eye_detect] run return run function manosaba:weapon/api/fail_repos/someone_nearby
execute as @p[tag=eye_detect] if score @s role matches 2..3 if entity @a[scores={ready=1,dead=0,role=1},distance=..10] run return run function manosaba:weapon/api/fail_repos/someone_nearby
execute as @p[tag=eye_detect] if score @s role matches 2..3 if entity @a[scores={ready=1,dead=0,role=4},distance=..10] run return run function manosaba:weapon/api/fail_repos/someone_nearby
execute as @p[tag=eye_detect] if score @s role matches 4 if entity @a[scores={ready=1,dead=0},distance=..10,tag=!eye_detect] run return run function manosaba:weapon/api/fail_repos/someone_nearby

#check inv -multi
execute as @p[tag=eye_detect] if predicate manosaba:carried_weapon run return run function manosaba:weapon/api/fail_repos/multi

#check inv -full
execute as @p[tag=eye_detect] if items entity @s hotbar.0 * if items entity @s hotbar.1 * if items entity @s hotbar.2 * if items entity @s hotbar.3 * run return run function manosaba:weapon/api/fail_repos/full

#uuid get
data modify storage weapon:data get.UUID set from entity @p[tag=eye_detect] UUID

#num get
execute store result storage weapon:data get.num int 1.0 run scoreboard players get @p[tag=eye_detect] num

#time get
execute store result storage weapon:data get.day int 1.00 run scoreboard players get manosaba:data day
execute store result storage weapon:data get.taskC int 1.00 run scoreboard players get manosaba:data taskC
execute store result storage weapon:data get.taskT int 1.00 run scoreboard players get manosaba:data taskT

#if this dropped -> get directly
execute if entity @s[tag=dropped] as @p[tag=eye_detect] at @s positioned ~ ~0.2 ~ run function manosaba:weapon/api/weapon_summon with storage weapon:data get
execute if entity @s[tag=dropped] run return run kill @s

#cost get
execute store result storage weapon:data get.cost int 1.0 run data get entity @s data.cost
#check cost
execute as @p[tag=eye_detect] run function manosaba:weapon/api/cost_operation with storage weapon:data get
execute as @p[tag=eye_detect,tag=weaponCost_failed] run function manosaba:weapon/api/fail_repos/cost with storage weapon:data get
execute as @p[tag=eye_detect,tag=weaponCost_failed] run return run tag @s remove weaponCost_failed

#player get weapon
execute as @p[tag=eye_detect] at @s positioned ~ ~0.2 ~ run function manosaba:weapon/api/weapon_summon with storage weapon:data get

#playsound
execute as @p[tag=eye_detect] at @s run playsound entity.item.pickup

#kill entity
kill @s

#storage clear
data remove storage weapon:data get