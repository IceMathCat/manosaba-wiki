
#mcd1 minus
execute if score @s mcd1d matches 0 if score @s mcd1 matches 1.. run return run function magic:api/cd/decrement/mcd1/mcd1_minus

#mcd1 runout
execute if score @s mcd1d matches 0 if score @s mcd1 matches 0 at @s run function magic:api/cd/decrement/mcd1/mcd1_ping

#mcd1d decrement
execute if score @s mcd1d matches 0.. run scoreboard players remove @s mcd1d 1

