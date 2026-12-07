playsound minecraft:entity.wither.hurt player @a ~ ~ ~ 0.2 1.2
execute unless score manosaba:data judge_start matches 1 run damage @s 1 out_of_world
advancement revoke @s only props_skadi:incorporeity_damage_check