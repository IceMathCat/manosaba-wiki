advancement revoke @s only props_skadi:simple_molotov
execute if items entity @s weapon.offhand minecraft:gunpowder[minecraft:custom_data={empty_matchbox:1b}] at @s run playsound minecraft:entity.witch.throw player @a ~ ~ ~
execute if items entity @s weapon.offhand minecraft:gunpowder[minecraft:custom_data={empty_matchbox:1b}] at @s run playsound minecraft:entity.blaze.shoot player @a ~ ~ ~ 1 2
execute if items entity @s weapon.offhand minecraft:gunpowder[minecraft:custom_data={empty_matchbox:1b}] at @s run function api:projection/projection_core {entity_type:lingering_potion,\
                                        entity_nbt:{HasVisualFire:true,Item:{id:"minecraft:potion",count:1,components:{item_model:"manosaba:simple_molotov","minecraft:potion_contents":{custom_color:8647165}}}},\
                                        entity_initial_velocity:0.0025,\
                                        entity_initial_displacement:0.1,\
                                        entity_number:1,\
                                        regular_dispersion:0\
                                        }


execute unless items entity @s weapon.offhand minecraft:gunpowder[minecraft:custom_data={empty_matchbox:1b}] run function props_skadi:give/common/blue/simple_molotov


