#燃烧箭
execute at @s run particle minecraft:flame ~ ~ ~ 0.05 0.05 0.05 0.01 3 normal
execute if entity @s[nbt={inGround:1b}] at @s run summon area_effect_cloud ~ ~ ~ {Radius:4,Duration:140,Tags:["g3_area_effect_cloud"],custom_particle:{type:flame},potion_contents:{custom_effects:[{id:instant_damage,duration:2,amplifier:1,show_particles:0b}]}}
execute if entity @s[nbt={inGround:1b}] at @s run playsound minecraft:block.fire.ambient block @a ~ ~ ~ 4 0
execute if entity @s[nbt={inGround:1b}] run kill @s