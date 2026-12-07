title @s subtitle {text:"你有更高的概率变成残骸，杀人以降低概率",color:red,bold:true,italic:true}
title @s title {text:"必须……杀掉……所有人……",color:dark_red,bold:true,italic:true}

scoreboard players add @s wreckage_count 1
execute store result score @s wreckage_random run random value 1..4
execute if score @s wreckage_count matches 1 if score @s wreckage_random matches ..1 run function wreckage:turn_to_wreckage
execute if score @s wreckage_count matches 2 if score @s wreckage_random matches ..2 run function wreckage:turn_to_wreckage
execute if score @s wreckage_count matches 3 if score @s wreckage_random matches ..3 run function wreckage:turn_to_wreckage
execute if score @s wreckage_count matches 4.. if score @s wreckage_random matches ..4 run function wreckage:turn_to_wreckage
