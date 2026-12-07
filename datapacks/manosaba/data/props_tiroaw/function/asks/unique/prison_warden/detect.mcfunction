
execute as @a[tag=using_monitor] unless predicate {\
    "condition":"entity_properties",\
    "entity":"this",\
    "predicate":{vehicle:{"type":"item_display"}}\
} run function props_tiroaw:effection/prison_warden/close_monitor

execute as @a[tag=using_monitor] run function props_tiroaw:regive/unique/prison_warden/eye_of_peison_warden

execute if entity @p[tag=using_monitor] run schedule function props_tiroaw:asks/unique/prison_warden/detect 2t