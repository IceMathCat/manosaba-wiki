advancement revoke @s only props_tiroaw:blow
clear @s minecraft:oxeye_daisy 1
scoreboard players set @s blow_tick 1000
execute rotated as @s positioned ^ ^ ^1.5 run particle minecraft:firefly ~ ~1.5 ~ 0 0.5 0 1 100 force @a
effect give @a weakness 50 50 true
function props_tiroaw:give/unique/dandelion/bare_dandelion
function props_tiroaw:effection/dandelion/cherry_rain