#creative fail
execute if entity @s[gamemode=creative] run return fail
#tag(+)
tag @s add slot_testing

#inv test
#0-3 free
#4 -狼刀 & 发言道具
#魔女
execute as @a[tag=slot_testing,tag=!forbid_hotbar] if score @s role matches 3 unless items entity @s container.4 barrier[custom_data~{slotLimit:1b}] unless items entity @s container.4 breeze_rod[item_model="manosaba:ceremonial_sword"] unless items entity @s container.4 coal[item_model="manosaba:speech"] unless items entity @s container.4 coal[item_model="manosaba:interrupt"] unless items entity @s container.4 breeze_rod[custom_data~{noDrop:1b},item_model="manosaba:ceremonial_deactived"] at @s run function manosaba:framework/players/inventory/slot_limit/item_drop/item_drop4
#other
execute as @a[tag=slot_testing,tag=!forbid_hotbar] unless score @s role matches 3 unless items entity @s container.4 coal[item_model="manosaba:speech"] unless items entity @s container.4 coal[item_model="manosaba:interrupt"] unless items entity @s container.4 breeze_rod[custom_data~{noDrop:1b},item_model="manosaba:ceremonial_deactived"] at @s run function manosaba:framework/players/inventory/slot_limit/item_drop/item_drop4
#5 -地图器 & 跳过投票器
execute as @a[tag=slot_testing,tag=!forbid_hotbar] unless items entity @s container.5 barrier[custom_data~{slotLimit:1b}] unless items entity @s container.5 iron_ingot[custom_data~{noDrop:1b,map:1b}] unless items entity @s container.5 iron_ingot[item_model="minecraft:bell",custom_data~{noDrop:1b}] at @s run function manosaba:framework/players/inventory/slot_limit/item_drop/item_drop5
#6 -magica
execute as @a[tag=slot_testing,tag=!forbid_hotbar] unless items entity @s container.6 barrier[custom_data~{slotLimit:1b}] unless items entity @s container.6 coal[custom_data~{noDrop:1b}] at @s run function manosaba:framework/players/inventory/slot_limit/item_drop/item_drop6
execute as @a[tag=slot_testing,tag=!forbid_hotbar] if items entity @s container.6 coal[item_model="manosaba:magnify"] at @s run function manosaba:framework/players/inventory/slot_limit/item_drop/item_drop6
#7 -magicb
execute as @a[tag=slot_testing,tag=!forbid_hotbar] unless items entity @s container.7 barrier[custom_data~{slotLimit:1b}] unless items entity @s container.7 coal[custom_data~{noDrop:1b}] unless items entity @s container.7 coal[item_model="magics:magicb_unlock"] at @s run function manosaba:framework/players/inventory/slot_limit/item_drop/item_drop7
execute as @a[tag=slot_testing,tag=!forbid_hotbar] if items entity @s container.7 coal[item_model="manosaba:magnify"] at @s run function manosaba:framework/players/inventory/slot_limit/item_drop/item_drop7
#8 -放大镜 
execute as @a[tag=slot_testing,tag=!forbid_hotbar] unless items entity @s container.8 coal[item_model="manosaba:magnify"] at @s run function manosaba:framework/players/inventory/slot_limit/item_drop/item_drop8
#9 -线索1
execute as @a[tag=slot_testing] unless items entity @s container.9 barrier[custom_data~{slotLimit:1b}] unless items entity @s container.9 short_grass[custom_data~{clue:1b}] at @s run function manosaba:framework/players/inventory/slot_limit/item_drop/item_drop9
#10 -线索2
execute as @a[tag=slot_testing] unless items entity @s container.10 barrier[custom_data~{slotLimit:1b}] unless items entity @s container.10 short_grass[custom_data~{clue:1b}] at @s run function manosaba:framework/players/inventory/slot_limit/item_drop/item_drop10
#11 -线索3
execute as @a[tag=slot_testing] unless items entity @s container.11 barrier[custom_data~{slotLimit:1b}] unless items entity @s container.11 short_grass[custom_data~{clue:1b}] at @s run function manosaba:framework/players/inventory/slot_limit/item_drop/item_drop11
#12 -线索4
execute as @a[tag=slot_testing] unless items entity @s container.12 barrier[custom_data~{slotLimit:1b}] unless items entity @s container.12 short_grass[custom_data~{clue:1b}] at @s run function manosaba:framework/players/inventory/slot_limit/item_drop/item_drop12
#13 -线索5
execute as @a[tag=slot_testing] unless items entity @s container.13 barrier[custom_data~{slotLimit:1b}] unless items entity @s container.13 short_grass[custom_data~{clue:1b}] at @s run function manosaba:framework/players/inventory/slot_limit/item_drop/item_drop13
#14 -线索6
execute as @a[tag=slot_testing] unless items entity @s container.14 barrier[custom_data~{slotLimit:1b}] unless items entity @s container.14 short_grass[custom_data~{clue:1b}] at @s run function manosaba:framework/players/inventory/slot_limit/item_drop/item_drop14
#15 -线索7
execute as @a[tag=slot_testing] unless items entity @s container.15 barrier[custom_data~{slotLimit:1b}] unless items entity @s container.15 short_grass[custom_data~{clue:1b}] at @s run function manosaba:framework/players/inventory/slot_limit/item_drop/item_drop15
#16 -线索8
execute as @a[tag=slot_testing] unless items entity @s container.16 barrier[custom_data~{slotLimit:1b}] unless items entity @s container.16 short_grass[custom_data~{clue:1b}] at @s run function manosaba:framework/players/inventory/slot_limit/item_drop/item_drop16
#17 -线索9
execute as @a[tag=slot_testing] unless items entity @s container.17 barrier[custom_data~{slotLimit:1b}] unless items entity @s container.17 short_grass[custom_data~{clue:1b}] at @s run function manosaba:framework/players/inventory/slot_limit/item_drop/item_drop17
#18 -尸体1
execute as @a[tag=slot_testing,scores={EditCorpse=0}] unless items entity @s container.18 barrier[custom_data~{slotLimit:1b}] at @s run function manosaba:framework/players/inventory/slot_limit/item_drop/item_drop18
#19 -尸体2
execute as @a[tag=slot_testing,scores={EditCorpse=0}] unless items entity @s container.19 barrier[custom_data~{slotLimit:1b}] at @s run function manosaba:framework/players/inventory/slot_limit/item_drop/item_drop19
#20 -尸体3
execute as @a[tag=slot_testing,scores={EditCorpse=0}] unless items entity @s container.20 barrier[custom_data~{slotLimit:1b}] at @s run function manosaba:framework/players/inventory/slot_limit/item_drop/item_drop20
#21 -尸体4
execute as @a[tag=slot_testing,scores={EditCorpse=0}] unless items entity @s container.21 barrier[custom_data~{slotLimit:1b}] at @s run function manosaba:framework/players/inventory/slot_limit/item_drop/item_drop21
#22 -尸体5
execute as @a[tag=slot_testing,scores={EditCorpse=0}] unless items entity @s container.22 barrier[custom_data~{slotLimit:1b}] at @s run function manosaba:framework/players/inventory/slot_limit/item_drop/item_drop22
#23 -尸体6
execute as @a[tag=slot_testing,scores={EditCorpse=0}] unless items entity @s container.23 barrier[custom_data~{slotLimit:1b}] at @s run function manosaba:framework/players/inventory/slot_limit/item_drop/item_drop23
#24 -尸体7
execute as @a[tag=slot_testing,scores={EditCorpse=0}] unless items entity @s container.24 barrier[custom_data~{slotLimit:1b}] at @s run function manosaba:framework/players/inventory/slot_limit/item_drop/item_drop24
#25 -尸体8
execute as @a[tag=slot_testing,scores={EditCorpse=0}] unless items entity @s container.25 barrier[custom_data~{slotLimit:1b}] at @s run function manosaba:framework/players/inventory/slot_limit/item_drop/item_drop25
#26 -尸体信息
execute as @a[tag=slot_testing,scores={EditCorpse=0}] unless items entity @s container.26 barrier[custom_data~{slotLimit:1b}] at @s run function manosaba:framework/players/inventory/slot_limit/item_drop/item_drop26
#27 -绿插件
execute as @a[tag=slot_testing] unless items entity @s container.27 barrier[custom_data~{slotLimit:1b}] unless items entity @s container.27 popped_chorus_fruit[custom_data~{plugin:green}] at @s run function manosaba:framework/players/inventory/slot_limit/item_drop/item_drop27
#28 -橙插件
execute as @a[tag=slot_testing] unless items entity @s container.28 barrier[custom_data~{slotLimit:1b}] unless items entity @s container.28 popped_chorus_fruit[custom_data~{plugin:orange}] at @s run function manosaba:framework/players/inventory/slot_limit/item_drop/item_drop28
#29 -粉插件
execute as @a[tag=slot_testing] unless items entity @s container.29 barrier[custom_data~{slotLimit:1b}] unless items entity @s container.29 popped_chorus_fruit[custom_data~{plugin:pink}] at @s run function manosaba:framework/players/inventory/slot_limit/item_drop/item_drop29
#30 -黄插件
execute as @a[tag=slot_testing] unless items entity @s container.30 barrier[custom_data~{slotLimit:1b}] unless items entity @s container.30 popped_chorus_fruit[custom_data~{plugin:yellow}] at @s run function manosaba:framework/players/inventory/slot_limit/item_drop/item_drop30
#31 -钥匙槽
execute as @a[tag=slot_testing] unless items entity @s container.31 barrier[custom_data~{slotLimit:1b}] unless items entity @s container.31 trial_key at @s run function manosaba:framework/players/inventory/slot_limit/item_drop/item_drop31
#32 -钥匙槽
execute as @a[tag=slot_testing] unless items entity @s container.32 barrier[custom_data~{slotLimit:1b}] unless items entity @s container.32 trial_key at @s run function manosaba:framework/players/inventory/slot_limit/item_drop/item_drop32
#33
execute as @a[tag=slot_testing] unless items entity @s container.33 barrier[custom_data~{slotLimit:1b}] at @s run function manosaba:framework/players/inventory/slot_limit/item_drop/item_drop33
#34
execute as @a[tag=slot_testing] unless items entity @s container.34 barrier[custom_data~{slotLimit:1b}] at @s run function manosaba:framework/players/inventory/slot_limit/item_drop/item_drop34
#35 -音量调钮
execute as @a[tag=slot_testing] unless items entity @s container.35 iron_ingot[custom_data~{noDrop:1b,volume:1b}] at @s run function manosaba:framework/players/inventory/slot_limit/item_drop/item_drop35


