execute unless score @s TalentSort matches 10 run return run tellraw @s {text:"你尝试挥动画笔，可是并没有发生任何事……",color:dark_purple,bold:true}
execute if score @s purple_dye_count matches 0.. run return run tellraw @s {text:"没有颜料可无从落笔啊……",color:dark_purple,bold:true}
scoreboard players remove @s purple_dye_count 1
execute as @s anchored eyes run function props_songbing:effection/highlight/painter_skill/purple_shoot
schedule function props_songbing:effection/highlight/painter_skill/purple_tag_clear 1s replace
