advancement revoke @s only magics:21_eye/magic21b
execute unless score @s MagicSort matches 21 run return fail
schedule function magics:magic_regive/21_eye/magic21b_regive 1t
tag @s add regive21b

#execute if entity @s[scores={MP=90..,cd2=0}] if entity @e[type=player,tag=eye_insight,limit=1] run function magics:effection/21_eye/magic21b
execute if entity @s[scores={MP=90..,cd2=0}] run function magics:effection/21_eye/magic21b
