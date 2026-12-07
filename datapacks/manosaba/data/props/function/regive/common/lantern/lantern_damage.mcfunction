execute store result score @s PropsTime run time query gametime
execute if score @s PropsTime < @s LanternTime run return fail
execute if items entity @s weapon.mainhand minecraft:lantern run function props:regive/common/lantern/damage_mainhand
execute if items entity @s weapon.offhand minecraft:lantern run function props:regive/common/lantern/damage_offhand
