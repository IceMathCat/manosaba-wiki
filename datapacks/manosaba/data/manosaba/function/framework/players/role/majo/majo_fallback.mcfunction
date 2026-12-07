
#random
execute store result score role:fallback majoFinalize run random value 1..100
#back 1 -50
execute if score role:fallback majoFinalize matches 1..50 run scoreboard players set @s majoProb 1
#/=4 -30
scoreboard players set const4 majoFinalize 4
execute if score role:fallback majoFinalize matches 51..80 run scoreboard players operation @s majoProb /= const3 majoFinalize
#/=3 -15
scoreboard players set const3 majoFinalize 3
execute if score role:fallback majoFinalize matches 81..95 run scoreboard players operation @s majoProb /= const3 majoFinalize
#/=2 -5
scoreboard players set const2 majoFinalize 2
execute if score role:fallback majoFinalize matches 96..100 run scoreboard players operation @s majoProb /= const2 majoFinalize
#score limit
scoreboard players set @a[scores={majoProb=..1}] majoProb 1
#reset
scoreboard players reset role:fallback majoFinalize