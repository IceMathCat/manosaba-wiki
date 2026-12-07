#adv reset
advancement revoke @s only props_myc:ceremonial
#unlock check
execute if score @s cereUnlock matches 0 run return 0
#tag(+)
tag @s add cere_sword_give
#attribute atk speed
attribute @s attack_speed base set 100
#schedule
schedule function props_myc:effection/unique/ceremonial/ceremonial_actived 1t