execute as @e[type=item_display,tag=laser] unless predicate {\
    "condition":"entity_properties",\
    "entity":"this",\
    "predicate":{vehicle:{"type":"arrow"}}\
} run function props_tiroaw:asks/unique/resonance_laser/bound_detect

execute if entity @e[type=item_display,tag=laser] run return run schedule function props_tiroaw:asks/unique/resonance_laser/land_detect 1t
scoreboard players reset * stuck_timer
kill @e[type=snowball]
