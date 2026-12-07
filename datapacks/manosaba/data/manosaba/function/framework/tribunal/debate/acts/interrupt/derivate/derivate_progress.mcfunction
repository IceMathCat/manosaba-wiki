
#rstitle
execute if score manosaba:data derivateT matches 60 run scoreboard players set manosaba:data rStitleT 200
execute if score manosaba:data derivateT matches 60 run function manosaba:framework/tribunal/debate/acts/interrupt/title/refute_title_start
#retitle
execute if score manosaba:data derivateT matches 35 run scoreboard players set manosaba:data rEtitleT 200
execute if score manosaba:data derivateT matches 35 run function manosaba:framework/tribunal/debate/acts/interrupt/title/refute_title_end

#stopsound
execute if score manosaba:data derivateT matches 60 run stopsound @a[scores={Playing=0..1}]
#music
execute if score manosaba:data derivateT matches 60 as @a[scores={Playing=0..1,volume=3}] at @s run playsound manosaba:judge_derivation voice @s ~ ~ ~ 0.3
execute if score manosaba:data derivateT matches 60 as @a[scores={Playing=0..1,volume=2}] at @s run playsound manosaba:judge_derivation voice @s ~ ~ ~ 0.2
execute if score manosaba:data derivateT matches 60 as @a[scores={Playing=0..1,volume=1}] at @s run playsound manosaba:judge_derivation voice @s ~ ~ ~ 0.1

#调用投票组件
execute if score manosaba:data derivateT matches 30 run function manosaba:framework/tribunal/vote/vote_start

#bossbar
execute if score manosaba:data derivateT matches 1.. store result bossbar derivate value run scoreboard players get manosaba:data derivateT
#bossbar-color
execute if score manosaba:data derivateT matches 60 run bossbar set derivate color green
execute if score manosaba:data derivateT matches 40 run bossbar set derivate color yellow
execute if score manosaba:data derivateT matches 20 run bossbar set derivate color red
#bossbar invisible
execute if score manosaba:data derivateT matches 1 run bossbar set derivate visible false

#自减
execute if score manosaba:data derivateT matches 1.. run scoreboard players remove manosaba:data derivateT 1
#自调用
execute if score manosaba:data derivateT matches 1.. run schedule function manosaba:framework/tribunal/debate/acts/interrupt/derivate/derivate_progress 1s



