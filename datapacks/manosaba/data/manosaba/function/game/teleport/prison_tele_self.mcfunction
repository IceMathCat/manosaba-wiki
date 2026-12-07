#num storage
execute store result storage tele:num num int 1.0 run scoreboard players get @s num

#macro func
function manosaba:game/teleport/prison_tele_self_macro with storage tele:num

#storage clear
data remove storage tele:num num
