scoreboard players set @a immolate -1
scoreboard players set @a health_operation 0
scoreboard players set @a attack_cooling 0
scoreboard players set @a luminol_timer 125

execute as @a run trigger rebrith set 0

tag @a remove cane_given
tag @a remove murder
tag @a remove using_monitor
tag @a remove katana
tag @a remove using_stone
tag @a remove stone_attack
tag @a remove Hb
kill @e[tag=monitor]
kill @e[tag=body_mark]
kill @e[type=item_display,scores={num=1..}]

execute as @a run attribute @s max_health modifier remove health_set

function supplies:supply_frame/chest/container_reset
schedule function manosaba:interaction/door/door_reset 20s
#awa