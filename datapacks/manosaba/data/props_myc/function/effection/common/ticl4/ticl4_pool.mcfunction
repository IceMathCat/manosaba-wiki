##自调用组件

execute as @e[type=area_effect_cloud,tag=ticl4_pool,scores={ticl4SusT=1..}] at @s run function props_myc:effection/common/ticl4/ticl4_pool_effect

#minus
scoreboard players remove @e[type=area_effect_cloud,tag=ticl4_pool,scores={ticl4SusT=1..}] ticl4SusT 1

#zdy
execute if entity @e[type=area_effect_cloud,tag=ticl4_pool,scores={ticl4SusT=1..}] run schedule function props_myc:effection/common/ticl4/ticl4_pool 1s