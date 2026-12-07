#缩小箭
execute at @s run particle minecraft:heart ~ ~ ~ 0.05 0.05 0.05 0.01 3 normal
execute if entity @s[nbt={inGround:1b}] at @s run summon area_effect_cloud ~ ~ ~ {Radius:8,Duration:200,Tags:["g3_area_effect_cloud"],custom_particle:{type:item,item:pink_petals},potion_contents:{custom_effects:[{id:luck,duration:80,amplifier:31,show_particles:0b}]}}
execute if entity @s[nbt={inGround:1b}] at @s run playsound minecraft:item.bone_meal.use block @a ~ ~ ~ 4 0
execute if entity @s[nbt={inGround:1b}] run kill @s