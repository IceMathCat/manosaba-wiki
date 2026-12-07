schedule function talent:effection/7_ability_vacumm/test 1t replace
execute as @a if score @s TalentSort matches 7 run function talent:effection/7_ability_vacumm/effect
execute as @a[scores={TalentSort=7,vacumm_cd=0},tag=vacummcd] at @s run function talent:effection/7_ability_vacumm/playsound
scoreboard players remove @a[scores={vacumm_cd=1..,TalentSort=7}] vacumm_cd 1

