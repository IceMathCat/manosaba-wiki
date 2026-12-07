##仅支持单人

##优化版
#drop
execute at @s run summon item ~ ~ ~ {Tags:[uninitialized],Item:{id:structure_void}}
item replace block 1029 43 999 container.0 from entity @s container.5
execute at @s run data modify entity @n[type=item,tag=uninitialized] Item set from block 1029 43 999 Items[0]
tag @n[type=item,tag=uninitialized] remove uninitialized
#callback

#barrier replace
execute if score manosaba:data canSkip matches 0 run function manosaba:interactive_props/regive/map
execute if score manosaba:data canSkip matches 1 if entity @s[scores={skip_vote=0}] run function manosaba:interactive_props/regive/skip
execute if score manosaba:data canSkip matches 1 if entity @s[scores={skip_vote=1}] run function manosaba:interactive_props/regive/unskip
#finish
return 1

# #tag(+)
# tag @s add item_drop5
# #marker(+)
# execute as @a[tag=item_drop5] at @s positioned ~ ~100 ~ run summon armor_stand ~ ~ ~ {Tags:["drop5"],Marker:true}
# #container
# execute at @e[tag=drop5,limit=1] run setblock ~ ~ ~ barrel
# #replace
# execute at @e[tag=drop5,limit=1] run item replace block ~ ~ ~ container.0 from entity @a[tag=item_drop5,limit=1] container.5
# #destroy
# execute at @e[tag=drop5,limit=1] run setblock ~ ~ ~ air destroy
# #item data merge
# execute at @e[tag=drop5,limit=1] as @e[type=item,distance=..3] run data merge entity @s {PickupDelay:30}
# #teleport item
# execute at @e[tag=drop5,limit=1] run tp @e[type=item,distance=..3] @a[tag=item_drop5,limit=1]
# #callback
# execute as @a[tag=item_drop5] at @s if entity @e[distance=..0.5,type=item] run playsound manosaba:illegal ambient @s ~ ~ ~
# #barrier replace
# execute if score manosaba:data canSkip matches 0 run function manosaba:interactive_props/regive/map
# execute if score manosaba:data canSkip matches 1 if entity @s[scores={skip_vote=0}] run function manosaba:interactive_props/regive/skip
# execute if score manosaba:data canSkip matches 1 if entity @s[scores={skip_vote=1}] run function manosaba:interactive_props/regive/unskip
# #marker(-)
# kill @e[tag=drop5]
# #tag(-)
# tag @a remove item_drop5



