##预备魔女 ultra check

#calc known dead count
scoreboard players set ultra_check alive 0
scoreboard players set ultra_check dead 0
execute as @a[scores={ready=1,dead=1},team=Dead] run scoreboard players add ultra_check dead 1
#get ready count
scoreboard players operation ultra_check ready = manosaba:data ready
#calc ratio
scoreboard players operation ultra_check ready /= ultra_check dead

##ultra_check ready ratios
#1 - dead ∈ (50% , 1]
#2 - dead ∈ (33.4% ，50%]
#3 - dead ∈ (25% , 33.4%]
#4 - dead ∈ (0 , 25%]
#<manosaba:data ready> - dead = 0 

#random
execute store result score @s killerProb run random value 1..1000

##trans_killer checks
#ratios
execute if score ultra_check ready matches 4.. if score manosaba:data case matches 1.. if score @s killerProb matches 1..108 run return run function manosaba:framework/players/witchprog/ultra_check/trans_killer/trans_killer

execute if score ultra_check ready matches 3 if score @s killerProb matches 1..188 run return run function manosaba:framework/players/witchprog/ultra_check/trans_killer/trans_killer

execute if score ultra_check ready matches 2 if score @s killerProb matches 1..318 run return run function manosaba:framework/players/witchprog/ultra_check/trans_killer/trans_killer

execute if score ultra_check ready matches 1 if score @s killerProb matches 1..398 run return run function manosaba:framework/players/witchprog/ultra_check/trans_killer/trans_killer

##suicide checks
execute if score ultra_check ready matches 1 if score @s killerProb matches 751..1000 run return run function manosaba:framework/players/witchprog/ultra_check/suicide/suicide_assign
execute if score ultra_check ready matches 2 if score @s killerProb matches 801..1000 run return run function manosaba:framework/players/witchprog/ultra_check/suicide/suicide_assign
execute if score @s killerProb matches 851..1000 run return run function manosaba:framework/players/witchprog/ultra_check/suicide/suicide_assign

##stress regen
function manosaba:framework/players/witchprog/ultra_check/stress_regen/stress_regen_success

##stat reset
scoreboard players set @s isUltraTesting 0
scoreboard players set @s singleT 0