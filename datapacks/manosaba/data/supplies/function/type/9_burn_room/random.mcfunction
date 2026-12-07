
##随机选取
execute store result score @s supply_level run random value 1..100
execute if entity @s[scores={supply_level=1..60}] run scoreboard players operation @s supply_level += #supplies:frame supply_level
execute if entity @s[scores={supply_level=1..60}] run execute store result storage supplies:data item_num int 1 run random value 0..8
execute if entity @s[scores={supply_level=61..90}] run execute store result storage supplies:data item_num int 1 run random value 9..17
execute if entity @s[scores={supply_level=91..99}] run execute store result storage supplies:data item_num int 1 run random value 18..25
execute if entity @s[scores={supply_level=100}] run execute store result storage supplies:data item_num int 1 run random value 1..26
##位置记录
scoreboard players set @s posZ 1008
execute store result storage supplies:data posZ int 1 run scoreboard players get @s posZ



##生成指令
#/summon minecraft:armor_stand ~ ~ ~ {Marker:true,Tags:[supply,burn_room],Invisible:true,attributes:[{id:scale,base:0.1}]}