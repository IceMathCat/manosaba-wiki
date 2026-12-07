

$execute at @s if entity @n[type=interaction,nbt={interaction:{player:$(UUID)}},tag=Corpse] run tag @s add carrying
$execute at @s as @n[type=interaction,nbt={interaction:{player:$(UUID)}},tag=Corpse] on vehicle run attribute @s gravity base set 0

function manosaba:interaction/corpse/carry_detect