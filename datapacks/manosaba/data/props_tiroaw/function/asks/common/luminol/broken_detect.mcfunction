
execute as @e[type=item_display,tag=luminol] unless predicate {\
    "condition":"entity_properties",\
    "entity":"this",\
    "predicate":{vehicle:{"type":"splash_potion"}}\
} at @s as @a[distance=..3,scores={ready=1,dead=0,bloodyLvl=..4}] run function props_tiroaw:effection/luminol/effect

execute as @e[type=item_display,tag=luminol] unless predicate {\
    "condition":"entity_properties",\
    "entity":"this",\
    "predicate":{vehicle:{"type":"splash_potion"}}\
} run kill @s

execute if entity @e[type=item_display,tag=luminol] run schedule function props_tiroaw:asks/common/luminol/broken_detect 1t
