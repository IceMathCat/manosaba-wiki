advancement revoke @s only props_songbing:gungnir_ask
function props_songbing:effection/gungnir/get_damage
scoreboard players add @s gun_damage 1
execute if score @s gun_damage matches ..12 run function props_songbing:regive/common/gungnir/gungnir
execute if score @s gun_damage matches 12 run return 1
schedule function props_songbing:regive/common/gungnir/gungnir 1t



