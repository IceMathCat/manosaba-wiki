
#bossbar
bossbar set discuss players @a
bossbar set discuss color white
bossbar set discuss visible true
#scoreboard
scoreboard players set manosaba:data discussT 99
scoreboard players set manosaba:data dStitleT 200

#处刑台下降
function manosaba:framework/tribunal/execution/anim/default/default_descend

#开启主进程自调用
function manosaba:framework/tribunal/discuss/discuss_progress