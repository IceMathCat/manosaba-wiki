attribute @s minecraft:max_health base set 1
advancement grant @s only props_skadi:mirror_shard_status
advancement revoke @s only props_skadi:mirror_shard
tellraw @s {"text":"* 你绽开的伤口长出了玻璃纤维，然后，你整个人都变成了玻璃质的...","color":"yellow"}
execute at @s run playsound minecraft:block.glass.break player @a ~ ~ ~ 1 0
execute at @s run particle block{block_state:{Name:glass}} ~ ~ ~ 0.4 0.4 0.4 1 500