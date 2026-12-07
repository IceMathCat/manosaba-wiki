#开始提示
    execute if score manosaba:data discussT matches 99 run tellraw @a [{text:"[",color:gold,bold:false},{text:" 典狱长 ",color:white,bold:true},{text:"] ",color:gold,bold:false},{text:" 现在你们有1分半的时间讨论出可能的嫌疑人",color:yellow,bold:false}]
    execute if score manosaba:data discussT matches 99 as @a[scores={Playing=0..1,volume=3}] at @s run playsound manosaba:owl ambient @s ~ ~ ~ 0.6 1.0
    execute if score manosaba:data discussT matches 99 as @a[scores={Playing=0..1,volume=2}] at @s run playsound manosaba:owl ambient @s ~ ~ ~ 0.4 1.0
    execute if score manosaba:data discussT matches 99 as @a[scores={Playing=0..1,volume=1}] at @s run playsound manosaba:owl ambient @s ~ ~ ~ 0.2 1.0

    execute if score manosaba:data discussT matches 96 run tellraw @a [{text:"[",color:gold,bold:false},{text:" 典狱长 ",color:white,bold:true},{text:"] ",color:gold,bold:false},{text:" 在讨论的最后30秒将进行一次投票",color:yellow,bold:false}]
    execute if score manosaba:data discussT matches 96 as @a[scores={Playing=0..1,volume=3}] at @s run playsound manosaba:owl ambient @s ~ ~ ~ 0.6 1.0
    execute if score manosaba:data discussT matches 96 as @a[scores={Playing=0..1,volume=2}] at @s run playsound manosaba:owl ambient @s ~ ~ ~ 0.4 1.0
    execute if score manosaba:data discussT matches 96 as @a[scores={Playing=0..1,volume=1}] at @s run playsound manosaba:owl ambient @s ~ ~ ~ 0.2 1.0

    execute if score manosaba:data discussT matches 93 run tellraw @a [{text:"[",color:gold,bold:false},{text:" 典狱长 ",color:white,bold:true},{text:"] ",color:gold,bold:false},{text:" 得票数最高的人将会成为下一阶段审问的嫌疑人",color:yellow,bold:false}]
    execute if score manosaba:data discussT matches 93 as @a[scores={Playing=0..1,volume=3}] at @s run playsound manosaba:owl ambient @s ~ ~ ~ 0.6 1.0
    execute if score manosaba:data discussT matches 93 as @a[scores={Playing=0..1,volume=2}] at @s run playsound manosaba:owl ambient @s ~ ~ ~ 0.4 1.0
    execute if score manosaba:data discussT matches 93 as @a[scores={Playing=0..1,volume=1}] at @s run playsound manosaba:owl ambient @s ~ ~ ~ 0.2 1.0

#调用讨论开始字幕
execute if score manosaba:data discussT matches 90 run function manosaba:framework/tribunal/discuss/discuss_title_start
#stopsound
execute if score manosaba:data discussT matches 91 run stopsound @a[scores={Playing=0..1}]
#sound
execute if score manosaba:data discussT matches 90 as @a[scores={Playing=0..1,volume=3}] at @s run playsound manosaba:conflict voice @s ~ ~ ~ 0.3
execute if score manosaba:data discussT matches 90 as @a[scores={Playing=0..1,volume=2}] at @s run playsound manosaba:conflict voice @s ~ ~ ~ 0.2
execute if score manosaba:data discussT matches 90 as @a[scores={Playing=0..1,volume=1}] at @s run playsound manosaba:conflict voice @s ~ ~ ~ 0.1

#first tip
execute if score manosaba:data discussT matches 85 as @a[scores={ready=1,dead=0,isTipTribunal=0}] run function manosaba:cue/tips/tribunal_tip

#调用讨论结束字幕
    execute if score manosaba:data discussT matches 35 run scoreboard players set manosaba:data dEtitleT 200
    execute if score manosaba:data discussT matches 35 run function manosaba:framework/tribunal/discuss/discuss_title_end

#调用投票组件
    execute if score manosaba:data discussT matches 30 run function manosaba:framework/tribunal/vote/vote_start

#调用审判环节
    execute if score manosaba:data discussT matches 1 run schedule function manosaba:framework/tribunal/first_judge/judge_start 15s

#音乐停止
    execute if score manosaba:data discussT matches 1 run stopsound @a voice manosaba:conflict

#跳过初始化
execute if score manosaba:data discussT matches 90 run function manosaba:interactive_props/effection/skip_reset
#计算跳过所需人数
execute if score manosaba:data discussT matches 90 run function manosaba:interactive_props/effection/skip_condition_calc
#跳过检测
execute if score manosaba:data discussT matches 35..89 run function manosaba:interactive_props/effection/skip_condition
#投票详细显示监听
execute if score manosaba:data discussT matches 36..89 if entity @a[scores={ready=1,dead=0,skipvote_list=1}] run function manosaba:interactive_props/effection/skip_check
#可跳过状态关闭
execute if score manosaba:data discussT matches 35 run scoreboard players set manosaba:data canSkip 0

#bossbar显示
execute if score manosaba:data discussT matches 1.. store result bossbar discuss value run scoreboard players get manosaba:data discussT
execute if score manosaba:data discussT matches 90 run bossbar set discuss color green
execute if score manosaba:data discussT matches 60 run bossbar set discuss color yellow
execute if score manosaba:data discussT matches 30 run bossbar set discuss color red
execute if score manosaba:data discussT matches 1 run bossbar set discuss visible false
#自减
execute if score manosaba:data discussT matches 1.. run function manosaba:scoreboard/decrements/discuss
#自调用
execute if score manosaba:data discussT matches 1.. run schedule function manosaba:framework/tribunal/discuss/discuss_progress 1s

