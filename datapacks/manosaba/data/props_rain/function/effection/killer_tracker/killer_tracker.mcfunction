advancement revoke @s only props_rain:killer_tracker
execute unless score @s TalentSort matches 19 run return run tellraw @s {text:"你尝试着晃动铃铛，不知是由于铃铛太过破旧还是你不懂技巧，铃铛损坏了……",color:red}
tag @s add killer_tracker
execute if items entity @s weapon.mainhand red_stained_glass[item_model="manosaba:killer_tracker"] run schedule function props_rain:regive/common/killer_tracker_mainhand 2t replace
execute if items entity @s weapon.offhand red_stained_glass[item_model="manosaba:killer_tracker"] run schedule function props_rain:regive/common/killer_tracker_offhand 2t replace
execute unless entity @e[tag=Corpse,distance=..3] run return run tellraw @s {text:"附近没有死亡的气息……",color:red}
execute store result storage props_rain:killer_tracker dead_num int 1 run scoreboard players get @n[type=minecraft:mannequin,tag=Corpse,distance=..3] num
function props_rain:effection/killer_tracker/killer_check with storage props_rain:killer_tracker
schedule function props_rain:effection/killer_tracker/end 5t replace