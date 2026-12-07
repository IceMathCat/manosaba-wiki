execute as @a if score @s TalentSort matches 7 if score @s vacumm_cd matches 1.. run return 0
execute as @a if score @s TalentSort matches 7 unless predicate manosaba:is_sneaking run return 0
execute as @a if score @s TalentSort matches 7 if score @s vacumm_active matches 100.. run function talent:effection/7_ability_vacumm/cooldown

execute as @a at @s if score @s[scores={vacumm_cd=0}] TalentSort matches 7 run particle ominous_spawning ~ ~2 ~ 0 0 0 10 10 force @a

execute as @a[scores={TalentSort=7}] at @s if entity @a[distance=..5,scores={MP=..20}] run function talent:effection/7_ability_vacumm/cooldown

execute as @a at @s if score @s[scores={vacumm_cd=0}] TalentSort matches 7 run scoreboard players remove @a[distance=..5] MP 2
execute as @a at @s if score @s TalentSort matches 7 if score @s vacumm_cd matches 0 run execute as @a[distance=..5] run scoreboard players add @a[scores={TalentSort=7}] consume_MP 2

execute as @a at @s if score @s[scores={vacumm_cd=0}] TalentSort matches 7 run scoreboard players remove @a[distance=..5] MP 1
execute as @a at @s if score @s TalentSort matches 7 if score @s vacumm_cd matches 0 run execute as @a[distance=..5] run scoreboard players add @a[scores={TalentSort=7}] consume_MP 1

execute as @a if score @s TalentSort matches 7 run scoreboard players add @s vacumm_active 1
schedule function talent:effection/7_ability_vacumm/effect 1t