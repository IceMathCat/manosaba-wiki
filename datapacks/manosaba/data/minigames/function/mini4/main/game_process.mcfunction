#船模块
function minigames:mini4/main/boat/main
#防止玩家下船
tag @e[type=#minigames:g4_boats,tag=g4_boat] remove g4_have_rider
execute as @e[type=#minigames:g4_boats,tag=g4_boat] on passengers if entity @s on vehicle run tag @s add g4_have_rider
execute as @e[type=#minigames:g4_boats,tag=g4_boat] at @s unless entity @s[tag=g4_have_rider] run ride @a[scores={Playing=2,miniFailed=0},limit=1,sort=nearest] mount @s
#道具模块
function minigames:mini4/interaction_props/main


schedule function minigames:mini4/main/game_process 1t
##全局胜负判定
#stat alive players
execute as @a[scores={Playing=2,miniFailed=0}] run scoreboard players add minigame:data alive 1

#只剩一人
execute if score minigame:data alive matches 1 run function minigames:mini4/main/game_end/g4_end1

#全员淘汰
execute if score minigame:data alive matches 0 run function minigames:mini4/main/game_end/g4_end2

#stat reset
scoreboard players set minigame:data alive 0