#淘汰
execute positioned -55.5 44 3977.5 as @a[distance=0..200,scores={Playing=2,miniFailed=0}] at @s if entity @s[y=-10,dy=-114514] run function minigames:mini5/main/eliminate
execute positioned -55.5 44 3977.5 as @e[type=ender_pearl,distance=0..200] at @s if entity @s[y=0,dy=-114514] run kill @s

execute as @a[scores={Playing=2,miniFailed=0}] run function minigames:mini5/main/item_give

schedule function minigames:mini5/main/game_process 1t

effect give @a[scores={Playing=2}] resistance 3 4 true
##全局胜负判定
#stat alive players
execute as @a[scores={Playing=2,miniFailed=0}] run scoreboard players add minigame:data alive 1

#只剩一人
execute if score minigame:data alive matches 1 run function minigames:mini5/main/game_end/g5_end1

#全员淘汰
execute if score minigame:data alive matches 0 run function minigames:mini5/main/game_end/g5_end2

#stat reset
scoreboard players set minigame:data alive 0

function minigames:mini5/main/capture