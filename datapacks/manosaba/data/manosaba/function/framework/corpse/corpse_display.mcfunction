
#music
execute if score manosaba:data discoverT matches 18 as @a[scores={volume=3}] at @s run playsound manosaba:corpse voice @s ~ ~ ~ 0.25
execute if score manosaba:data discoverT matches 18 as @a[scores={volume=2}] at @s run playsound manosaba:corpse voice @s ~ ~ ~ 0.125
execute if score manosaba:data discoverT matches 18 as @a[scores={volume=1}] at @s run playsound manosaba:corpse voice @s ~ ~ ~ 0.0625

#text
execute if score manosaba:data discoverT matches 11 run tellraw @a [{text:"[",color:gold,bold:false},{text:" 典狱长 ",color:white,bold:true},{text:"] ",color:gold,bold:false},{text:" 唉，收到一份报告...",color:yellow,bold:false}]
execute if score manosaba:data discoverT matches 11 run execute as @a[scores={volume=3}] at @s run playsound manosaba:owl voice @s ~ ~ ~ 0.6 1.0
execute if score manosaba:data discoverT matches 11 run execute as @a[scores={volume=2}] at @s run playsound manosaba:owl voice @s ~ ~ ~ 0.4 1.0
execute if score manosaba:data discoverT matches 11 run execute as @a[scores={volume=1}] at @s run playsound manosaba:owl voice @s ~ ~ ~ 0.2 1.0

execute if score manosaba:data discoverT matches 8 run tellraw @a [{text:"[",color:gold,bold:false},{text:" 典狱长 ",color:white,bold:true},{text:"] ",color:gold,bold:false},{text:" 据说发生了一起令人痛心的凶杀案呢",color:yellow,bold:false}]
execute if score manosaba:data discoverT matches 8 run execute as @a[scores={volume=3}] at @s run playsound manosaba:owl voice @s ~ ~ ~ 0.6 1.0
execute if score manosaba:data discoverT matches 8 run execute as @a[scores={volume=2}] at @s run playsound manosaba:owl voice @s ~ ~ ~ 0.4 1.0
execute if score manosaba:data discoverT matches 8 run execute as @a[scores={volume=1}] at @s run playsound manosaba:owl voice @s ~ ~ ~ 0.2 1.0

execute if score manosaba:data discoverT matches 5 run tellraw @a [{text:"[",color:gold,bold:false},{text:" 典狱长 ",color:white,bold:true},{text:"] ",color:gold,bold:false},{text:" 真可惜...但请不要因为悲伤而忽略现场细节",color:yellow,bold:false}]
execute if score manosaba:data discoverT matches 5 run execute as @a[scores={volume=3}] at @s run playsound manosaba:owl voice @s ~ ~ ~ 0.6 1.0
execute if score manosaba:data discoverT matches 5 run execute as @a[scores={volume=2}] at @s run playsound manosaba:owl voice @s ~ ~ ~ 0.4 1.0
execute if score manosaba:data discoverT matches 5 run execute as @a[scores={volume=1}] at @s run playsound manosaba:owl voice @s ~ ~ ~ 0.2 1.0

execute if score manosaba:data discoverT matches 2 run tellraw @a [{text:"[",color:gold,bold:false},{text:" 典狱长 ",color:white,bold:true},{text:"] ",color:gold,bold:false},{text:" 魔女审判将于4分钟后举行，还请各位注意",color:yellow,bold:false}]
execute if score manosaba:data discoverT matches 2 run execute as @a[scores={volume=3}] at @s run playsound manosaba:owl voice @s ~ ~ ~ 0.6 1.0
execute if score manosaba:data discoverT matches 2 run execute as @a[scores={volume=2}] at @s run playsound manosaba:owl voice @s ~ ~ ~ 0.4 1.0
execute if score manosaba:data discoverT matches 2 run execute as @a[scores={volume=1}] at @s run playsound manosaba:owl voice @s ~ ~ ~ 0.2 1.0

#调用调查进程
execute if score manosaba:data discoverT matches 1 run function manosaba:framework/corpse/survey_start

#自减
execute if score manosaba:data discoverT matches 1.. run schedule function manosaba:scoreboard/decrements/discover 1s
#自调用
execute if score manosaba:data discoverT matches 1.. run schedule function manosaba:framework/corpse/corpse_display 1s