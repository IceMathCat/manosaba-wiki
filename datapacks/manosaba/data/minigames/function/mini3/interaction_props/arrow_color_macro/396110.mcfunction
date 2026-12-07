#钨芯穿甲箭
execute at @s run particle block{block_state:{Name:netherite_block}} ~ ~ ~ 0.1 0.1 0.1 0.1 4 normal
execute if entity @s[nbt={inGround:1b}] at @s run summon area_effect_cloud ~ ~ ~ {Radius:3,Duration:2000,Tags:["g3_area_effect_cloud"],custom_particle:{type:block,block_state:{Name:netherite_block}},potion_contents:{custom_effects:[{id:instant_health,duration:1,amplifier:1,show_particles:1b,show_icon:1b}]}}
execute if entity @s[nbt={inGround:1b}] at @s run playsound minecraft:block.netherite_block.break block @a ~ ~ ~ 4 0
execute if entity @s[nbt={inGround:1b}] run kill @s