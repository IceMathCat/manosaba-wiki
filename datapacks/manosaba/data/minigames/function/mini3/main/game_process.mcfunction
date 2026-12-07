#箭矢效果
execute as @e[type=arrow] if data entity @s item.components."minecraft:potion_contents".custom_color run function minigames:mini3/interaction_props/arrow_effect with entity @s item.components."minecraft:potion_contents"
execute as @a[scores={Playing=2}] run function minigames:mini3/interaction_props/effect
execute as @e[type=minecraft:creeper,tag=g3_creeper] at @s run function minigames:mini3/interaction_props/creeper_explosion
#死亡检测
execute as @a[scores={Playing=2,miniFailed=0,deadtest=1}] run function minigames:mini3/main/deadtest



schedule function minigames:mini3/main/game_process 1t


##全局胜负判定
#stat alive players
execute as @a[scores={Playing=2,miniFailed=0}] run scoreboard players add minigame:data alive 1

#只剩一人
execute if score minigame:data alive matches 1 run function minigames:mini3/main/game_end/g3_end1

#全员淘汰
execute if score minigame:data alive matches 0 run function minigames:mini3/main/game_end/g3_end2

#stat reset
scoreboard players set minigame:data alive 0