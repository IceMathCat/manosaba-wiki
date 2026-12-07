#震撼箭
execute at @s run particle block{block_state:{Name:glowstone}} ~ ~ ~ 0.1 0.1 0.1 0.1 4 normal
execute if entity @s[nbt={inGround:1b}] at @s run summon area_effect_cloud ~ ~ ~ {Radius:6,Duration:200,Tags:["g3_area_effect_cloud"],custom_particle:{type:crit},potion_contents:{custom_effects:[{id:unluck,duration:80,amplifier:31,show_particles:0b}]}}
execute if entity @s[nbt={inGround:1b}] at @s run playsound minecraft:block.glass.break block @a ~ ~ ~ 4 0
execute if entity @s[nbt={inGround:1b}] run kill @s