execute unless score @s TalentSort matches 10 run return run tellraw @s {text:"你尝试挥动画笔，可是并没有发生任何事……",color:yellow,bold:true}
execute if score @s yellow_dye_count matches 0.. run return run tellraw @s {text:"没有颜料可无从落笔啊……",color:yellow,bold:true}
execute at @s as @a[distance=1..20,sort=nearest,limit=1] run effect give @s minecraft:glowing 120 0 true
scoreboard players remove @s yellow_dye_count 1

