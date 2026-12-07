##hangcheck success

#success temp tag (+)
tag @s add hang_success

#marker
execute as @s at @s run summon marker ~ ~ ~ {Tags:["hang_point","summon"]}

#num synchronize
execute as @s at @s run scoreboard players operation @n[type=marker,tag=summon,tag=hang_point] num = @s num

#func effect
execute as @a[scores={ready=1,dead=0}] if score @s num = @e[type=arrow,tag=hang_success,limit=1] num run function manosaba:framework/players/witchprog/ultra_check/suicide/method/hang/hang_effect

#kill
kill @s