tag @a remove be_attacked
$execute as @a[nbt={last_hurt_by_player:$(UUID),last_hurt_by_player_memory_time:100}] run tag @s add be_attacked
