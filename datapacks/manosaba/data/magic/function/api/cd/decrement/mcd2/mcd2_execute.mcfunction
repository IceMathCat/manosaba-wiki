
#mcd2 minus
execute if score @s mcd2d matches 0 if score @s mcd2 matches 1.. run return run function magic:api/cd/decrement/mcd2/mcd2_minus

#mcd2 runout
execute if score @s mcd2d matches 0 if score @s mcd2 matches 0 at @s run function magic:api/cd/decrement/mcd2/mcd2_ping

#mcd2d decrement
execute if score @s mcd2d matches 0.. run scoreboard players remove @s mcd2d 1

