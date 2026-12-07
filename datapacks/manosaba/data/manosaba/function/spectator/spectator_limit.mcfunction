
#no value bypass
execute if score @s specposX matches 0 if score @s specposY matches 0 if score @s specposZ matches 0 run return fail
#noclib bypass
execute if entity @s[team=noclib] run return fail

#pos record value get
execute store result storage spec:tele posX float 0.01 run scoreboard players get @s specposX
execute store result storage spec:tele posY float 0.01 run scoreboard players get @s specposY
execute store result storage spec:tele posZ float 0.01 run scoreboard players get @s specposZ

#func macro
execute as @s rotated as @s run function manosaba:spectator/spectator_limit_macro with storage spec:tele

#storage reset
# data remove storage spec:tele posX
# data remove storage spec:tele posY
# data remove storage spec:tele posZ