#replace hotbar
execute as @a[tag=slot_testing] if items entity @s hotbar.0 barrier[custom_data~{slotLimit:1b}] run item replace entity @s hotbar.0 with air
execute as @a[tag=slot_testing] if items entity @s hotbar.1 barrier[custom_data~{slotLimit:1b}] run item replace entity @s hotbar.1 with air
execute as @a[tag=slot_testing] if items entity @s hotbar.2 barrier[custom_data~{slotLimit:1b}] run item replace entity @s hotbar.2 with air
execute as @a[tag=slot_testing] if items entity @s hotbar.3 barrier[custom_data~{slotLimit:1b}] run item replace entity @s hotbar.3 with air
execute as @a[tag=slot_testing] if items entity @s hotbar.0 coal[custom_data~{noDrop:1b}] run item replace entity @s hotbar.0 with air
execute as @a[tag=slot_testing] if items entity @s hotbar.1 coal[custom_data~{noDrop:1b}] run item replace entity @s hotbar.1 with air
execute as @a[tag=slot_testing] if items entity @s hotbar.2 coal[custom_data~{noDrop:1b}] run item replace entity @s hotbar.2 with air
execute as @a[tag=slot_testing] if items entity @s hotbar.3 coal[custom_data~{noDrop:1b}] run item replace entity @s hotbar.3 with air
execute as @a[tag=slot_testing] if items entity @s hotbar.0 coal[item_model="magics:magicb_unlock"] run item replace entity @s hotbar.0 with air
execute as @a[tag=slot_testing] if items entity @s hotbar.1 coal[item_model="magics:magicb_unlock"] run item replace entity @s hotbar.1 with air
execute as @a[tag=slot_testing] if items entity @s hotbar.2 coal[item_model="magics:magicb_unlock"] run item replace entity @s hotbar.2 with air
execute as @a[tag=slot_testing] if items entity @s hotbar.3 coal[item_model="magics:magicb_unlock"] run item replace entity @s hotbar.3 with air
execute as @a[tag=slot_testing] if items entity @s hotbar.0 breeze_rod[custom_data~{noDrop:1b}] run item replace entity @s hotbar.0 with air
execute as @a[tag=slot_testing] if items entity @s hotbar.1 breeze_rod[custom_data~{noDrop:1b}] run item replace entity @s hotbar.1 with air
execute as @a[tag=slot_testing] if items entity @s hotbar.2 breeze_rod[custom_data~{noDrop:1b}] run item replace entity @s hotbar.2 with air
execute as @a[tag=slot_testing] if items entity @s hotbar.3 breeze_rod[custom_data~{noDrop:1b}] run item replace entity @s hotbar.3 with air
#replace cursor
execute as @a[tag=slot_testing] if items entity @s player.cursor barrier[custom_data~{slotLimit:1b}] run item replace entity @s player.cursor with air
execute as @a[tag=slot_testing] if items entity @s player.cursor coal[custom_data~{noDrop:1b}] run item replace entity @s player.cursor with air
execute as @a[tag=slot_testing] if items entity @s player.cursor breeze_rod[custom_data~{noDrop:1b}] run item replace entity @s player.cursor with air
#replace offhand
execute as @a[tag=slot_testing] if items entity @s weapon.offhand barrier[custom_data~{slotLimit:1b}] run item replace entity @s weapon.offhand with air
execute as @a[tag=slot_testing] if items entity @s weapon.offhand coal[custom_data~{noDrop:1b}] run item replace entity @s weapon.offhand with air
execute as @a[tag=slot_testing] if items entity @s weapon.offhand iron_ingot[custom_data~{noDrop:1b}] run item replace entity @s weapon.offhand with air

#item kill
execute at @a[tag=slot_testing] if entity @e[type=item,distance=..1.5] run function manosaba:framework/players/inventory/slot_limit/item_kill

#tag(-)
kill @e[type=item,nbt={Item:{id:"minecraft:structure_void"}}]
tag @s remove slot_testing