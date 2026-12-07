##data

##team 


##players
effect clear @a
scoreboard players set @a magic6_PT 0
scoreboard players set @a strplus 0
scoreboard players set @a curse_mark 0
execute as @a run attribute @s movement_speed modifier remove magic_4a
execute as @a run attribute @s movement_speed modifier remove magic_4b
execute as @a run attribute @s scale modifier remove magic_4b
execute as @a run attribute @s max_absorption modifier remove minecraft:magic_6a_defend
execute as @a run attribute @s attack_damage modifier remove minecraft:magic_6a_attack
execute as @a run attribute @s minecraft:attack_knockback modifier remove magic_13a_knockback
execute as @a run attribute @s minecraft:attack_damage modifier remove magic_13a_damage
execute as @a run attribute @s minecraft:attack_knockback modifier remove magic_13b_knockback
execute as @a run attribute @s minecraft:attack_damage modifier remove magic_13b_damage
execute as @a run attribute @s minecraft:gravity base reset

execute as @a run attribute @s minecraft:max_health modifier remove vp_1
execute as @a run attribute @s minecraft:max_health modifier remove vp_2
execute as @a run attribute @s minecraft:max_health modifier remove vp_3
execute as @a run attribute @s minecraft:max_health modifier remove vp_4
execute as @a run attribute @s minecraft:max_health modifier remove vp_5

execute as @a run attribute @s minecraft:max_health modifier remove nvp

execute as @a run attribute @s minecraft:max_health modifier remove eye_curse_health
execute as @a run attribute @s minecraft:block_interaction_range modifier remove magic_23b
execute as @a run attribute @s minecraft:entity_interaction_range modifier remove magic_23b
scoreboard players reset @a eye_curse_count
scoreboard players set @a magic6a_times 0
scoreboard players reset @a reflect5_time
scoreboard players reset @a vampire_rank


##others
kill @e[type=cat,tag=4b_cat]
kill @e[type=slime,tag=7a_slime]
kill @e[type=marker,tag=magic10a_firework]
kill @e[type=marker,tag=magic10b_firework]
kill @e[type=marker,tag=magic11a_ash]
kill @e[type=block_display,tag=magic11b_spirit_ash]
kill @e[type=block_display,tag=magic12a_circle]
kill @e[type=marker,tag=swap_target_pos]
kill @e[type=marker,tag=swap_user_pos]
kill @e[type=block_display,tag=magic18a_broom]
kill @e[type=block_display,tag=magic18b_circle]
kill @e[type=marker,tag=magic22a_orb]
kill @e[type=armor_stand,tag=portal24_point]

##schedules
schedule clear magics:effection/1_ice/magic1b_over
schedule clear magics:effection/2_doctor/magic2a_clear
schedule clear magics:effection/2_doctor/magic2a_tick
schedule clear magics:effection/2_doctor/magic2b_over
schedule clear magics:effection/2_doctor/magic2b_tick
schedule clear magics:effection/4_cat/magic4a_speed
schedule clear magics:effection/4_cat/magic4b_end
schedule clear magics:effection/4_cat/magic4b_tick
schedule clear magics:dead_test/dead_effection/undead
#schedule clear magics:effection/5_witch/magic5a_mp
schedule clear magics:effection/6_listen/magic6a_20tick

schedule clear magics:effection/7_fire_control/effect/tick
schedule clear magics:effection/10_firework/magic10a_tick
schedule clear magics:effection/10_firework/magic10b_tick
schedule clear magics:effection/11_ash/magic11a_tick
schedule clear magics:effection/11_ash/magic11b_tick
schedule clear magics:effection/12_charge/magic12a_tick
schedule clear magics:effection/13_power/magic13a_tick
schedule clear magics:effection/20_ghost/magic20a_fire
schedule clear magics:effection/16_fly/magic16b_end
schedule clear magics:effection/16_fly/magic16b_end_check
schedule clear magics:effection/17_vampire/magic17b_20_ticks
schedule clear magics:effection/18_spark/magic18a_tick
schedule clear magics:effection/18_spark/magic18b_fire
schedule clear magics:effection/22_red/magic22a_tick
schedule clear magics:effection/22_red/magic22b_enable
schedule clear magics:effection/23_reach/magic23b_end
schedule clear magics:effection/24_portal/magic24_tick



##Tags
tag @s remove ghost_a_effect
tag @a remove regive_unlock15
tag @a remove magic14_act
tag @a remove regive15a
tag @a remove regive15b
tag @a remove 15a
tag @a remove curse_caster
tag @e remove curse_target
tag @a remove regive_unlock16
tag @a remove regive16a
tag @a remove regive16b
tag @a remove fly_caster
tag @a remove fly_target_end
tag @e remove fly_target
tag @a remove regive_unlock1
tag @a remove regive1a
tag @a remove regive1b
tag @a remove 1b
tag @a remove 1b2
tag @a remove regive_unlock2
tag @a remove regive2a
tag @a remove regive2b
tag @a remove 2b
tag @a remove magic2b
tag @a remove regive_unlock3
tag @a remove regive3a
tag @a remove regive3b
tag @a remove regive3c
tag @a remove 3b
tag @a remove regive_unlock4
tag @a remove regive4a
tag @a remove regive4b
tag @a remove 4a
tag @a remove 4b
tag @a remove 5a
tag @a remove magic6a_listening

tag @a remove undead
tag @a remove regive_unlock5
tag @a remove regive5a
tag @a remove regive5b
tag @a remove 6a_attack
tag @a remove 6a_defend
tag @a remove regive6a
tag @a remove regive6b
tag @a remove 7a
tag @a remove 7b
tag @a remove magic7
tag @a remove regive7a
tag @a remove regive7b
tag @a remove regive_unlock9
tag @a remove regive9a
tag @a remove regive9b
tag @a remove cast_user
tag @a remove swap_user
tag @e remove swap_target
tag @a remove regive_unlock10
tag @a remove regive10a
tag @a remove regive10b
tag @a remove magic11a_ash_user
tag @a remove regive_unlock11
tag @a remove regive11a
tag @a remove regive11b
tag @a remove regive_unlock12
tag @a remove regive12a
tag @a remove regive12b
tag @e remove firework_caster
tag @a remove regive_unlock13
tag @a remove regive13a
tag @a remove regive13b
tag @a remove power13a
tag @a remove power13b
tag @a remove regive_unlock17
tag @a remove regive17a
tag @a remove regive17b
tag @a remove magic17b_vping
tag @a remove magic17b_vping_end
tag @a remove regive_unlock18
tag @a remove regive18a
tag @a remove regive18b
tag @a remove spark_caster
tag @e remove spark_target
tag @e remove spark_hit
kill @e[type=block_display,tag=magic18a_broom]
kill @e[type=block_display,tag=magic18b_circle]
tag @a remove regive_unlock20
tag @a remove regive20a
tag @a remove regive20b
tag @a remove ghost_caster
tag @e remove ghost_target
tag @a remove regive_unlock21
tag @a remove regive21a
tag @a remove regive21b
tag @a remove eye_caster
tag @e remove eye_insight
tag @a remove regive_unlock22
tag @a remove regive22a
tag @a remove regive22b
tag @a remove 22a_caster
tag @a remove 22b_caster
tag @a remove magic22b_disabled
kill @e[type=marker,tag=magic22a_orb]
tag @a remove regive_unlock23
tag @a remove regive23a
tag @a remove regive23b
tag @a remove reach23b_active
tag @a remove portal24_active
tag @a remove portal24_casting
tag @a remove reflect5_teleport_back_warning