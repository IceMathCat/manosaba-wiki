execute unless score @s TalentSort matches 10 run return run tellraw @s {text:"你尝试挥动画笔，可是并没有发生任何事……",color:blue,bold:true}
execute if score @s blue_dye_count matches 0.. run return run tellraw @s {text:"没有颜料可无从落笔啊……",color:blue,bold:true}
execute at @s run effect give @a[distance=..3] absorption 60 0 true
execute at @s run effect give @a[distance=..3] resistance 30 0 true
scoreboard players remove @s blue_dye_count 1