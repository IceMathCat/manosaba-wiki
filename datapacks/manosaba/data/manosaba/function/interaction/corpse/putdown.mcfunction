tag @s remove carrying
$execute at @s as @n[type=interaction,nbt={interaction:{player:$(UUID)}},tag=Corpse] on vehicle run attribute @s gravity base set 0.08
$execute at @s as @n[type=interaction,nbt={interaction:{player:$(UUID)}},tag=Corpse] on vehicle run tp @s ~ ~ ~

$execute as @e[type=interaction,nbt={interaction:{player:$(UUID)}},tag=Corpse,distance=..15] run data remove entity @s interaction