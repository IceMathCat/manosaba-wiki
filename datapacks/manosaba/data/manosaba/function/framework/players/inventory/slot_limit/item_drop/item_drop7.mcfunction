##仅支持单人

##优化版
#drop
execute at @s run summon item ~ ~ ~ {Tags:[uninitialized],Item:{id:structure_void}}
item replace block 1029 43 999 container.0 from entity @s container.7
execute at @s run data modify entity @n[type=item,tag=uninitialized] Item set from block 1029 43 999 Items[0]
tag @n[type=item,tag=uninitialized] remove uninitialized
#callback

#barrier replace
execute if entity @s[scores={MagicSort=0}] run item replace entity @s container.7 with minecraft:barrier[custom_name={text:"",color:"#4be2ff"},custom_data={slotLimit:1b},!max_stack_size,item_model="slot:hotbar"]
#barrier replace
function manosaba:framework/players/magic/magic_b_regive
#cursor clear
execute if items entity @s player.cursor coal[item_model="magics:magicb_unlock"] run item replace entity @s player.cursor with air
#finish
return 1


# #tag(+)
# tag @s add item_drop7
# #marker(+)
# execute as @a[tag=item_drop7] at @s positioned ~ ~100 ~ run summon armor_stand ~ ~ ~ {Tags:["drop7"],Marker:true}
# #container
# execute at @e[tag=drop7,limit=1] run setblock ~ ~ ~ barrel
# #replace
# execute at @e[tag=drop7,limit=1] run item replace block ~ ~ ~ container.0 from entity @a[tag=item_drop7,limit=1] container.7
# #destroy
# execute at @e[tag=drop7,limit=1] run setblock ~ ~ ~ air destroy
# #item data merge
# execute at @e[tag=drop7,limit=1] as @e[type=item,distance=..3] run data merge entity @s {PickupDelay:30}
# #teleport item
# execute at @e[tag=drop7,limit=1] run tp @e[type=item,distance=..3] @a[tag=item_drop7,limit=1]
# #callback
# execute as @a[tag=item_drop7] at @s if entity @e[distance=..0.5,type=item] run playsound manosaba:illegal ambient @s ~ ~ ~
# #barrier replace
# function manosaba:framework/players/magic/magic_props_regive
# #cursor clear
# execute as @a[tag=slot_testing] if items entity @s player.cursor coal[item_model="magics:magicb_unlock"] run item replace entity @s player.cursor with air
# #marker(-)
# kill @e[tag=drop7]
# #tag(-)
# tag @a remove item_drop7



