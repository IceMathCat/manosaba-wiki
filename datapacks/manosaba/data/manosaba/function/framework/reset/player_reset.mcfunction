##player_pos
function manosaba:framework/reset/player_pos

##属性
attribute @s[gamemode=!creative] scale base set 1.0
attribute @s movement_speed base set 0.1
attribute @s attack_damage base set 1.0
attribute @s entity_interaction_range base set 3.0
attribute @s block_interaction_range base set 4.5
attribute @s attack_speed base set 4.0
attribute @s jump_strength base set 0.42
attribute @s max_health base set 20.0
attribute @s camera_distance base set 4.0
attribute @s armor_toughness base set 0
attribute @s gravity base set 0.08
attribute @s safe_fall_distance modifier remove damage:fall
attribute @s attack_damage modifier remove manosaba:role1
attribute @s attack_damage modifier remove survey:forbid_pvp
clear @s[gamemode=!creative]
#delay clear
tag @s[gamemode=!creative] add clear_bag
schedule function manosaba:framework/reset/player_clear_delay 1t
execute if score manosaba:data Gaming matches 0 run schedule function manosaba:framework/reset/ready_prop_delay 2t
effect clear @s[gamemode=!creative]
effect give @s regeneration 3 255 true

##出生点
spawnpoint @s[scores={isRegis=1}] -7 0 -198 0 0

##进度
advancement revoke @s everything
##积分榜
scoreboard players add @s isAdmin 0
#主界面音乐
scoreboard players add @s menuMT 0
scoreboard players set @s[scores={menuMT=1..}] menuMT 0
#魔法冷却
scoreboard players set @s cd1 0
scoreboard players set @s cd2 0
#死亡状态
scoreboard players set @s dead 0
#魔法种类
scoreboard players set @s MagicSort 0
#魔力值
scoreboard players set @s MP 0
scoreboard players set @s MPsave 0
#玩家编号
execute if score manosaba:data Gaming matches 0 run scoreboard players reset * num
scoreboard players set @s num 0
#游玩状态
execute if score manosaba:data Gaming matches 0 run scoreboard players reset * Playing
scoreboard players set @s Playing 0
scoreboard players set @s stressProb 0
scoreboard players set @s stressDebuff 0
scoreboard players set @s killerProb 0
scoreboard players set @s isAssignSkill 0
scoreboard players set @s map_display 0
scoreboard players set @s deadtest 0
scoreboard players set @s vote 0
scoreboard players set @s witchProg 0
scoreboard players set @s magic2 0
scoreboard players add @s volume 0
scoreboard players set @s[scores={volume=0}] volume 3
scoreboard players set @s undead 0
scoreboard players set @s isCompared 0
scoreboard players set @s votedC 0
scoreboard players set @s ready 0
scoreboard players set @s voteMS 0
scoreboard players set @s changevote 0
scoreboard players set @s speeched 0
scoreboard players set @s interrupted 0
scoreboard players set @s titleT 0
scoreboard players set @s role 0
scoreboard players set @s location 0
scoreboard players set @s taskNum 0
scoreboard players set @s taskType 0
scoreboard players add @s majoProb 0
scoreboard players set @s[scores={majoProb=0}] majoProb 1
scoreboard players set @s EditCorpse 0
scoreboard players set @s dwitchProg 0
scoreboard players set @s isLeave 0
scoreboard players set @s cereUnlock 0
scoreboard players set @s isRegis 1
scoreboard players set @s majoFinalize 0
scoreboard players set @s skip_vote 0
scoreboard players set @s specposX 0
scoreboard players set @s specposY 0
scoreboard players set @s specposZ 0
scoreboard players set @s beHurtT 0
scoreboard players set @s beKilledBy 0
scoreboard players set @s minigameScore 0
scoreboard players set @s offlineC 0
scoreboard players set @s gameSec 0
scoreboard players set @s hub 0
scoreboard players set @s tutorialT 0
scoreboard players set @s bloodyLvl 5
scoreboard players set @s bloodyDisplay 0
scoreboard players set @s bloodyT 0
execute if score manosaba:data dwitchProgMulti matches 1 run scoreboard players set @s dwitchProgMulti 1
execute if score manosaba:data dwitchProgMulti matches 2 run scoreboard players set @s dwitchProgMulti 2
execute if score manosaba:data dwitchProgMulti matches 3 run scoreboard players set @s dwitchProgMulti 3
execute unless score manosaba:data dwitchProgMulti matches 1..3 run scoreboard players set @s dwitchProgMulti 1
scoreboard players set @s player_scale 0

##ultra check
function manosaba:framework/players/witchprog/ultra_check/score/player_score_reset

##affinity
function manosaba:framework/players/affinity/score/affinity_reset

##tips
function manosaba:cue/reset

##weapon
function manosaba:weapon/player_reset

##triggers
execute as @s run trigger vote set 0
execute as @s run trigger changevote set 0
execute as @s run trigger speeched set 0
execute as @s run trigger interrupted set 0

#damage reset
function damage:damage_reset

#offline team
execute if score manosaba:data Gaming matches 1 run team join Disconnect @s

##队伍
execute unless score manosaba:data Gaming matches 1 run team leave @s

##标签
tag @s remove discover
tag @s remove votemax
tag @s remove speeching
tag @s remove interrupting
tag @s remove executed
tag @s remove murder
tag @s remove isExecuting
tag @s remove show_clue
tag @s remove gameSecsyn
tag @s remove BackHubDelay

#天赋
function talent:reset

#追溯指针cd重置
scoreboard players set @s compass_cd 0
