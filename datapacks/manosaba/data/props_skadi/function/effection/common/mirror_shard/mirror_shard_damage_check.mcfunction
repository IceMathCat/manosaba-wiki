damage @s 2 thorns
advancement revoke @s only props_skadi:mirror_shard_damage_check
execute at @s run playsound minecraft:block.glass.break player @a ~ ~ ~ 1 0
execute at @s run particle block{block_state:{Name:glass}} ~ ~ ~ 0.4 0.4 0.4 1 500