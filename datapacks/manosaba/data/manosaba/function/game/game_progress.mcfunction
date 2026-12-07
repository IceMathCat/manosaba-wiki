
##>属于游戏进程的函数项↓

#游戏玩家原地复活
execute as @a[scores={ready=1,dead=0}] at @s rotated as @s run spawnpoint @s ~ ~ ~ ~ ~

#tick_running
function #manosaba:tick_running

#地图显示器
function manosaba:framework/players/map/map_display

#观察者限位
execute as @a[gamemode=spectator,scores={role=1..4}] at @s positioned ~ ~2.5 ~ unless block ~ ~ ~ air \
unless block ~ ~ ~ #trapdoors \
unless block ~ ~ ~ #candles \
unless block ~ ~ ~ #slabs \
unless block ~ ~ ~ #stairs \
run function manosaba:spectator/spectator_limit

execute as @a[gamemode=spectator,scores={role=1..4}] at @s positioned ~ ~1 ~ unless block ~ ~ ~ air \
unless block ~ ~ ~ #trapdoors \
unless block ~ ~ ~ #candles \
unless block ~ ~ ~ #slabs \
unless block ~ ~ ~ #stairs \
run function manosaba:spectator/spectator_limit

#死亡组件监听
execute as @a[scores={ready=1,dead=0,deadtest=1}] run function manosaba:framework/dead/dead_condition



#玩家血量回复监听
execute as @a[scores={ready=1,dead=0}] if score @s HP > @s HPsave run function damage:regens/regen_test

#审判庭限制移动组件
execute if score manosaba:data tribunalT matches 1..360 as @e[tag=judgeP] run function manosaba:framework/tribunal/tribunal_nomove with entity @s
execute if score manosaba:data judging matches 1 as @e[tag=judgeP] run function manosaba:framework/tribunal/tribunal_nomove with entity @s

#自调用
execute if score manosaba:data Gaming matches 1 run schedule function manosaba:game/game_progress 1t
