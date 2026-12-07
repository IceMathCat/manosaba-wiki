
#积分榜初始化
scoreboard players reset * vote
scoreboard players set @a vote 0
scoreboard players enable @a[scores={ready=1,dead=0}] vote
scoreboard players set manosaba:data voteT 30
scoreboard players set @a[scores={ready=1,dead=0}] isCompared 0
#上一轮votemax标签清除
tag @a remove votemax

#小鸟说话-非最终审判
execute if score manosaba:data finalvote matches 0 run tellraw @a [{text:"[",color:gold,bold:false},{text:" 典狱长 ",color:white,bold:true},{text:"] ",color:gold,bold:false},{text:" 讨论时间结束，现在请各位进行投票吧",color:yellow,bold:false}]
execute as @a[scores={volume=3}] at @s run playsound manosaba:owl ambient @s ~ ~ ~ 0.6 1.0
execute as @a[scores={volume=2}] at @s run playsound manosaba:owl ambient @s ~ ~ ~ 0.4 1.0
execute as @a[scores={volume=1}] at @s run playsound manosaba:owl ambient @s ~ ~ ~ 0.2 1.0

#小鸟说话-最终审判
execute if score manosaba:data finalvote matches 1 as @a[scores={Playing=0..1,volume=3}] at @s run playsound manosaba:darime voice @s ~ ~ ~ 0.3
execute if score manosaba:data finalvote matches 1 as @a[scores={Playing=0..1,volume=2}] at @s run playsound manosaba:darime voice @s ~ ~ ~ 0.2
execute if score manosaba:data finalvote matches 1 as @a[scores={Playing=0..1,volume=1}] at @s run playsound manosaba:darime voice @s ~ ~ ~ 0.1
execute if score manosaba:data finalvote matches 1 run tellraw @a [{text:"[",color:gold,bold:false},{text:" 典狱长 ",color:white,bold:true},{text:"] ",color:gold,bold:false},{text:" 本次投票环节得票最多者将被直接处刑",color:yellow,bold:false}]
execute if score manosaba:data finalvote matches 1 run tellraw @a [{text:"* ",color:white,bold:false},{text:" 最终投票若全员弃票，所有人将会受到惩罚！",color:red,bold:false,italic:true}]

#投票面板
execute as @a[scores={ready=1,dead=0}] run schedule function manosaba:framework/tribunal/vote/schedule_msg 3s

#bossbar
bossbar set vote players @a
bossbar set minecraft:vote visible true
#启动投票进程自调用
function manosaba:framework/tribunal/vote/vote_progress
#启动投票反馈进程
function manosaba:framework/tribunal/vote/vote_feedback