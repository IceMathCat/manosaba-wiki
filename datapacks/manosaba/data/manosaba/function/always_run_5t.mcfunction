#saturation
effect give @a[scores={ready=1,dead=1}] saturation 30 255 true

#Regis
scoreboard players add @a isRegis 0
execute positioned -7 0 -198 as @a[distance=..100,gamemode=!creative] unless entity @s[scores={isRegis=1}] run function manosaba:player_regis

#effects
effect give @a[x=-49,y=19,z=-98,dx=63,dy=-29,dz=-128] saturation 3 255 true
effect give @a[x=-49,y=19,z=-98,dx=63,dy=-29,dz=-128,scores={Playing=0}] weakness 3 255 true
effect give @a[x=-49,y=19,z=-98,dx=63,dy=-29,dz=-128,scores={Playing=0}] minecraft:regeneration 5 255 true
execute if score minigame:data miniGaming matches 0 positioned -7 0 -198 as @a[x=-49,y=19,z=-98,dx=63,dy=-29,dz=-128,scores={Playing=2}] run effect give @s weakness 3 255 true
execute if score minigame:data miniGaming matches 0 run effect give @a[x=-49,y=19,z=-98,dx=63,dy=-29,dz=-128,scores={Playing=2}] minecraft:regeneration 5 255 true

#游戏未进行时
execute if score manosaba:data Gaming matches 0 run function manosaba:game/always/no_gaming

#无关玩家传送
execute if score manosaba:data Gaming matches 0 run gamemode adventure @a[scores={tutorialT=0,Playing=0},team=!noclib,gamemode=spectator]
scoreboard players add @a Playing 0
execute positioned -7 0 -198 as @a[gamemode=adventure,scores={Playing=0,tutorialT=0},team=!noclib] unless entity @s[x=-49,y=19,z=-98,dx=63,dy=-29,dz=-128] unless entity @s[x=-8,y=-62,z=102,dx=17,dy=17,dz=-17] run function manosaba:framework/reset/player_reset
execute positioned -7 0 -198 as @a[gamemode=adventure,scores={Playing=0,tutorialT=0},team=!noclib] unless entity @s[x=-49,y=19,z=-98,dx=63,dy=-29,dz=-128] unless entity @s[x=-8,y=-62,z=102,dx=17,dy=17,dz=-17] run function manosaba:framework/reset/player_pos



#离线玩家重置
function manosaba:game/offline_reset/offline_test

#未参与游戏玩家deadtest锁定
scoreboard players set @a[scores={Playing=0}] deadtest 0

#自调用
schedule function manosaba:always_run_5t 5t