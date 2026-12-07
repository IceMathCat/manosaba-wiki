
#cd2 minus
execute if score @s cd2d matches 0 if score @s cd2 matches 1.. run return run function magic:api/cd/decrement/cd2/cd2_minus

#cd2 runout
execute if score @s cd2d matches 0 if score @s cd2 matches 0 at @s run function magic:api/cd/decrement/cd2/cd2_ping

#cd2d decrement
execute if score @s cd2d matches 0.. run scoreboard players remove @s cd2d 1

