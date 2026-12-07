##自调用 10t

#score --
scoreboard players remove @e[type=item,tag=electric_grenade,scores={electric_grenadeT=1..}] electric_grenadeSound 1

#自调用
execute if entity @e[type=item,tag=electric_grenade,scores={electric_grenadeT=1..}] run schedule function props_myc:effection/common/electric_grenade/grenade_sound_minus 10t