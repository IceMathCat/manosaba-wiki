
#玩家音效
execute if score manosaba:data executingT matches 100.. run playsound minecraft:entity.slime.squish block @a -114.5 38 469.5 1 0 1

#自调用
execute if score manosaba:data executingT matches 120.. run schedule function manosaba:framework/tribunal/execution/anim/5/ex5_player_inject 20t