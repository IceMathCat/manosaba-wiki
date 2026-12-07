
execute if block 1036 42 1009 minecraft:lever[powered=true] run return run function manosaba:game/daily/night

effect give @a[scores={ready=1,dead=0}] blindness 10 1 true
execute as @a[scores={num=1..2,ready=1,dead=0,punishPos=0},gamemode=adventure] unless entity @s[x=435,y=-12,z=540,dx=9,dy=8,dz=10] run scoreboard players add @s punishTimer 1
execute as @a[scores={num=3..4,ready=1,dead=0,punishPos=0},gamemode=adventure] unless entity @s[x=446,y=-12,z=540,dx=9,dy=8,dz=10] run scoreboard players add @s punishTimer 1
execute as @a[scores={num=5..6,ready=1,dead=0,punishPos=0},gamemode=adventure] unless entity @s[x=457,y=-12,z=540,dx=9,dy=8,dz=10] run scoreboard players add @s punishTimer 1
execute as @a[scores={num=7..8,ready=1,dead=0,punishPos=0},gamemode=adventure] unless entity @s[x=468,y=-12,z=540,dx=9,dy=8,dz=10] run scoreboard players add @s punishTimer 1
execute as @a[scores={num=9..10,ready=1,dead=0,punishPos=0},gamemode=adventure] unless entity @s[x=479,y=-12,z=540,dx=9,dy=8,dz=10] run scoreboard players add @s punishTimer 1
execute as @a[scores={num=11..12,ready=1,dead=0,punishPos=0},gamemode=adventure] unless entity @s[x=490,y=-12,z=540,dx=9,dy=8,dz=10] run scoreboard players add @s punishTimer 1
execute as @a[scores={num=13..14,ready=1,dead=0,punishPos=0},gamemode=adventure] unless entity @s[x=501,y=-12,z=540,dx=9,dy=8,dz=10] run scoreboard players add @s punishTimer 1
execute as @a[scores={num=15..16,ready=1,dead=0,punishPos=0},gamemode=adventure] unless entity @s[x=512,y=-12,z=540,dx=9,dy=8,dz=10] run scoreboard players add @s punishTimer 1
execute as @a[scores={num=17..18,ready=1,dead=0,punishPos=0},gamemode=adventure] unless entity @s[x=523,y=-12,z=540,dx=9,dy=8,dz=10] run scoreboard players add @s punishTimer 1
execute as @a[scores={num=19..20,ready=1,dead=0,punishPos=0},gamemode=adventure] unless entity @s[x=534,y=-12,z=540,dx=9,dy=8,dz=10] run scoreboard players add @s punishTimer 1

execute as @a[scores={ready=1,dead=0,punishTimer=1..,punishPos=0}] run function tasks:task_frame/task_flow/unfinish_record

execute as @a[scores={ready=1,dead=0,punishTimer=0}] run function tasks:task_frame/task_flow/finish_record

execute as @a[scores={ready=1,dead=0,punishTimer=1..,punishPos=0}] run function tasks:back_prison/punish/punish
#调用主进程夜晚
function manosaba:game/daily/night