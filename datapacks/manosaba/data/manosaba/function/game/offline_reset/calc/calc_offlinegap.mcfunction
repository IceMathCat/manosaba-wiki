##计算玩家离线时间

#score operation
scoreboard players operation @s gameSec -= manosaba:data gameSec

#short gap
execute if score @s gameSec matches -30.. as @s run function manosaba:game/offline_reset/reset/short_gap
#long gap
execute if score @s gameSec matches ..-31 as @s run function manosaba:game/offline_reset/reset/long_gap

#stamp delay
tag @s add gameSecsyn

#schedule
schedule function manosaba:game/offline_reset/calc/gamesec_same 2t