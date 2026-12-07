$scoreboard players set @p[scores={num=$(num)}] dead 0
$scoreboard players set @p[scores={num=$(num)}] ready 1
$tp @p[scores={num=$(num)}] @e[limit=1,tag=reborn_point]
tag @e[tag=reborn_point] remove reborn_point
$gamemode adventure @p[scores={num=$(num)}]
$execute as @p[scores={num=$(num)}] run function props_tiroaw:give/unique/dandelion/dandelion_seed