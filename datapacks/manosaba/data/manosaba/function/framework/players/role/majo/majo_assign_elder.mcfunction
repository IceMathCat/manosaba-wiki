#reset
scoreboard players reset role:finalize7 majoFinalize
scoreboard players reset role:finalize6 majoFinalize
scoreboard players reset role:finalize5 majoFinalize
scoreboard players reset role:finalize4 majoFinalize
scoreboard players reset role:finalize3 majoFinalize
scoreboard players reset role:finalize2 majoFinalize
scoreboard players reset role:finalize majoFinalize

##lv7
#random
execute store result score role:finalize7 majoFinalize run random value 1..100
#test
execute if entity @a[scores={ready=1,majoProb=7}] if score role:finalize7 majoFinalize matches 1..90 run scoreboard players set @r[scores={majoProb=7}] role 3
#success -> return
execute if entity @a[scores={ready=1,role=3}] run return 0

##lv6
#random
execute store result score role:finalize6 majoFinalize run random value 1..100
#test
execute if entity @a[scores={ready=1,majoProb=6}] if score role:finalize6 majoFinalize matches 1..80 run scoreboard players set @r[scores={majoProb=6}] role 3
#success -> return
execute if entity @a[scores={ready=1,role=3}] run return 0

##lv5
#random
execute store result score role:finalize5 majoFinalize run random value 1..100
#test
execute if entity @a[scores={ready=1,majoProb=5}] if score role:finalize5 majoFinalize matches 1..75 run scoreboard players set @r[scores={majoProb=5}] role 3
#success -> return
execute if entity @a[scores={ready=1,role=3}] run return 0

##lv4
#random
execute store result score role:finalize4 majoFinalize run random value 1..100
#test
execute if entity @a[scores={ready=1,majoProb=4}] if score role:finalize4 majoFinalize matches 1..55 run scoreboard players set @r[scores={majoProb=4}] role 3
#success -> return
execute if entity @a[scores={ready=1,role=3}] run return 0

##lv3
#random
execute store result score role:finalize3 majoFinalize run random value 1..100
#test
execute if entity @a[scores={ready=1,majoProb=3}] if score role:finalize3 majoFinalize matches 1..45 run scoreboard players set @r[scores={majoProb=3}] role 3
#success -> return
execute if entity @a[scores={ready=1,role=3}] run return 0

##lv2
#random
execute store result score role:finalize2 majoFinalize run random value 1..100
#test
execute if entity @a[scores={ready=1,majoProb=2}] if score role:finalize2 majoFinalize matches 1..30 run scoreboard players set @r[scores={majoProb=2}] role 3
#success -> return
execute if entity @a[scores={ready=1,role=3}] run return 0

##lv1
#random
execute store result score role:finalize majoFinalize run random value 1..100
#test
execute if entity @a[scores={ready=1,majoProb=1}] if score role:finalize majoFinalize matches 1..25 run scoreboard players set @r[scores={majoProb=1}] role 3
#success -> return
execute if entity @a[scores={ready=1,role=3}] run return 0

#if no majo -> recycle (delay 1t)
execute unless entity @a[scores={ready=1,role=3}] run function manosaba:framework/players/role/majo/majo_assign


