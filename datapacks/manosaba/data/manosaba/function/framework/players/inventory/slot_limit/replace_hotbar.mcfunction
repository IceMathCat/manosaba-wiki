
#replace hotbar
execute as @a[tag=slot_testing] if items entity @s hotbar.0 barrier[custom_data~{slotLimit:1b}] run return run item replace entity @s hotbar.0 with air
execute as @a[tag=slot_testing] if items entity @s hotbar.1 barrier[custom_data~{slotLimit:1b}] run return run item replace entity @s hotbar.1 with air
execute as @a[tag=slot_testing] if items entity @s hotbar.2 barrier[custom_data~{slotLimit:1b}] run return run item replace entity @s hotbar.2 with air
execute as @a[tag=slot_testing] if items entity @s hotbar.3 barrier[custom_data~{slotLimit:1b}] run return run item replace entity @s hotbar.3 with air
execute as @a[tag=slot_testing] if items entity @s hotbar.0 coal[custom_data~{noDrop:1b}] run return run item replace entity @s hotbar.0 with air
execute as @a[tag=slot_testing] if items entity @s hotbar.1 coal[custom_data~{noDrop:1b}] run return run item replace entity @s hotbar.1 with air
execute as @a[tag=slot_testing] if items entity @s hotbar.2 coal[custom_data~{noDrop:1b}] run return run item replace entity @s hotbar.2 with air
execute as @a[tag=slot_testing] if items entity @s hotbar.3 coal[custom_data~{noDrop:1b}] run return run item replace entity @s hotbar.3 with air
execute as @a[tag=slot_testing] if items entity @s hotbar.0 coal[item_model="magics:magicb_unlock"] run return run item replace entity @s hotbar.0 with air
execute as @a[tag=slot_testing] if items entity @s hotbar.1 coal[item_model="magics:magicb_unlock"] run return run item replace entity @s hotbar.1 with air
execute as @a[tag=slot_testing] if items entity @s hotbar.2 coal[item_model="magics:magicb_unlock"] run return run item replace entity @s hotbar.2 with air
execute as @a[tag=slot_testing] if items entity @s hotbar.3 coal[item_model="magics:magicb_unlock"] run return run item replace entity @s hotbar.3 with air
execute as @a[tag=slot_testing] if items entity @s hotbar.0 breeze_rod[custom_data~{noDrop:1b}] run return run item replace entity @s hotbar.0 with air
execute as @a[tag=slot_testing] if items entity @s hotbar.1 breeze_rod[custom_data~{noDrop:1b}] run return run item replace entity @s hotbar.1 with air
execute as @a[tag=slot_testing] if items entity @s hotbar.2 breeze_rod[custom_data~{noDrop:1b}] run return run item replace entity @s hotbar.2 with air
execute as @a[tag=slot_testing] if items entity @s hotbar.3 breeze_rod[custom_data~{noDrop:1b}] run return run item replace entity @s hotbar.3 with air
#replace cursor
execute as @a[tag=slot_testing] if items entity @s player.cursor barrier[custom_data~{slotLimit:1b}] run return run item replace entity @s player.cursor with air
execute as @a[tag=slot_testing] if items entity @s player.cursor coal[custom_data~{noDrop:1b}] run return run item replace entity @s player.cursor with air
execute as @a[tag=slot_testing] if items entity @s player.cursor breeze_rod[custom_data~{noDrop:1b}] run return run item replace entity @s player.cursor with air
#replace offhand
execute as @a[tag=slot_testing] if items entity @s weapon.offhand barrier[custom_data~{slotLimit:1b}] run return run item replace entity @s weapon.offhand with air
execute as @a[tag=slot_testing] if items entity @s weapon.offhand coal[custom_data~{noDrop:1b}] run return run item replace entity @s weapon.offhand with air
execute as @a[tag=slot_testing] if items entity @s weapon.offhand iron_ingot[custom_data~{noDrop:1b}] run return run item replace entity @s weapon.offhand with air
execute as @a[tag=slot_testing] if items entity @s weapon.offhand breeze_rod[custom_data~{noDrop:1b}] run return run item replace entity @s weapon.offhand with air