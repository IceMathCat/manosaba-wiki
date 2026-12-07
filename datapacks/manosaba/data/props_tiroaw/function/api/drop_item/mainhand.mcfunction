execute at @s run summon item ~ ~ ~ {Tags:[uninitialized,clues],Item:{id:structure_void},PickupDelay:200s}
item replace block 1029 43 999 container.0 from entity @s weapon.mainhand
execute at @s run data modify entity @n[type=item,tag=uninitialized] Item set from block 1029 43 999 Items[0]
tag @n[type=item,tag=uninitialized] remove uninitialized
item replace entity @s weapon.mainhand with air
