tag @s add dynamic_auxiliary_device
execute if items entity @s weapon.mainhand minecraft:gunpowder[custom_data={dynamic_auxiliary_device:1b}] run schedule function props_skadi:regive/common/dynamic_auxiliary_device/mainhand 1t
execute if items entity @s weapon.offhand minecraft:gunpowder[custom_data={dynamic_auxiliary_device:1b}] run schedule function props_skadi:regive/common/dynamic_auxiliary_device/offhand 1t
advancement revoke @s only props_skadi:dynamic_auxiliary_device
scoreboard players add @s dynamicAuxiliaryDeviceEffect 10


function api:explosion_motion/absolute_motion_core {x:0,y:0.3,z:0}
function api:explosion_motion/local_motion_core {x:0,y:0,z:1}

playsound minecraft:block.fire.extinguish player @a ~ ~ ~ 4 0.8
playsound minecraft:block.fire.extinguish player @a ~ ~ ~ 4 1.8
playsound minecraft:block.note_block.bit player @a ~ ~ ~ 4 1.9
particle minecraft:white_smoke ~ ~ ~ 0.5 1 0.5 0.01 500 normal
playsound minecraft:block.piston.extend player @a ~ ~ ~ 4 1
playsound minecraft:block.piston.extend player @a ~ ~ ~ 4 0
playsound minecraft:entity.ender_dragon.flap player @a ~ ~ ~ 4 0
playsound minecraft:entity.ender_dragon.flap player @a ~ ~ ~ 4 1
playsound minecraft:entity.phantom.flap player @a ~ ~ ~ 4 0
playsound minecraft:entity.firework_rocket.blast player @a ~ ~ ~ 4 1