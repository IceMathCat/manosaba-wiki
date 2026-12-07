
execute as @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{noDrop:1b}}}}] run data merge entity @s {PickupDelay:0}