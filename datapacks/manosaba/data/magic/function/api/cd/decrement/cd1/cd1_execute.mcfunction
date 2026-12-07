
#cd1 minus
execute if score @s cd1d matches 0 if score @s cd1 matches 1.. run return run function magic:api/cd/decrement/cd1/cd1_minus

#cd1 runout
execute if score @s cd1d matches 0 if score @s cd1 matches 0 at @s run function magic:api/cd/decrement/cd1/cd1_ping

#cd1d decrement
execute if score @s cd1d matches 0.. run scoreboard players remove @s cd1d 1

