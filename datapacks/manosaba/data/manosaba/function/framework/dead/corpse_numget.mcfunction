#storage
execute store result storage corpse:num num int 1.0 run scoreboard players get @s num
function manosaba:framework/dead/corpse_rename with storage corpse:num

#storage clear
data remove storage corpse:num num