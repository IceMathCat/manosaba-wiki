#sound
execute if score manosaba:data defaultT matches 11 as @a[scores={volume=3}] at @s run playsound manosaba:gear ambient @s ~ ~ ~ 0.6
execute if score manosaba:data defaultT matches 11 as @a[scores={volume=2}] at @s run playsound manosaba:gear ambient @s ~ ~ ~ 0.45
execute if score manosaba:data defaultT matches 11 as @a[scores={volume=1}] at @s run playsound manosaba:gear ambient @s ~ ~ ~ 0.3
#scoreboard
execute if score manosaba:data defaultT matches 1..11 run scoreboard players remove manosaba:data defaultT 1
#帧
function manosaba:framework/tribunal/execution/anim/default/frames/default_frame
#自调用
execute if score manosaba:data defaultT matches 1..11 run schedule function manosaba:framework/tribunal/execution/anim/default/default_ascend 8t