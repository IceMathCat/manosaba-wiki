execute as @a[scores={general_compute=1..}] run function props_tiroaw:effection/test/data_get

execute if entity @a[scores={general_compute=1..}] run schedule function api:explosion_motion_local/check/detect 1t