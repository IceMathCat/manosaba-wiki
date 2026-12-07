advancement revoke @s only talent:14_ability_sturdy/hurt

execute as @a unless entity @s[tag=talent14_triggered] if score @s TalentSort matches 14 if score @s Health matches ..5 run effect give @s resistance 2 4 false
execute as @a unless entity @s[tag=talent14_triggered] if score @s TalentSort matches 14 if score @s Health matches ..5 run effect give @s minecraft:instant_health 1 0 true
execute as @a unless entity @s[tag=talent14_triggered] if score @s TalentSort matches 14 if score @s Health matches ..5 at @s run playsound minecraft:entity.ghast.death player @a ~ ~ ~ 1 0.6
execute as @a unless entity @s[tag=talent14_triggered] if score @s TalentSort matches 14 if score @s Health matches ..5 at @s run playsound minecraft:entity.elder_guardian.curse player @a ~ ~ ~ 1 2
execute as @a unless entity @s[tag=talent14_triggered] if score @s TalentSort matches 14 if score @s Health matches ..5 run function props_tiroaw:api/health_operation/data_get {"data":-4}
execute as @a unless entity @s[tag=talent14_triggered] if score @s TalentSort matches 14 if score @s Health matches ..5 run tag @s add talent14_triggered