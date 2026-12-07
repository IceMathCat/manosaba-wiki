advancement revoke @s only props:tarot
function props:effection/common/tarot/get_damage
execute if score @s TarotDamage matches ..7 run function props:effection/common/tarot/tarot
execute if score @s TarotDamage matches 7 run return 1
scoreboard players add @s TarotDamage 1
tag @s add UseTarot
schedule function props:regive/common/tarot/tarot 1t
