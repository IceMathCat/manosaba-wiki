#times
title @a times 10 70 20
#名字显示
$title @a title [{selector:"@a[scores={votedC=$(voteM)}]",color:red,bold:true}]

#score add
$execute if score manosaba:data finalvote matches 0 run scoreboard players add @a[scores={votedC=$(voteM)}] voteMS 1

#tag "votemax"(+)
$tag @a[scores={votedC=$(voteM)}] add votemax

#音效
execute as @a[scores={Playing=0..1,volume=3}] at @s run playsound manosaba:papapapa ambient @s ~ ~ ~ 0.3
execute as @a[scores={Playing=0..1,volume=2}] at @s run playsound manosaba:papapapa ambient @s ~ ~ ~ 0.2
execute as @a[scores={Playing=0..1,volume=1}] at @s run playsound manosaba:papapapa ambient @s ~ ~ ~ 0.1

#票型
tellraw @a [{text:"投票统计:",color:gold,bold:true,italic:false}]

#调用票型分析
#初始化
scoreboard players set manosaba:data anaNum 0
function manosaba:framework/tribunal/vote/vote_analysis/analysis_cycle

#票型尾
execute if entity @a[scores={ready=1,dead=0,vote=-22}] run tellraw @a [{text:"* ",color:white,bold:false,italic:false},{selector:"@a[scores={vote=-22}]",color:gold,bold:true,italic:false},{text:"  --->   ",color:yellow,bold:true,italic:false},{text:"弃票",color:red,bold:true,italic:false}]
$tellraw @a [{text:"最高得票: ",color:white,bold:false,italic:false},{selector:"@a[scores={votedC=$(voteM)}]",color:gold,bold:true,italic:false},{text:"  $(voteM) 票",color:yellow,bold:false,italic:true}]

