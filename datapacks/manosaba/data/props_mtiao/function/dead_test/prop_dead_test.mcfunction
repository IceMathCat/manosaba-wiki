##返回值为1视为未通过阻止死亡检测   返回值为0时中断死亡检测判定
tag @s[tag=vampire] remove vampire
scoreboard players set @s ArrowCount 0

#天赋得分重置
scoreboard players set @s TalentSort 0

#玩家属性重置
attribute @s[gamemode=!creative] scale base set 1.0
attribute @s movement_speed base set 0.1
attribute @s attack_damage base set 1.0
attribute @s entity_interaction_range base set 3.0
attribute @s block_interaction_range base set 4.5
attribute @s armor_toughness base set 0
attribute @s attack_speed base set 4.0
attribute @s jump_strength base set 0.42
attribute @s max_health base set 20.0
attribute @s camera_distance base set 4.0
attribute @s gravity base set 0.08


#天赋5得分重置
scoreboard players set @s gourmet_range 0
scoreboard players set @s gourmet_speed 0
scoreboard players set @s gourmet_attack 0
scoreboard players set @s gourmet_health 0
#天赋12得分重置
scoreboard players set @s accessories_num 0
scoreboard players set @s accessories_numOld 0
#talent 14
scoreboard players set @s panic 0
advancement revoke @s only talent:14_ability_ward/ready
#talent 23
schedule clear talent:effection/23_ability_narcolepsy/hallucination
schedule clear talent:effection/23_ability_narcolepsy/scatter







return 1
