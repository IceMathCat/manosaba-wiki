execute if score @s dynamicAuxiliaryDeviceEffect matches 1.. run particle minecraft:cloud ~ ~ ~ 0.5 0.5 0.5 0.1 10 normal
execute if score @s dynamicAuxiliaryDeviceEffect matches 8 run playsound minecraft:block.note_block.bit player @a ~ ~ ~ 4 1.9
execute if score @s dynamicAuxiliaryDeviceEffect matches 1.. run scoreboard players remove @s dynamicAuxiliaryDeviceEffect 1