

##调查点(无任务仅选取物资点)
execute if score @s taskNum matches 1.. anchored eyes rotated as @n[limit=2,tag=eye_detect] positioned ^ ^ ^0.5 \
rotated as @n[limit=2,tag=eye_detect] positioned ^ ^ ^1 \
rotated as @n[limit=2,tag=eye_detect] positioned ^ ^ ^2 \
rotated as @n[limit=2,tag=eye_detect] positioned ^ ^ ^4 \
if entity @n[type=armor_stand,tag=eye_detect,distance=..4] \
if entity @n[type=armor_stand,scores={surveyenable=1},distance=..0.6] run return run tp @n[type=armor_stand,tag=eye_detect] ~ ~ ~

##物资点
execute unless score @s taskNum matches 1.. anchored eyes rotated as @n[limit=2,tag=eye_detect] positioned ^ ^ ^0.5 \
rotated as @n[limit=2,tag=eye_detect] positioned ^ ^ ^1 \
rotated as @n[limit=2,tag=eye_detect] positioned ^ ^ ^2 \
rotated as @n[limit=2,tag=eye_detect] positioned ^ ^ ^4 \
if entity @n[type=armor_stand,tag=eye_detect,distance=..4] \
if entity @n[type=armor_stand,scores={surveyenable=1},tag=supply,distance=..0.6] run return run tp @n[type=armor_stand,tag=eye_detect] ~ ~ ~

##武器
execute anchored eyes rotated as @n[limit=2,tag=eye_detect] positioned ^ ^ ^0.5 \
rotated as @n[limit=2,tag=eye_detect] positioned ^ ^ ^1 \
rotated as @n[limit=2,tag=eye_detect] positioned ^ ^ ^2 \
rotated as @n[limit=2,tag=eye_detect] positioned ^ ^ ^4 \
if entity @n[type=armor_stand,tag=eye_detect,distance=..4] \
as @n[type=item_display,tag=weapon_display,distance=..0.6] at @s run return run function manosaba:weapon/api/weapon_get with entity @s

##取物
execute anchored eyes rotated as @n[limit=2,tag=eye_detect] positioned ^ ^ ^0.5 \
rotated as @n[limit=2,tag=eye_detect] positioned ^ ^ ^1 \
rotated as @n[limit=2,tag=eye_detect] positioned ^ ^ ^2 \
rotated as @n[limit=2,tag=eye_detect] positioned ^ ^ ^4 \
if entity @n[type=armor_stand,tag=eye_detect,distance=..4] \
if entity @n[type=item,nbt=!{PickupDelay:32767s},nbt=!{Item:{components:{"minecraft:custom_data":{surveyable:1b}}}},distance=..0.6] run return run tp @n[type=item,nbt=!{PickupDelay:32767s},nbt=!{Item:{components:{"minecraft:custom_data":{surveyable:1b}}}},distance=..0.6] @p[tag=eye_detect]

##线索获取
execute anchored eyes rotated as @n[limit=2,tag=eye_detect] positioned ^ ^ ^0.5 \
rotated as @n[limit=2,tag=eye_detect] positioned ^ ^ ^1 \
rotated as @n[limit=2,tag=eye_detect] positioned ^ ^ ^2 \
rotated as @n[limit=2,tag=eye_detect] positioned ^ ^ ^4 \
if entity @n[type=armor_stand,tag=eye_detect,distance=..4] \
if entity @n[type=item,distance=..0.6,nbt={Item:{components:{"minecraft:custom_data":{surveyable:1b}}}}] run return run execute as @n[type=item,distance=..0.6,nbt={Item:{components:{"minecraft:custom_data":{surveyable:1b}}}}] at @s run function clues:api/common/common_get with entity @s
