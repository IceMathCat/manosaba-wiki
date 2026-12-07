
#初始化
execute if score manosaba:data case matches 1 run scoreboard players set manosaba:data debateT 921
execute if score manosaba:data case matches 2.. run scoreboard players set manosaba:data debateT 903

#bossbar
bossbar set debate players @a
bossbar set debate color white
bossbar set debate visible true

#主进程自调用开启
function manosaba:framework/tribunal/debate/debate_progress