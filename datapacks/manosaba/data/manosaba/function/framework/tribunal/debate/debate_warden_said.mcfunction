#小鸟说话
execute if score manosaba:data debateT matches 921 run tellraw @a [{text:"[",color:gold,bold:false},{text:" 典狱长 ",color:white,bold:true},{text:"] ",color:gold,bold:false},{text:" 唉，看来各位还没有决定出将被处刑的人选呢",color:yellow,bold:false}]
execute if score manosaba:data debateT matches 921 run execute as @a[scores={Playing=0..1,volume=3}] at @s run playsound manosaba:owl ambient @s ~ ~ ~ 0.6 1.0
execute if score manosaba:data debateT matches 921 run execute as @a[scores={Playing=0..1,volume=2}] at @s run playsound manosaba:owl ambient @s ~ ~ ~ 0.4 1.0
execute if score manosaba:data debateT matches 921 run execute as @a[scores={Playing=0..1,volume=1}] at @s run playsound manosaba:owl ambient @s ~ ~ ~ 0.2 1.0

execute if score manosaba:data debateT matches 918 run tellraw @a [{text:"[",color:gold,bold:false},{text:" 典狱长 ",color:white,bold:true},{text:"] ",color:gold,bold:false},{text:" 那么，接下来将进入『魔女审判』的第二个环节",color:yellow,bold:false}]
execute if score manosaba:data debateT matches 918 run execute as @a[scores={Playing=0..1,volume=3}] at @s run playsound manosaba:owl ambient @s ~ ~ ~ 0.6 1.0
execute if score manosaba:data debateT matches 918 run execute as @a[scores={Playing=0..1,volume=2}] at @s run playsound manosaba:owl ambient @s ~ ~ ~ 0.4 1.0
execute if score manosaba:data debateT matches 918 run execute as @a[scores={Playing=0..1,volume=1}] at @s run playsound manosaba:owl ambient @s ~ ~ ~ 0.2 1.0

execute if score manosaba:data debateT matches 915 run tellraw @a [{text:"[",color:gold,bold:false},{text:" 典狱长 ",color:white,bold:true},{text:"] ",color:gold,bold:false},{text:" 你们将有总计15分钟的时间进行自由辩论",color:yellow,bold:false}]
execute if score manosaba:data debateT matches 915 run execute as @a[scores={Playing=0..1,volume=3}] at @s run playsound manosaba:owl ambient @s ~ ~ ~ 0.6 1.0
execute if score manosaba:data debateT matches 915 run execute as @a[scores={Playing=0..1,volume=2}] at @s run playsound manosaba:owl ambient @s ~ ~ ~ 0.4 1.0
execute if score manosaba:data debateT matches 915 run execute as @a[scores={Playing=0..1,volume=1}] at @s run playsound manosaba:owl ambient @s ~ ~ ~ 0.2 1.0

execute if score manosaba:data debateT matches 912 run tellraw @a [{text:"[",color:gold,bold:false},{text:" 典狱长 ",color:white,bold:true},{text:"] ",color:gold,bold:false},{text:" 其间，所有人都能够通过物品栏中的发言道具进行发言",color:yellow,bold:false}]
execute if score manosaba:data debateT matches 912 run execute as @a[scores={Playing=0..1,volume=3}] at @s run playsound manosaba:owl ambient @s ~ ~ ~ 0.6 1.0
execute if score manosaba:data debateT matches 912 run execute as @a[scores={Playing=0..1,volume=2}] at @s run playsound manosaba:owl ambient @s ~ ~ ~ 0.4 1.0
execute if score manosaba:data debateT matches 912 run execute as @a[scores={Playing=0..1,volume=1}] at @s run playsound manosaba:owl ambient @s ~ ~ ~ 0.2 1.0

execute if score manosaba:data debateT matches 909 run tellraw @a [{text:"[",color:gold,bold:false},{text:" 典狱长 ",color:white,bold:true},{text:"] ",color:gold,bold:false},{text:" 发言中，所有人也可通过物品栏中的道具进行相应的打断操作",color:yellow,bold:false}]
execute if score manosaba:data debateT matches 909 run execute as @a[scores={Playing=0..1,volume=3}] at @s run playsound manosaba:owl ambient @s ~ ~ ~ 0.6 1.0
execute if score manosaba:data debateT matches 909 run execute as @a[scores={Playing=0..1,volume=2}] at @s run playsound manosaba:owl ambient @s ~ ~ ~ 0.4 1.0
execute if score manosaba:data debateT matches 909 run execute as @a[scores={Playing=0..1,volume=1}] at @s run playsound manosaba:owl ambient @s ~ ~ ~ 0.2 1.0

execute if score manosaba:data debateT matches 906 run tellraw @a [{text:"[",color:gold,bold:false},{text:" 典狱长 ",color:white,bold:true},{text:"] ",color:gold,bold:false},{text:" 每次发言或打断环节完整结束后会进行一次投票",color:yellow,bold:false}]
execute if score manosaba:data debateT matches 906 run execute as @a[scores={Playing=0..1,volume=3}] at @s run playsound manosaba:owl ambient @s ~ ~ ~ 0.6 1.0
execute if score manosaba:data debateT matches 906 run execute as @a[scores={Playing=0..1,volume=2}] at @s run playsound manosaba:owl ambient @s ~ ~ ~ 0.4 1.0
execute if score manosaba:data debateT matches 906 run execute as @a[scores={Playing=0..1,volume=1}] at @s run playsound manosaba:owl ambient @s ~ ~ ~ 0.2 1.0