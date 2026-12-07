##仅支持单人

##优化版
#drop
execute at @s run summon item ~ ~ ~ {Tags:[uninitialized],Item:{id:structure_void}}
item replace block 1029 43 999 container.0 from entity @s container.24
execute at @s run data modify entity @n[type=item,tag=uninitialized] Item set from block 1029 43 999 Items[0]
tag @n[type=item,tag=uninitialized] remove uninitialized
#callback

#barrier replace
item replace entity @s container.24 with minecraft:barrier[custom_name=[{text:"遗体饰品3",color:"#39593B"}],custom_data={slotLimit:1b},!max_stack_size,item_model="black_stained_glass_pane"]
#finish
return 1

# #tag(+)
# tag @s add item_drop24
# #marker(+)
# execute as @a[tag=item_drop24] at @s positioned ~ ~100 ~ run summon armor_stand ~ ~ ~ {Tags:["drop24"],Marker:true}
# #container
# execute at @e[tag=drop24,limit=1] run setblock ~ ~ ~ barrel
# #replace
# execute at @e[tag=drop24,limit=1] run item replace block ~ ~ ~ container.0 from entity @a[tag=item_drop24,limit=1] container.24
# #destroy
# execute at @e[tag=drop24,limit=1] run setblock ~ ~ ~ air destroy
# #item data merge
# execute at @e[tag=drop24,limit=1] as @e[type=item,distance=..3] run data merge entity @s {PickupDelay:30}
# #teleport item
# execute at @e[tag=drop24,limit=1] run tp @e[type=item,distance=..3] @a[tag=item_drop24,limit=1]
# #callback
# execute as @a[tag=item_drop24] at @s if entity @e[distance=..0.5,type=item] run playsound manosaba:illegal ambient @s ~ ~ ~
# #barrier replace
# item replace entity @s container.24 with minecraft:barrier[custom_name=[{text:"遗体饰品3",color:"#39593B"}],custom_data={slotLimit:1b},!max_stack_size,item_model="black_stained_glass_pane"]
# #marker(-)
# kill @e[tag=drop24]
# #tag(-)
# tag @a remove item_drop24




