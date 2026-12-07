##自调用组件 游戏开始时调用

#score set specpos
execute as @a[gamemode=spectator,scores={tutorialT=0,role=1..4}] at @s positioned ~ ~2.5 ~ if block ~ ~ ~ air store result score @s specposX run data get entity @s Pos[0] 100
execute as @a[gamemode=spectator,scores={tutorialT=0,role=1..4}] at @s positioned ~ ~2.5 ~ if block ~ ~ ~ air store result score @s specposY run data get entity @s Pos[1] 100
execute as @a[gamemode=spectator,scores={tutorialT=0,role=1..4}] at @s positioned ~ ~2.5 ~ if block ~ ~ ~ air store result score @s specposZ run data get entity @s Pos[2] 100

#actionbar
title @a[gamemode=spectator,scores={tutorialT=0,role=1..4}] actionbar [{text:"输入  ",color:green},{text:"/trigger hub",color:yellow},{text:"  以返回游戏大厅",color:green}]

#观察者返回大厅
execute as @a[gamemode=spectator] unless score @s tutorialT matches 1.. run scoreboard players enable @s hub
execute as @a[gamemode=spectator,scores={hub=1..}] run function manosaba:spectator/spectator_hub

#自调用
execute if score manosaba:data Gaming matches 1 run schedule function manosaba:spectator/limit_progress 1s