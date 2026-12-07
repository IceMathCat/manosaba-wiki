
#jstitle
execute if score manosaba:data inferT matches 90 run scoreboard players set manosaba:data jStitleT 200
execute if score manosaba:data inferT matches 90 run function manosaba:framework/tribunal/first_judge/judge_title_start
#jetitle
execute if score manosaba:data inferT matches 35 run scoreboard players set manosaba:data jEtitleT 200
execute if score manosaba:data inferT matches 35 run function manosaba:framework/tribunal/first_judge/judge_title_end

#stopsound
execute if score manosaba:data refuteT matches 60 run stopsound @a[scores={Playing=0..1}]
#music
execute if score manosaba:data inferT matches 90 as @a[scores={Playing=0..1,volume=3}] at @s run playsound manosaba:judge_infer voice @s ~ ~ ~ 0.3
execute if score manosaba:data inferT matches 90 as @a[scores={Playing=0..1,volume=2}] at @s run playsound manosaba:judge_infer voice @s ~ ~ ~ 0.2
execute if score manosaba:data inferT matches 90 as @a[scores={Playing=0..1,volume=1}] at @s run playsound manosaba:judge_infer voice @s ~ ~ ~ 0.1

##打断道具
#发放
execute if score manosaba:data inferT matches 75 as @a[scores={ready=1,dead=0},tag=!speeching] run function manosaba:interactive_props/give/interrupt
#回收
execute if score manosaba:data inferT matches 36 run clear @a coal\
    [custom_name=\
        [\
            {text:"◈ ",color:white,bold:false,italic:false},\
            {text:"打断",color:red,bold:true,italic:false},\
            {text:" ◈",color:white,bold:false,italic:false}\
        ],\
    lore=\
        [\
            {text:""},\
            {text:"手持右键以打断当前发言环节！",color:white,bold:false,italic:true},\
            {text:"进入属于你的打断发言环节",color:gray,bold:false,italic:true}\
        ],\
    item_model="manosaba:interrupt",\
    consumable=\
        {\
            consume_seconds:0,\
            animation:bow,\
            has_consume_particles:false,\
            sound:intentionally_empty\
        },\
    custom_data={"noDrop":1b}]

#调用投票组件
execute if score manosaba:data inferT matches 30 run function manosaba:framework/tribunal/vote/vote_start

#bossbar
execute if score manosaba:data inferT matches 1.. store result bossbar infer value run scoreboard players get manosaba:data inferT
#bossbar-color
execute if score manosaba:data inferT matches 90 run bossbar set infer color green
execute if score manosaba:data inferT matches 60 run bossbar set infer color yellow
execute if score manosaba:data inferT matches 30 run bossbar set infer color red
#bossbar invisible
execute if score manosaba:data inferT matches 1 run bossbar set infer visible false

#自减
execute if score manosaba:data inferT matches 1.. run function manosaba:scoreboard/decrements/infer
#自调用
execute if score manosaba:data inferT matches 1.. run schedule function manosaba:framework/tribunal/debate/acts/speech/infer/infer_progress 1s



