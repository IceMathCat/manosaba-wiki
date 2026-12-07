execute if score @s nnkRifleDamage matches 1.. run function props_skadi:effection/unique/nnk_rifle/nnk_rifle_bullet_flying
particle enchant ~ ~ ~ 0 0 0 0.02 0 force
particle soul_fire_flame ~ ~ ~ 0 0 0 0.02 0 force
particle mycelium ~ ~ ~ 0 0 0 0.02 0 force
execute if score @s nnkRifleDamage matches 1.. as @s at @s run function props_skadi:effection/unique/nnk_rifle/nnk_rifle_bullet_recursion
