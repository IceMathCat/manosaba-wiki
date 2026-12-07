execute if entity @s[tag=ignited] run data modify entity @s custom_particle set value {type:flame}
execute if entity @s[tag=ignited] run playsound minecraft:entity.zombie.infect block @a ~ ~ ~ 1 1
execute if entity @s[tag=ignited] run playsound minecraft:entity.blaze.shoot block @a ~ ~ ~ 1 0.7
execute if entity @s[tag=ignited] run data merge entity @s {potion_contents:{custom_effects:[{id:unluck,duration:2,amplifier:102,show_particles:0b}]}}
execute if entity @s[tag=ignited] run tag @s remove ignitable
execute if entity @s[tag=ignited] run tag @s remove ignited