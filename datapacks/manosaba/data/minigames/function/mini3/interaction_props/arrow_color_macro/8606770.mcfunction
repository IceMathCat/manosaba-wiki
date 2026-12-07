#裂地箭
execute at @s run particle block{block_state:{Name:coarse_dirt}} ~ ~ ~ 0.1 0.1 0.1 0.1 4 normal
execute if entity @s[nbt={inGround:1b}] at @s run summon area_effect_cloud ~ ~ ~ {Radius:5,Duration:200,Tags:["g3_area_effect_cloud"],custom_particle:{type:block,block_state:{Name:coarse_dirt}},potion_contents:{custom_effects:[{id:slowness,duration:100,amplifier:3,show_particles:1b,show_icon:1b}]}}
execute if entity @s[nbt={inGround:1b}] at @s run playsound minecraft:block.gravel.break block @a ~ ~ ~ 4 0
execute if entity @s[nbt={inGround:1b}] run kill @s