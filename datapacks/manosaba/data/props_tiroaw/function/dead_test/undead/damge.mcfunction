execute if items entity @s weapon.mainhand totem_of_undying[custom_data={undead:1}] run function props_tiroaw:effection/switch_hands/run
execute as @a[tag=undead_effect] unless items entity @s weapon.offhand totem_of_undying[custom_data={undead:1}] run tag @s remove undead_effect
execute as @a[tag=undead_effect] run damage @s 999
execute if entity @a[tag=undead_effect] run schedule function props_tiroaw:dead_test/undead/damge 1t