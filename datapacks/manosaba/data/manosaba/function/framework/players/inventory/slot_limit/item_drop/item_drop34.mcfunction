##仅支持单人

##优化版
#drop
execute at @s run summon item ~ ~ ~ {Tags:[uninitialized],Item:{id:structure_void}}
item replace block 1029 43 999 container.0 from entity @s container.34
execute at @s run data modify entity @n[type=item,tag=uninitialized] Item set from block 1029 43 999 Items[0]
tag @n[type=item,tag=uninitialized] remove uninitialized
#callback

#barrier replace
execute if score @s TalentSort matches 0 run return run item replace entity @s container.34 with minecraft:barrier[custom_name="无天赋",custom_data={slotLimit:1b},!max_stack_size,item_model="red_stained_glass_pane"]
#finish
execute store result storage talent:data num short 1 run scoreboard players get @s TalentSort
function talent:icon/type_get with storage talent:data

# #tag(+)
# tag @s add item_drop34
# #marker(+)
# execute as @a[tag=item_drop34] at @s positioned ~ ~100 ~ run summon armor_stand ~ ~ ~ {Tags:["drop34"],Marker:true}
# #container
# execute at @e[tag=drop34,limit=1] run setblock ~ ~ ~ barrel
# #replace
# execute at @e[tag=drop34,limit=1] run item replace block ~ ~ ~ container.0 from entity @a[tag=item_drop34,limit=1] container.34
# #destroy
# execute at @e[tag=drop34,limit=1] run setblock ~ ~ ~ air destroy
# #item data merge
# execute at @e[tag=drop34,limit=1] as @e[type=item,distance=..3] run data merge entity @s {PickupDelay:30}
# #teleport item
# execute at @e[tag=drop34,limit=1] run tp @e[type=item,distance=..3] @a[tag=item_drop34,limit=1]
# #callback
# execute as @a[tag=item_drop34] at @s if entity @e[distance=..0.5,type=item] run playsound manosaba:illegal ambient @s ~ ~ ~
# #barrier replace
# item replace entity @s container.34 with minecraft:barrier[custom_name="",custom_data={slotLimit:1b},!max_stack_size,item_model="red_stained_glass_pane"]
# #marker(-)
# kill @e[tag=drop34]
# #tag(-)
# tag @a remove item_drop34
