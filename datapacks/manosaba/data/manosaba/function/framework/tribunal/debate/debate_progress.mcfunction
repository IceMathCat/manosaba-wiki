
#初次小鸟介绍调用
execute if score manosaba:data debateT matches 906.. run function manosaba:framework/tribunal/debate/debate_warden_said

#小鸟讲话
execute if score manosaba:data debateT matches 903 run tellraw @a [{text:"[",color:gold,bold:false},{text:" 典狱长 ",color:white,bold:true},{text:"] ",color:gold,bold:false},{text:" 现在就请各位开始自由辩论吧",color:yellow,bold:false}]
execute if score manosaba:data debateT matches 903 run execute as @a[scores={Playing=0..1,volume=3}] at @s run playsound manosaba:owl ambient @s ~ ~ ~ 0.6 1.0
execute if score manosaba:data debateT matches 903 run execute as @a[scores={Playing=0..1,volume=2}] at @s run playsound manosaba:owl ambient @s ~ ~ ~ 0.4 1.0
execute if score manosaba:data debateT matches 903 run execute as @a[scores={Playing=0..1,volume=1}] at @s run playsound manosaba:owl ambient @s ~ ~ ~ 0.2 1.0

#sound-off
execute if score manosaba:data debateT matches 900 run stopsound @a[scores={Playing=0..1}]
#sound
execute if score manosaba:data debateT matches 900 run execute as @a[scores={Playing=0..1,volume=3}] at @s run playsound manosaba:conflict voice @s ~ ~ ~ 0.3
execute if score manosaba:data debateT matches 900 run execute as @a[scores={Playing=0..1,volume=2}] at @s run playsound manosaba:conflict voice @s ~ ~ ~ 0.2
execute if score manosaba:data debateT matches 900 run execute as @a[scores={Playing=0..1,volume=1}] at @s run playsound manosaba:conflict voice @s ~ ~ ~ 0.1


#bossbar
execute if score manosaba:data debateT matches 1.. store result bossbar debate value run scoreboard players get manosaba:data debateT
#bossbar-color
execute if score manosaba:data debateT matches 900 run bossbar set debate color green
execute if score manosaba:data debateT matches 600 run bossbar set debate color yellow
execute if score manosaba:data debateT matches 300 run bossbar set debate color red
#bossbar invisible
execute if score manosaba:data debateT matches 1 run bossbar set debate visible false

#讨论开始字幕
execute if score manosaba:data debateT matches 900 run scoreboard players set manosaba:data dStitleT 200
execute if score manosaba:data debateT matches 900 run function manosaba:framework/tribunal/discuss/discuss_title_start

#讨论结束字幕
execute if score manosaba:data debateT matches 9 run scoreboard players set manosaba:data dEtitleT 200
execute if score manosaba:data debateT matches 9 run function manosaba:framework/tribunal/discuss/discuss_title_end

#发放发言道具(first)
execute if score manosaba:data debateT matches 890 as @a[scores={ready=1,dead=0}] run function manosaba:interactive_props/give/speech
execute if score manosaba:data debateT matches 890 run scoreboard players set manosaba:data canSpeech 1

#超时小鸟说话
execute if score manosaba:data debateT matches 3..9 run function manosaba:framework/tribunal/debate/acts/overtime_warden_said

#超时投票调用
execute if score manosaba:data debateT matches 2 run function manosaba:framework/tribunal/debate/debate_overtime

#触发器监听
execute if score manosaba:data debateT matches 1.. run function manosaba:framework/tribunal/debate/acts/speech/trigger/speech_trigger
execute if score manosaba:data debateT matches 1.. run function manosaba:framework/tribunal/debate/acts/interrupt/trigger/interrupt_trigger

#跳过初始化
execute if score manosaba:data debateT matches 900 run function manosaba:interactive_props/effection/skip_reset
#计算跳过所需人数
execute if score manosaba:data debateT matches 900 run function manosaba:interactive_props/effection/skip_condition_calc
#跳过检测
execute if score manosaba:data debateT matches 10..899 run function manosaba:interactive_props/effection/skip_condition
#投票详细显示监听
execute if score manosaba:data debateT matches 11..899 if entity @a[scores={ready=1,dead=0,skipvote_list=1}] run function manosaba:interactive_props/effection/skip_check
#可跳过状态关闭
execute if score manosaba:data debateT matches 1 run scoreboard players set manosaba:data canSkip 0
#可发言状态关闭
execute if score manosaba:data debateT matches 1 run scoreboard players set manosaba:data canSpeech 0

#自减
execute if score manosaba:data debateT matches 1.. run scoreboard players remove manosaba:data debateT 1
#自调用
execute if score manosaba:data debateT matches 1.. run schedule function manosaba:framework/tribunal/debate/debate_progress 1s