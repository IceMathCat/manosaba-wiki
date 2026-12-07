
$execute as @s at @s positioned ^ ^ ^1 positioned ~ $(posY) ~ as @n[type=interaction,nbt={interaction:{player:$(UUID)}},tag=Corpse] on vehicle run tp @s ~ ~ ~
$execute at @s as @s positioned ^100 ^ ^1 as @n[type=interaction,nbt={interaction:{player:$(UUID)}},tag=Corpse] on vehicle run rotate @s facing ~ ~ ~

$execute as @n[type=interaction,nbt={interaction:{player:$(UUID)}},tag=Corpse] on vehicle if score @s bleed_stat matches 1.. run function manosaba:interaction/corpse/bleed