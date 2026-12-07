
#clue
execute if predicate manosaba:is_dropped_clue run tag @s add clue_tip
#weapon
execute if predicate manosaba:is_dropped_weapon run tag @s add weapon_dropping
execute if entity @s[tag=weapon_dropping] run schedule function manosaba:weapon/api/drop/drop_test 1t replace