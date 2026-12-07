
execute as @e[type=mannequin,tag=body_mark] run function api:oob/interupt/mannequin

execute as @e[type=mannequin,tag=body_mark] run function api:oob/sound/player_detect

execute if entity @e[type=mannequin,tag=body_mark] run schedule function api:oob/detect 7t
