##调查阶段进程-自调用

##bossbar init
#bossbar-visible
execute if score manosaba:data surveyT matches 260 run bossbar set survey players @a
execute if score manosaba:data surveyT matches 260 run bossbar set survey visible true
#bossbar-invisible
execute if score manosaba:data surveyT matches 1 run bossbar set survey visible false
#bossbar-value-mapping
execute store result bossbar survey value run scoreboard players get manosaba:data surveyT
#bossbar-color
execute if score manosaba:data surveyT matches 181..260 run bossbar set survey color green
execute if score manosaba:data surveyT matches 91..180 run bossbar set survey color yellow
execute if score manosaba:data surveyT matches 1..90 run bossbar set survey color red

#music start
execute if score manosaba:data surveyT matches 235 as @a[scores={volume=3}] at @s run playsound manosaba:bg_gloomy ambient @s ~ ~ ~ 0.3
execute if score manosaba:data surveyT matches 235 as @a[scores={volume=2}] at @s run playsound manosaba:bg_gloomy ambient @s ~ ~ ~ 0.2
execute if score manosaba:data surveyT matches 235 as @a[scores={volume=1}] at @s run playsound manosaba:bg_egloomy ambient @s ~ ~ ~ 0.1

#跳过初始化
execute if score manosaba:data surveyT matches 235 run function manosaba:interactive_props/effection/skip_reset
#计算跳过所需人数
execute if score manosaba:data surveyT matches 235 run function manosaba:interactive_props/effection/skip_condition_calc
#跳过检测
execute if score manosaba:data surveyT matches 1..234 run function manosaba:interactive_props/effection/skip_condition
#投票详细显示监听
execute if score manosaba:data surveyT matches 4..234 if entity @a[scores={ready=1,dead=0,skipvote_list=1}] run function manosaba:interactive_props/effection/skip_check
#可跳过状态关闭
execute if score manosaba:data surveyT matches 1 run scoreboard players set manosaba:data canSkip 0

#禁刀
#forbid pvp
execute if score manosaba:data surveyT matches 235 as @a[scores={ready=1,dead=0}] run attribute @s attack_damage modifier add survey:forbid_pvp -999.9 add_value
#text 
execute if score manosaba:data surveyT matches 235 run tellraw @a [{text:"*  "},{text:"调查阶段保护机制已生效，当前阶段无法进行直接攻击行为！",color:green}]
#unforbid pvp
execute if score manosaba:data surveyT matches 1 as @a[scores={ready=1,dead=0}] run attribute @s attack_damage modifier remove survey:forbid_pvp

##progress end
#调用审判庭组件
execute if score manosaba:data surveyT matches 1 run function manosaba:framework/tribunal/tribunal_start
#清理已发现尸体
execute if score manosaba:data surveyT matches 1 as @e[type=mannequin,team=Corpse_discovered] at @s run tp @s ~ ~-100 ~
execute if score manosaba:data surveyT matches 1 run kill @e[type=mannequin,team=Corpse_discovered]
execute as @e[type=interaction,tag=Corpse] unless predicate {\
    "condition":"entity_properties",\
    "entity":"this",\
    "predicate":{vehicle:{"type":"mannequin"}}\
} run kill @s

#surveyT --
scoreboard players remove manosaba:data surveyT 1
#cycle
execute if score manosaba:data surveyT matches 1.. run schedule function manosaba:framework/corpse/survey_progress 1s