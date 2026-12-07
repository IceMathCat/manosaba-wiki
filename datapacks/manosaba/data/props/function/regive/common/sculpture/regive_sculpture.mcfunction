tag @s remove sculpture
scoreboard players add @s Sculpture 1

execute if score @s Sculpture matches 5.. run return run function props:regive/common/sculpture/sculpture_break

scoreboard players remove @s dwitchProg 5
execute store result storage manosaba:sculpture damage int 1 run scoreboard players get @s Sculpture
function props:regive/common/sculpture/give_sculpture with storage manosaba:sculpture
