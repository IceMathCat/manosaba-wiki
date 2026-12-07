execute if items entity @s weapon.offhand minecraft:gunpowder[minecraft:custom_data={empty_matchbox:1b}] at @s run playsound minecraft:entity.zombie.infect player @a ~ ~ ~ 1 2
execute if items entity @s weapon.offhand minecraft:gunpowder[minecraft:custom_data={empty_matchbox:1b}] at @s run particle minecraft:smoke ~ ~1 ~ 0.5 0.5 0.5 0.01 10 normal
execute if items entity @s weapon.offhand minecraft:gunpowder[minecraft:custom_data={empty_matchbox:1b}] at @s run function api:projection/projection_core {\
            entity_type:armor_stand,\
            entity_nbt:{Silent:true,Tags:[match_marker],Small:true,HasVisualFire:true,Invisible:true},\
            entity_initial_velocity:0.005,\
            entity_initial_displacement:0.1,\
            entity_number:1,\
            regular_dispersion:0,\
            }


advancement revoke @s only props_skadi:match

execute unless items entity @s weapon.offhand minecraft:gunpowder[minecraft:custom_data={empty_matchbox:1b}] run function props_skadi:give/common/blue/match