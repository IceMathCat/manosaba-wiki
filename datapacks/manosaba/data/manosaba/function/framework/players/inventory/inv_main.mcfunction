##物品栏组件总检查

#temporary tag(+)
tag @s add inv_changed
#player num storage
execute store result storage player:data num int 1.0 run scoreboard players get @s num
#temporary calc.
#num cast to dz
execute store result score inv:dz num run scoreboard players get @s num
#dz -1
scoreboard players remove inv:dz num 1
#dz storage
execute store result storage player:data dz int 1.0 run scoreboard players get inv:dz num
#UUID storage
data modify storage player:data UUID set from entity @s UUID

##hotbar映射
function manosaba:framework/players/inventory/inv_hotbar/cast_inv with storage player:data

# ##clue映射
# function manosaba:framework/players/inventory/inv_clue/inv_clue_macro with storage player:data

##plugin映射
function manosaba:framework/players/inventory/inv_plugin/inv_plugin_macro with storage player:data

##slot_limit组件检测
execute as @s run function manosaba:framework/players/inventory/slot_limit/item_test

##尸体组件
#负值绝对值转化
execute as @a[tag=inv_changed,scores={EditCorpse=..-1}] at @s run function manosaba:framework/corpse/relic/relic_abs

#尸体编辑
execute if entity @s[scores={EditCorpse=1..}] at @s as @n[type=mannequin,tag=Corpse,distance=..2,scores={EditCorpse=1}] run function manosaba:framework/corpse/relic/relic_main with entity @s

#线索物品标记
execute at @s as @e[type=item,distance=..3.5] run function manosaba:framework/players/inventory/main_drops

# #score reset
# scoreboard players set inv:dz num 0
# #storage remove
# data remove storage player:data num
# data remove storage player:data dz
# data remove storage player:data name
#temporary tag(-)
tag @a remove inv_changed

#advance reset
advancement revoke @s only manosaba:inv_monitor