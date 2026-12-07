#storage
execute store result storage magic:data sort int 1.0 run scoreboard players get @s MagicSort
execute store result storage magic:data num int 1.0 run scoreboard players get @s num
#props assign
execute as @s run function manosaba:framework/players/magic/magic_a_give_macro with storage magic:data

#storage clear
data remove storage magic:data sort
data remove storage magic:data num