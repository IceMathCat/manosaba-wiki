
#19
execute if score manosaba:data start_displayT matches 19 run function manosaba:game/start_display/matches19

#饰品部分reset
execute if score manosaba:data start_displayT matches 18 run function manosaba:game/start_display/matches18

#定身所有人
execute if score manosaba:data start_displayT matches 17 as @a[scores={ready=1,dead=0}] run attribute @s movement_speed base set 0.0
execute if score manosaba:data start_displayT matches 17 as @a[scores={ready=1,dead=0}] run attribute @s jump_strength base set 0.0

#传送
execute if score manosaba:data start_displayT matches 16 run function manosaba:game/teleport/prison_tele_start
execute if score manosaba:data start_displayT matches 16 as @a[scores={ready=1,dead=0}] run attribute @s camera_distance base set 0
#text
execute if score manosaba:data start_displayT matches 15 run tellraw @a[scores={ready=1,dead=0}] [{text:"* ",color:white,italic:false},{text:" ...你是谁？",color:red,italic:true}]
execute if score manosaba:data start_displayT matches 15 as @a at @s run playsound entity.item.pickup ambient @s ~ ~ ~ 1 0.75

#尸体线索重置
execute if score manosaba:data start_displayT matches 15 run function manosaba:game/game_scene_reset

#身份分配 -role
execute if score manosaba:data start_displayT matches 12 run function manosaba:framework/players/role/role_assign/role_assign

#9
execute if score manosaba:data start_displayT matches 9 run function manosaba:game/start_display/matches9

#7
execute if score manosaba:data start_displayT matches 7 run function manosaba:game/start_display/matches7

#将玩家身份信息存入静态存储容器
execute if score manosaba:data start_displayT matches 6 run function manosaba:game/logs/role_log/head_cast/head_macro

#5 分配天赋
execute if score manosaba:data start_displayT matches 5 run function talent:start

#4 天赋msg1
execute if score manosaba:data start_displayT matches 4 as @a[scores={ready=1}] run function talent:api/descript/send/talent_msg1

#1 天赋msg2
execute if score manosaba:data start_displayT matches 1 as @a[scores={ready=1}] run function talent:api/descript/send/talent_msg2

#-2
execute if score manosaba:data start_displayT matches -2 run function manosaba:game/start_display/matches1

#text & sound
execute if score manosaba:data start_displayT matches -5 run function manosaba:game/prison_location_msg

#--
scoreboard players remove manosaba:data start_displayT 1
##自调用
execute if score manosaba:data start_displayT matches -5.. run schedule function manosaba:game/game_start_display 1s