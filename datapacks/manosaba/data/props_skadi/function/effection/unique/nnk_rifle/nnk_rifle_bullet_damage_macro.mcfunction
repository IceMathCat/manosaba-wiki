$damage @s $(damage) player_attack by @a[tag=nnk_rifle,limit=1]
$particle minecraft:enchanted_hit ~ ~1 ~ 0.5 0.5 0.5 0.01 $(damage) force
$particle minecraft:enchanted_hit ~ ~1 ~ 0.5 0.5 0.5 0.01 $(damage) force
$particle minecraft:enchanted_hit ~ ~1 ~ 0.5 0.5 0.5 0.01 $(damage) force
$particle minecraft:enchanted_hit ~ ~1 ~ 0.5 0.5 0.5 0.01 $(damage) force
playsound minecraft:item.shield.break player @a ~ ~ ~ 1 0
playsound minecraft:entity.player.attack.crit player @a ~ ~ ~ 1 1.5