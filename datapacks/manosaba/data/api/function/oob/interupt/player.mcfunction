#say 1

$tp @p[nbt={UUID:$(UUID)}] @s

$execute as @p[nbt={UUID:$(UUID)}] run function api:oob/interupt/interupt_effect with storage api:oob
