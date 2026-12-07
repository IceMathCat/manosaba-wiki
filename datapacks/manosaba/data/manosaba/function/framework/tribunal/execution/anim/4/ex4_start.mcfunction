#init
scoreboard players set manosaba:data executingT 600

#自调用进程启动
function manosaba:framework/tribunal/execution/anim/4/ex4_progress

#玩家受伤自调用
schedule function manosaba:framework/tribunal/execution/anim/4/ex4_player_hurt 240t