
#cd3 minus
execute if score @s cd3d matches 0 if score @s cd3 matches 1.. run return run function magic:api/cd/decrement/cd3/cd3_minus

#cd3 runout
execute if score @s cd3d matches 0 if score @s cd3 matches 0 at @s run function magic:api/cd/decrement/cd3/cd3_ping

#cd3d decrement
execute if score @s cd3d matches 0.. run scoreboard players remove @s cd3d 1

