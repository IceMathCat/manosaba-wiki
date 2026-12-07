
execute if score manosaba:data debateT matches 9 run tellraw @a [{text:"[",color:gold,bold:false},{text:" 典狱长 ",color:white,bold:true},{text:"] ",color:gold,bold:false},{text:" 啊，各位已经讨论十分久了呢",color:yellow,bold:false}]
execute if score manosaba:data debateT matches 9 run execute as @a[scores={volume=3}] at @s run playsound manosaba:owl ambient @s ~ ~ ~ 0.6 1.0
execute if score manosaba:data debateT matches 9 run execute as @a[scores={volume=2}] at @s run playsound manosaba:owl ambient @s ~ ~ ~ 0.4 1.0
execute if score manosaba:data debateT matches 9 run execute as @a[scores={volume=1}] at @s run playsound manosaba:owl ambient @s ~ ~ ~ 0.2 1.0

execute if score manosaba:data debateT matches 6 run tellraw @a [{text:"[",color:gold,bold:false},{text:" 典狱长 ",color:white,bold:true},{text:"] ",color:gold,bold:false},{text:" 为大家加班到现在的可爱猫头鹰，真是太辛苦了",color:yellow,bold:false}]
execute if score manosaba:data debateT matches 6 run execute as @a[scores={volume=3}] at @s run playsound manosaba:owl ambient @s ~ ~ ~ 0.6 1.0
execute if score manosaba:data debateT matches 6 run execute as @a[scores={volume=2}] at @s run playsound manosaba:owl ambient @s ~ ~ ~ 0.4 1.0
execute if score manosaba:data debateT matches 6 run execute as @a[scores={volume=1}] at @s run playsound manosaba:owl ambient @s ~ ~ ~ 0.2 1.0

execute if score manosaba:data debateT matches 3 run tellraw @a [{text:"[",color:gold,bold:false},{text:" 典狱长 ",color:white,bold:true},{text:"] ",color:gold,bold:false},{text:" 那么，接下来将进行最终的投票环节",color:yellow,bold:false}]
execute if score manosaba:data debateT matches 3 run execute as @a[scores={volume=3}] at @s run playsound manosaba:owl ambient @s ~ ~ ~ 0.6 1.0
execute if score manosaba:data debateT matches 3 run execute as @a[scores={volume=2}] at @s run playsound manosaba:owl ambient @s ~ ~ ~ 0.4 1.0
execute if score manosaba:data debateT matches 3 run execute as @a[scores={volume=1}] at @s run playsound manosaba:owl ambient @s ~ ~ ~ 0.2 1.0
