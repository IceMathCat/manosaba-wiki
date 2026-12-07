##正在游戏中玩家

#庭审环节
execute if score manosaba:data judge_start matches 1 run title @a[scores={ready=1,dead=0,Playing=1,isLeave=1}] subtitle [{text:"你于庭审阶段离线，已自动离开对局",color:gray}]
execute if score manosaba:data judge_start matches 1 run title @a[scores={ready=1,dead=0,Playing=1,isLeave=1}] title [{text:"⚠ 注意 ⚠",color:red,bold:true}]
execute if score manosaba:data judge_start matches 1 as @a[scores={ready=1,dead=0,Playing=1,isLeave=1}] run function manosaba:framework/reset/player_reset_playing

#游戏玩家计算离线间隙
execute as @a[scores={ready=1,dead=0,Playing=1,isLeave=1}] run function manosaba:game/offline_reset/calc/calc_offlinegap

##小游戏重置 (Playing=2)
execute as @a[scores={isLeave=1,Playing=2}] run function #minigames:player_reset
##玩家组件重置
execute as @a[scores={isLeave=1,Playing=0},gamemode=adventure] run function manosaba:framework/reset/player_reset
scoreboard players set * isLeave 1
scoreboard players set @a isLeave 0
