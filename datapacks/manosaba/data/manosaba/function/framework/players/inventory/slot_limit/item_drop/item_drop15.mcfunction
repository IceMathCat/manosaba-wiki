##仅支持单人

##优化版
#drop
execute at @s run summon item ~ ~ ~ {Tags:[uninitialized],Item:{id:structure_void}}
item replace block 1029 43 999 container.0 from entity @s container.15
execute at @s run data modify entity @n[type=item,tag=uninitialized] Item set from block 1029 43 999 Items[0]
tag @n[type=item,tag=uninitialized] remove uninitialized
#callback


#审判庭出示线索组件
execute as @s if score manosaba:data judging matches 1 if score manosaba:data surveyT matches 0 if score manosaba:data isExecuting matches 0 if items entity @s player.cursor short_grass[custom_data={clue:1b}] run function clues:show_clue/show_clue {slot:15}

#barrier replace
item replace entity @s[tag=!show_clue] container.15 with minecraft:barrier[custom_name={text:"线索槽7",color:"#8be2ff"},custom_data={slotLimit:1b},!max_stack_size,item_model="light_blue_stained_glass_pane"]
#tag remove
tag @a remove show_clue
#finish
return 1

# #tag(+)
# tag @s add item_drop15
# #marker(+)
# execute as @a[tag=item_drop15] at @s positioned ~ ~100 ~ run summon armor_stand ~ ~ ~ {Tags:["drop15"],Marker:true}
# #container
# execute at @e[tag=drop15,limit=1] run setblock ~ ~ ~ barrel
# #replace
# execute at @e[tag=drop15,limit=1] run item replace block ~ ~ ~ container.0 from entity @a[tag=item_drop15,limit=1] container.15
# #destroy
# execute at @e[tag=drop15,limit=1] run setblock ~ ~ ~ air destroy
# #item data merge
# execute at @e[tag=drop15,limit=1] as @e[type=item,distance=..3] run data merge entity @s {PickupDelay:30}
# #teleport item
# execute at @e[tag=drop15,limit=1] run tp @e[type=item,distance=..3] @a[tag=item_drop15,limit=1]
# #callback
# execute as @a[tag=item_drop15] at @s if entity @e[distance=..0.5,type=item] run playsound manosaba:illegal ambient @s ~ ~ ~
# #barrier replace
# item replace entity @s container.15 with minecraft:barrier[custom_name={text:"线索槽7",color:"#8be2ff"},custom_data={slotLimit:1b},!max_stack_size,item_model="light_blue_stained_glass_pane"]
# #marker(-)
# kill @e[tag=drop15]
# #tag(-)
# tag @a remove item_drop15




