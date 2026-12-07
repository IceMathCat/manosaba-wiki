
#存活人数统计
execute if score manosaba:data judgeT matches 93 run execute as @a[scores={ready=1,dead=0}] run scoreboard players add manosaba:data alive 1
#小鸟说话
execute if score manosaba:data judgeT matches 93 if entity @a[tag=votemax] run tellraw @a [{text:"[",color:gold,bold:false},{text:" 典狱长 ",color:white,bold:true},{text:"] ",color:gold,bold:false},{text:" 现在就请大家针对票选出的嫌疑人展开讨论吧",color:yellow,bold:false}]
execute if score manosaba:data judgeT matches 93 unless entity @a[tag=votemax] run tellraw @a [{text:"[",color:gold,bold:false},{text:" 典狱长 ",color:white,bold:true},{text:"] ",color:gold,bold:false},{text:" 现在就请大家继续讨论并选出嫌疑人吧",color:yellow,bold:false}]
execute if score manosaba:data judgeT matches 93 run execute as @a[scores={Playing=0..1,volume=3}] at @s run playsound manosaba:owl ambient @s ~ ~ ~ 0.6 1.0
execute if score manosaba:data judgeT matches 93 run execute as @a[scores={Playing=0..1,volume=2}] at @s run playsound manosaba:owl ambient @s ~ ~ ~ 0.4 1.0
execute if score manosaba:data judgeT matches 93 run execute as @a[scores={Playing=0..1,volume=1}] at @s run playsound manosaba:owl ambient @s ~ ~ ~ 0.2 1.0

##bossbar
#bossbar-visible
execute if score manosaba:data judgeT matches 90 run bossbar set judge players @a
execute if score manosaba:data judgeT matches 90 run bossbar set judge visible true
#bossbar-invisible
execute if score manosaba:data judgeT matches 1 run bossbar set judge visible false
#bossbar-value-mapping
execute store result bossbar judge value run scoreboard players get manosaba:data judgeT
#bossbar-color
execute if score manosaba:data judgeT matches 90 run bossbar set judge color green
execute if score manosaba:data judgeT matches 60 run bossbar set judge color yellow
execute if score manosaba:data judgeT matches 30 run bossbar set judge color red

#开始字幕
execute if score manosaba:data judgeT matches 90 run scoreboard players set manosaba:data jStitleT 200
execute if score manosaba:data judgeT matches 90 run function manosaba:framework/tribunal/first_judge/judge_title_start
##音乐选择
#stopsound
execute if score manosaba:data judgeT matches 90 run stopsound @a[scores={Playing=0..1}]
#judge
execute if score manosaba:data judgeT matches 90 if score manosaba:data alive matches 6.. as @a[scores={Playing=0..1,volume=3}] at @s run playsound manosaba:judge_quest voice @s ~ ~ ~ 0.3
execute if score manosaba:data judgeT matches 90 if score manosaba:data alive matches 6.. as @a[scores={Playing=0..1,volume=2}] at @s run playsound manosaba:judge_quest voice @s ~ ~ ~ 0.2
execute if score manosaba:data judgeT matches 90 if score manosaba:data alive matches 6.. as @a[scores={Playing=0..1,volume=1}] at @s run playsound manosaba:judge_quest voice @s ~ ~ ~ 0.1
#judge2
execute if score manosaba:data judgeT matches 90 if score manosaba:data alive matches 1..5 as @a[scores={Playing=0..1,volume=3}] at @s run playsound manosaba:judge_quest2 voice @s ~ ~ ~ 0.15
execute if score manosaba:data judgeT matches 90 if score manosaba:data alive matches 1..5 as @a[scores={Playing=0..1,volume=2}] at @s run playsound manosaba:judge_quest2 voice @s ~ ~ ~ 0.1
execute if score manosaba:data judgeT matches 90 if score manosaba:data alive matches 1..5 as @a[scores={Playing=0..1,volume=1}] at @s run playsound manosaba:judge_quest2 voice @s ~ ~ ~ 0.05
#存活人数重置
execute if score manosaba:data judgeT matches 80 run scoreboard players set manosaba:data alive 0

#结束字幕
execute if score manosaba:data judgeT matches 35 run scoreboard players set manosaba:data jEtitleT 200
execute if score manosaba:data judgeT matches 35 run function manosaba:framework/tribunal/first_judge/judge_title_end

#调用投票环节
execute if score manosaba:data judgeT matches 30 run function manosaba:framework/tribunal/vote/vote_start

#审判音乐终止
execute if score manosaba:data judgeT matches 1 run stopsound @a voice manosaba:judge_quest
execute if score manosaba:data judgeT matches 1 run stopsound @a voice manosaba:judge_quest2

#若未触发处刑，则调用自由辩论环节
execute if score manosaba:data judgeT matches 1 if score manosaba:data isExecuting matches 0 run schedule function manosaba:framework/tribunal/debate/debate_start 15s

#跳过初始化
execute if score manosaba:data judgeT matches 90 run function manosaba:interactive_props/effection/skip_reset
#计算跳过所需人数
execute if score manosaba:data judgeT matches 90 run function manosaba:interactive_props/effection/skip_condition_calc
#跳过检测
execute if score manosaba:data judgeT matches 35..89 run function manosaba:interactive_props/effection/skip_condition
#投票详细显示监听
execute if score manosaba:data judgeT matches 36..89 if entity @a[scores={ready=1,dead=0,skipvote_list=1}] run function manosaba:interactive_props/effection/skip_check
#可跳过状态关闭
execute if score manosaba:data judgeT matches 35 run scoreboard players set manosaba:data canSkip 0

#自减
execute if score manosaba:data judgeT matches 1.. run function manosaba:scoreboard/decrements/judge
#自调用
execute if score manosaba:data judgeT matches 1.. run schedule function manosaba:framework/tribunal/first_judge/judge_progress 1s