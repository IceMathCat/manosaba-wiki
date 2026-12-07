execute store result score @s BookTime run time query gametime
execute if score @s BookTime < @s OrientalTime run return fail
execute if items entity @s weapon.mainhand minecraft:angler_pottery_sherd run function props_songbing:regive/common/master/damage_mainhand
execute if items entity @s weapon.offhand minecraft:angler_pottery_sherd run function props_songbing:regive/common/master/damage_offhand