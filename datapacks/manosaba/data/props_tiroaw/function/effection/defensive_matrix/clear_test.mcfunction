execute store result score #props_tiroaw using_time run time query gametime
scoreboard players operation @a[tag=defenced] last_using_time -= #props_tiroaw using_time
execute as @a[tag=defenced,scores={last_using_time=..-2}] run function props_tiroaw:effection/defensive_matrix/matrix_clear

execute if entity @a[tag=defenced] run schedule function props_tiroaw:effection/defensive_matrix/clear_test 1t replace