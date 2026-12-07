##bossbar
#bossbar-visible
execute if score manosaba:data executeT matches 55 run bossbar set execute players @a
execute if score manosaba:data executeT matches 55 run bossbar set execute visible true
#bossbar-invisible
execute if score manosaba:data executeT matches 1 run bossbar set execute visible false
#bossbar-value-mapping
execute store result bossbar execute value run scoreboard players get manosaba:data executeT
#bossbar-color
execute if score manosaba:data executeT matches 55 run bossbar set execute color green
execute if score manosaba:data executeT matches 36 run bossbar set execute color yellow
execute if score manosaba:data executeT matches 18 run bossbar set execute color red

#music
execute if score manosaba:data executeT matches 55 as @a[scores={Playing=0..1,volume=3}] at @s run playsound manosaba:execution voice @s ~ ~ ~ 0.3
execute if score manosaba:data executeT matches 55 as @a[scores={Playing=0..1,volume=2}] at @s run playsound manosaba:execution voice @s ~ ~ ~ 0.2
execute if score manosaba:data executeT matches 55 as @a[scores={Playing=0..1,volume=1}] at @s run playsound manosaba:execution voice @s ~ ~ ~ 0.1

#小鸟讲话
execute if score manosaba:data executeT matches 52..55 run function manosaba:framework/tribunal/execution/exection_warden_said

#处刑装置出现
execute if score manosaba:data executeT matches 50 run effect give @a blindness 5 255 true
execute if score manosaba:data executeT matches 50 run effect give @a darkness 5 255 true
execute if score manosaba:data executeT matches 50 run function manosaba:framework/tribunal/execution/execution_assign with storage manosaba:ex_equip

#sound
execute if score manosaba:data executeT matches 50 as @a[scores={Playing=0..1,volume=3}] at @s run playsound manosaba:gear voice @s ~ ~ ~ 0.6
execute if score manosaba:data executeT matches 50 as @a[scores={Playing=0..1,volume=2}] at @s run playsound manosaba:gear voice @s ~ ~ ~ 0.4
execute if score manosaba:data executeT matches 50 as @a[scores={Playing=0..1,volume=1}] at @s run playsound manosaba:gear voice @s ~ ~ ~ 0.2

#调用处刑开始
execute if score manosaba:data executeT matches 40 run function manosaba:framework/tribunal/execution/execution_assign with storage manosaba:ex_equip

#stopsound
execute if score manosaba:data executeT matches 40 run stopsound @a
#music
execute if score manosaba:data executeT matches 40 as @a[scores={Playing=0..1,volume=3}] at @s run playsound manosaba:executing voice @s ~ ~ ~ 0.3
execute if score manosaba:data executeT matches 40 as @a[scores={Playing=0..1,volume=2}] at @s run playsound manosaba:executing voice @s ~ ~ ~ 0.2
execute if score manosaba:data executeT matches 40 as @a[scores={Playing=0..1,volume=1}] at @s run playsound manosaba:executing voice @s ~ ~ ~ 0.1

#处刑结束判定
execute if score manosaba:data executeT matches 11 if entity @a[scores={ready=1,dead=0},tag=executed] run function manosaba:framework/tribunal/execution/execution_start_again

#处刑结束小鸟说话
execute if score manosaba:data executeT matches 4..10 run function manosaba:framework/tribunal/execution/execution_end_warden_said

#stopsound
execute if score manosaba:data executeT matches 10 run stopsound @a
#music
execute if score manosaba:data executeT matches 10 as @a[scores={Playing=0..1,volume=3}] at @s run playsound manosaba:execution_over voice @s ~ ~ ~ 0.3
execute if score manosaba:data executeT matches 10 as @a[scores={Playing=0..1,volume=2}] at @s run playsound manosaba:execution_over voice @s ~ ~ ~ 0.2
execute if score manosaba:data executeT matches 10 as @a[scores={Playing=0..1,volume=1}] at @s run playsound manosaba:execution_over voice @s ~ ~ ~ 0.1

#审判结束
execute if score manosaba:data executeT matches 1 run schedule function manosaba:framework/tribunal/tribunal_end 6s

#自减
execute if score manosaba:data executeT matches 1.. run function manosaba:scoreboard/decrements/execute
#自调用
execute if score manosaba:data executeT matches 1.. run schedule function manosaba:framework/tribunal/execution/execution_progress 1s