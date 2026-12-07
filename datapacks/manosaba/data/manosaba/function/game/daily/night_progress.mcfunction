#夜晚开始
execute if score manosaba:data nightT matches 12 as @a[scores={ready=1,dead=0}] run attribute @s movement_speed base set 0
execute if score manosaba:data nightT matches 12 as @a[scores={ready=1,dead=0}] run attribute @s jump_strength base set 0

execute if score manosaba:data nightT matches 12 run effect give @a[scores={ready=1,dead=0}] darkness 13 0 true

execute if score manosaba:data nightT matches 10 run effect give @a[scores={ready=1,dead=0}] blindness 11 0 true

execute if score manosaba:data nightT matches 0..10 run title @a[scores={ready=1,dead=0}] subtitle [{text:">  ",color:red},{score:{name:"manosaba:data",objective:"nightT"},color:gray},{text:"  <",color:red}]
execute if score manosaba:data nightT matches 0..10 run title @a[scores={ready=1,dead=0}] title [{text:"等待天亮...",color:"#834895"}]
execute if score manosaba:data nightT matches 0..10 as @a[scores={Playing=0..1}] at @s run playsound ui.button.click ambient @s ~ ~ ~ 0.5 0.5

execute if score manosaba:data nightT matches 0 as @a[scores={ready=1,dead=0}] run attribute @s movement_speed base set 0.1
execute if score manosaba:data nightT matches 0 as @a[scores={ready=1,dead=0}] unless score @s punishPos matches 1.. run attribute @s jump_strength base set 0.42

execute if score manosaba:data nightT matches 0 run time set 0

##梦魇吊坠
execute if score manosaba:data nightT matches 8 as @a[scores={ready=1,dead=0,nightmared=1..}] run function props_myc:effection/common/nightmare_pendant/night_effect
execute if score manosaba:data nightT matches 0 as @a[scores={ready=1,dead=0,nightmared=1..}] run function props_myc:effection/common/nightmare_pendant/morning_effect

execute if score manosaba:data nightT matches -3 run stopsound @a[scores={Playing=0..1}]
execute if score manosaba:data nightT matches -3 as @a[scores={Playing=0..1,volume=3}] at @s run playsound manosaba:bg_morning ambient @s ~ ~ ~ 0.3
execute if score manosaba:data nightT matches -3 as @a[scores={Playing=0..1,volume=2}] at @s run playsound manosaba:bg_morning ambient @s ~ ~ ~ 0.2
execute if score manosaba:data nightT matches -3 as @a[scores={Playing=0..1,volume=1}] at @s run playsound manosaba:bg_morning ambient @s ~ ~ ~ 0.1

execute if score manosaba:data nightT matches -6 run function tasks:back_prison/door_operation/open_door
execute if score manosaba:data nightT matches -6 as @a[scores={dead=0,ready=1,health_operation=..-1}] run function manosaba:game/daily/injury_recovery
execute if score manosaba:data nightT matches -6 run schedule function tasks:task_frame/daily_task_start 30s replace

#scoreboard --
scoreboard players remove manosaba:data nightT 1

##结实天赋
execute if score manosaba:data nightT matches -6 as @a[scores={ready=1,dead=0,TalentSort=14},tag=talent14_triggered] run tellraw @s {"text":"* 你在剧痛中迷迷糊糊的睡去，上午遭受的疼痛似乎也没那么疼了...","color":"yellow"}
execute if score manosaba:data nightT matches -6 as @a[scores={ready=1,dead=0,TalentSort=14},tag=talent14_triggered] run tag @s remove talent14_triggered

##自调用
execute if score manosaba:data nightT matches -6.. run schedule function manosaba:game/daily/night_progress 1s