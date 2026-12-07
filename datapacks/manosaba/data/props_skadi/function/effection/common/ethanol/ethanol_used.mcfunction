advancement revoke @s only props_skadi:ethanol
playsound minecraft:entity.witch.throw player @a ~ ~ ~
function api:projection/projection_core {entity_type:lingering_potion,\
                                        entity_nbt:{Item:{id:"minecraft:potion",count:1,components:{"minecraft:potion_contents":{custom_color:8647167}}}},\
                                        entity_initial_velocity:0.0006,\
                                        entity_initial_displacement:0.1,\
                                        entity_number:1,\
                                        regular_dispersion:0\
                                        }