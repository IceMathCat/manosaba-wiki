##补给更新
scoreboard players add #supplies:frame supply_timer 1
execute if score #supplies:frame supply_timer matches 40.. run function supplies:supply_frame/supply_activatied with storage supplies:data

##触发检测
execute as @e[type=armor_stand,tag=supply,tag=selected] run function supplies:supply_frame/supply_reward

##物资点标记
execute as @e[type=armor_stand,tag=supply,scores={surveyenable=1}] at @s run particle minecraft:wax_on ~ ~0.1 ~ 0 0 0 0 1 normal

##自循环
execute if score manosaba:data Gaming matches 1 run schedule function supplies:supply_frame/supply_detect 10t