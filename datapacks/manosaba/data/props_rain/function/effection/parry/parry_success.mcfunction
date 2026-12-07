advancement revoke @s only props_rain:damage_parry

particle instant_effect ~ ~2 ~ 1 1 1 0 50 force
playsound block.amethyst_cluster.step master @a[distance=..5]
execute if score @s TalentSort matches 1 on attacker run function props_rain:effection/parry/parry_bonus

scoreboard players reset @s parry_time 
