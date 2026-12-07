title @s subtitle {text:"变成残骸的概率降低了",color:blue,bold:true,italic:true}
title @s title {text:"做的好……",color:dark_blue,bold:true,italic:true}
scoreboard players remove @s wreckage_count 1
execute if score @s wreckage_count matches ..0 run scoreboard players set @s wreckage_count 0
