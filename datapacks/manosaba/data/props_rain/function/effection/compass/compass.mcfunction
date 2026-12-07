tag @s add compass
execute if items entity @s weapon.mainhand compass[item_model="minecraft:compass"] run schedule function props_rain:regive/common/compass_mainhand 2t replace
execute if items entity @s weapon.offhand compass[item_model="minecraft:compass"] run schedule function props_rain:regive/common/compass_offhand 2t replace
schedule function props_rain:effection/compass/compass_end 10t replace
advancement revoke @s only props_rain:compass
execute store result storage props_rain:compass tracking_temp int 1 run scoreboard players get @s tracking
execute if score @s compass_cd matches 1.. run return run tellraw @s {text:"罗盘没有反应……（当前冷却中）",color:"dark_purple"}
execute if score @s compass_cd matches ..0 run function props_rain:effection/compass/tracking with storage props_rain:compass

