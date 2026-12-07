
$execute as @e[type=mannequin,tag=body_mark,nbt={last_hurt_by_player:$(UUID),last_hurt_by_player_memory_time:100}] at @s run function api:oob/interupt/mannequin with entity @s
