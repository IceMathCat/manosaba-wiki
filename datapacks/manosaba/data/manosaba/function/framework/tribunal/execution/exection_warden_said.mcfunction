execute if score manosaba:data executeT matches 55 run tellraw @a [{text:"[",color:gold,bold:false},{text:" 典狱长 ",color:white,bold:true},{text:"] ",color:gold,bold:false},{text:" 看来大家已经决定出了将被处刑的人选呢",color:yellow,bold:false}]
execute if score manosaba:data executeT matches 55 run execute as @a[scores={Playing=0..1,volume=3}] at @s run playsound manosaba:owl voice @s ~ ~ ~ 0.6 1.0
execute if score manosaba:data executeT matches 55 run execute as @a[scores={Playing=0..1,volume=2}] at @s run playsound manosaba:owl voice @s ~ ~ ~ 0.4 1.0
execute if score manosaba:data executeT matches 55 run execute as @a[scores={Playing=0..1,volume=1}] at @s run playsound manosaba:owl voice @s ~ ~ ~ 0.2 1.0

execute if score manosaba:data executeT matches 52 run tellraw @a [{text:"[",color:gold,bold:false},{text:" 典狱长 ",color:white,bold:true},{text:"] ",color:gold,bold:false},{text:" 那么接下来将进行「处刑」",color:yellow,bold:false}]
execute if score manosaba:data executeT matches 52 run execute as @a[scores={Playing=0..1,volume=3}] at @s run playsound manosaba:owl voice @s ~ ~ ~ 0.6 1.0
execute if score manosaba:data executeT matches 52 run execute as @a[scores={Playing=0..1,volume=2}] at @s run playsound manosaba:owl voice @s ~ ~ ~ 0.4 1.0
execute if score manosaba:data executeT matches 52 run execute as @a[scores={Playing=0..1,volume=1}] at @s run playsound manosaba:owl voice @s ~ ~ ~ 0.2 1.0