tag @s remove oob

$execute if entity @p[tag=attack_from] run return run damage @s $(health) minecraft:player_attack by @p[tag=attack_from]
$damage @s $(health) starve