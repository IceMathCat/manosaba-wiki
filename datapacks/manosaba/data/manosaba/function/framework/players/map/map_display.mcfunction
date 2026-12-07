#times
execute as @a if predicate manosaba:handle_map run title @s times 0 10 5

#stop location title display
execute as @a if predicate manosaba:handle_map run scoreboard players set @s titleT 0

#subtitle clear
execute as @a if predicate manosaba:handle_map run title @s subtitle " "
#0
execute as @a[scores={ready=1,dead=0,map_display=0}] if predicate manosaba:handle_map run function manosaba:framework/players/map/mapb1f
#1
execute as @a[scores={ready=1,dead=0,map_display=1}] if predicate manosaba:handle_map run function manosaba:framework/players/map/map1f
#2
execute as @a[scores={ready=1,dead=0,map_display=2}] if predicate manosaba:handle_map run function manosaba:framework/players/map/map2f