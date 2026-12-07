#淘汰
execute positioned 231 -8 1035.5 as @a[distance=0..100,scores={Playing=2,miniFailed=0}] at @s if entity @s[x=206,z=991,y=-20,dx=50,dy=-114514,dz=88] run function minigames:mini2/main/eliminate

execute positioned 231 -8 1035.5 as @a[distance=0..100,scores={Playing=2}] at @s if entity @s[x=206,z=991,y=-20,dx=50,dy=-114514,dz=88] run tp @s 267.5 0 1036.5

execute positioned 231 -8 1035.5 as @a[distance=0..100,scores={Playing=2}] run effect give @s resistance 1 10 true
#模式特供
execute if score minigame:data g2randomMode matches 1 positioned 231 -8 1035.5 as @e[type=item_display,tag=g2_bowvel_arrow_display,distance=0..200] run function minigames:mini2/interaction_props/m1_bowvel_arrow
execute if score minigame:data g2randomMode matches 3 positioned 231 -8 1035.5 as @e[type=creeper,tag=g2m3_creeper,distance=0..200] at @s run function minigames:mini2/main/mode_select/game3_creeper_explosion
execute if score minigame:data g2randomMode matches 3 as @a[scores={Playing=2,miniFailed=0}] run function minigames:mini2/main/mode_select/game3_creeper_egg_give

schedule function minigames:mini2/main/game_process 1t


##全局胜负判定
#stat alive players
execute as @a[scores={Playing=2,miniFailed=0}] run scoreboard players add minigame:data alive 1

#只剩一人
execute if score minigame:data alive matches 1 run function minigames:mini2/main/game_end/g2_end1

#全员淘汰
execute if score minigame:data alive matches 0 run function minigames:mini2/main/game_end/g2_end2

#stat reset
scoreboard players set minigame:data alive 0