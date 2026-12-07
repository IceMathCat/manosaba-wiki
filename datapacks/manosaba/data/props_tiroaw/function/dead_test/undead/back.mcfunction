$tp @s @n[type=armor_stand,tag=$(num),tag=undead_mark]
$kill @e[type=armor_stand,tag=$(num),tag=undead_mark]
effect clear @a[tag=undead_effect] resistance
effect clear @a[tag=undead_effect] regeneration
schedule function props_tiroaw:dead_test/undead/damge 1t