
##>属于游戏进程的函数项↓

#动态提示检测
function manosaba:cue/condition_test

#tips冷却自减
function manosaba:cue/cooldown_decrement

#时间戳
scoreboard players add manosaba:data gameSec 1
#玩家同步时间戳
scoreboard players add @a[scores={ready=1,dead=0}] gameSec 1

execute as @a[scores={ready=1,dead=0}] at @s as @e[type=item,distance=..8,nbt={Item:{components:{"minecraft:custom_data":{surveyable:1b}}}}] run tag @s add clue_tip

#线索道具高亮
execute as @e[type=item,tag=clue_tip] at @s run particle electric_spark ~ ~0.35 ~ 0.15 0.15 0.15 0.2 4 force @a[distance=..10]
#weapon
execute as @e[type=item_display,tag=weapon_display] at @s positioned ~ ~0.25 ~ run particle electric_spark ~ ~ ~ 0 0 0 1 0 force @a[distance=..6]
execute as @e[type=item_display,tag=weapon_display,tag=weaponCost2] at @s positioned ~ ~0.25 ~ run particle dust{color:[0.2,1.0,0.2],scale:1.5} ~ ~ ~ 0 0 0 0.2 0 force @a[distance=..6,scores={role=2..4}]
execute as @e[type=item_display,tag=weapon_display,tag=weaponCost3] at @s positioned ~ ~0.25 ~ run particle dust{color:[0.2,0.2,1.0],scale:1.5} ~ ~ ~ 0 0 0 0.2 0 force @a[distance=..6,scores={role=2..4}]
execute as @e[type=item_display,tag=weapon_display,tag=weaponCost4] at @s positioned ~ ~0.25 ~ run particle dust{color:[1.0,0.35,1.0],scale:1.5} ~ ~ ~ 0 0 0 0.2 0 force @a[distance=..6,scores={role=2..4}]
execute as @e[type=item_display,tag=weapon_display,tag=weaponCost5] at @s positioned ~ ~0.25 ~ run particle dust{color:[1.0,1.0,0.1],scale:1.5} ~ ~ ~ 0 0 0 0.2 0 force @a[distance=..6,scores={role=2..4}]

#companionT add
function manosaba:framework/players/affinity/main/plus/companion/companion_test

#ready add 0
scoreboard players add @a ready 0

#未参与游戏观战道具 / 死亡玩家
execute as @a[gamemode=adventure,scores={ready=0,dead=0,Playing=0},team=!noclib] unless items entity @s hotbar.4 book run function manosaba:framework/players/inventory/inv_noplaying
execute as @a[gamemode=adventure,scores={ready=1,dead=1,Playing=0..1},team=!noclib] unless items entity @s hotbar.4 book run function manosaba:framework/players/inventory/inv_noplaying

# #尸体编辑合法性检
execute as @a[scores={ready=1,dead=0,EditCorpse=1..}] at @s unless entity @n[type=mannequin,tag=Corpse,distance=..3] run function manosaba:framework/corpse/relic/leave_range/leave_clear

#场景交互点粒子
execute as @e[type=armor_stand,tag=sceneP] at @s run particle composter ~ ~ ~ 0 0 0 1 0 force

#追溯指针cd
execute as @a[scores={compass_cd=1..}] run scoreboard players remove @s compass_cd 1

#自调用
execute if score manosaba:data Gaming matches 1 run schedule function manosaba:game/game_progress_1s 1s
