
execute as @a if score @s luminol_timer matches ..124 at @s run particle glow_squid_ink ~ ~1.5 ~ 0.3 0.6 0.3 0.01 1
execute as @a if score @s luminol_timer matches ..124 run scoreboard players add @s luminol_timer 1

execute if entity @a[scores={luminol_timer=..124}] run schedule function props_tiroaw:effection/luminol/remove_detect 1t