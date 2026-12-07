
##投票调用
#voteM reset
execute if score manosaba:data voteT matches 3 run scoreboard players set manosaba:data voteM 0
#基准值
execute if score manosaba:data voteT matches 3 run scoreboard players set int voteM 0
#典狱长
execute if score manosaba:data voteT matches 2 run tellraw @a [{text:"[",color:gold,bold:false},{text:" 典狱长 ",color:white,bold:true},{text:"] ",color:gold,bold:false},{text:" 投票环节已结束，现在对结果进行公布，得票最多的人是...",color:yellow,bold:false}]
execute if score manosaba:data voteT matches 2 as @a[scores={volume=3}] at @s run playsound manosaba:owl ambient @s ~ ~ ~ 0.6 1.0
execute if score manosaba:data voteT matches 2 as @a[scores={volume=2}] at @s run playsound manosaba:owl ambient @s ~ ~ ~ 0.4 1.0
execute if score manosaba:data voteT matches 2 as @a[scores={volume=1}] at @s run playsound manosaba:owl ambient @s ~ ~ ~ 0.2 1.0

#调用投票统计
execute if score manosaba:data voteT matches 1 run function manosaba:framework/tribunal/vote/vote_statistic

##组件尾

#bossbar
execute if score manosaba:data voteT matches 1 run bossbar set minecraft:vote visible false
#voteT自减
execute if score manosaba:data voteT matches 1.. run function manosaba:scoreboard/decrements/vote
#自调用
execute if score manosaba:data voteT matches 1.. run schedule function manosaba:framework/tribunal/vote/vote_progress 1s
