## every 5tick progress

#狼队队友标
execute as @a[scores={ready=1,dead=0,role=2..3}] at @s run particle dust{color:[1.0,0.0,0.0],scale:1} ~ ~3.5 ~ 0 0 0 1.0 2 force @a[scores={role=2..3}]
#调试模式玩家标记
execute if entity @a[gamemode=creative,scores={isAdmin=1},team=noclib] run function manosaba:debug/see_player


#压力值非法值重置 (放进1s)
scoreboard players set @a[scores={witchProg=..-1}] witchProg 0

#尸体上报检测
execute if score manosaba:data judging matches 0 as @a[scores={dead=0,ready=1,corpse_report=1}] at @s run function manosaba:framework/corpse/corpse_discovered

#玩家数值显示
function manosaba:framework/players/always_title/assign

#调用伤害组件5t
function damage:dmg_every5t

#HPmax get
execute as @a[scores={ready=1,dead=0}] store result score @s HPmax run attribute @s max_health get
#HPsave = HPmax
execute as @a[scores={ready=1,dead=0}] if score @s HP = @s HPmax run scoreboard players operation @s HPsave = @s HP

#角色特殊效果
effect give @a[scores={ready=1,dead=0,role=3}] regeneration 3 255 true
effect give @a[scores={ready=1,dead=0,role=4}] regeneration 3 1 true

#effect give @a[scores={ready=1,dead=0,role=4}] resistance 3 0 true

##自调用
execute if score manosaba:data Gaming matches 1 run schedule function manosaba:game/game_progress_5t 5t