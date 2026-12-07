

#kill barrier
execute as @a[tag=slot_testing] at @s run kill @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{slotLimit:1b}}}}]
#kill noDrop
execute as @a[tag=slot_testing] at @s run kill @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{noDrop:1b}}}}]
#kill clue:1b
execute as @a[tag=slot_testing] at @s run kill @n[type=item,nbt={Item:{components:{"minecraft:custom_data":{clue:1b}}}},tag=!summon]