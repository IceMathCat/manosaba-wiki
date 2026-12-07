scoreboard players add manosaba:data alive 1
execute store result storage head:data num int 1 run scoreboard players get @s num
data modify storage head:data UUID set from entity @s UUID
function manosaba:game/logs/role_log/head_cast/cast_head_macro with storage head:data
