function props_skadi:effection/common/infinite_book/infinite_book_special_tick

#止痛药
execute as @a[scores={ready=1,dead=0}] if score @s PainkillerAddictionBoolean matches 1 at @s run function props_skadi:effection/common/painkiller/painkiller_addiction_tick
execute as @a[scores={ready=1,dead=0}] if score @s PainkillerAddictionTimer matches 1.. run scoreboard players remove @s PainkillerAddictionTimer 1
#灵体碎片
execute as @a[scores={ready=1,dead=0,incorporeityStatus=1}] at @s run function props_skadi:effection/unique/incorporeity/incorporeity_tick

#火柴
execute as @e[type=armor_stand,tag=match_marker] at @s run function props_skadi:effection/common/match/match_marker_tick
#简易炸药
execute as @e[type=item_display,tag=simple_explosive] at @s run function props_skadi:effection/common/simple_explosive/simple_explosive_tick
#威龙喷气
execute as @a[scores={ready=1,dead=0,dynamicAuxiliaryDeviceEffect=1..}] at @s run function props_skadi:effection/common/dynamic_auxiliary_device/dynamic_auxiliary_device_tick



#西洋剑
tag @a[scores={ready=1,dead=0},tag=rapier_holding] remove rapier_holding
execute as @a[scores={ready=1,dead=0}] if predicate {\
                                                    "condition": "minecraft:entity_properties",\
                                                    "entity": "this",\
                                                    "predicate": {\
                                                        "slots": {\
                                                        "weapon.mainhand": {\
                                                            "items": "minecraft:netherite_sword",\
                                                            "components": {\
                                                            "minecraft:item_model": "manosaba:rapier"\
                                                            }\
                                                        }\
                                                        }\
                                                    }\
} at @s run function props_skadi:effection/common/rapier/rapier_hold_tick
execute as @a[scores={ready=1,dead=0}] if score @s rapierBackStepTimer matches 1.. unless entity @s[tag=rapier_holding] unless entity @s[tag=rapier_lunge_check] run attribute @s minecraft:attack_damage modifier remove manosaba:rapier
execute as @a[scores={ready=1,dead=0}] if score @s rapierBackStepTimer matches 1.. unless entity @s[tag=rapier_holding] unless entity @s[tag=rapier_lunge_check] run attribute @s minecraft:attack_speed modifier remove manosaba:rapier
execute as @a[scores={ready=1,dead=0}] if score @s rapierBackStepTimer matches 1.. unless entity @s[tag=rapier_holding] unless entity @s[tag=rapier_lunge_check] run scoreboard players reset @s rapierBackStepTimer 

execute as @a[scores={ready=1,dead=0}] if score @s rapierLungeCD matches 1.. run scoreboard players remove @s rapierLungeCD 1
execute as @a[scores={ready=1,dead=0}] if score @s rapierBackStepTimer matches 1.. run scoreboard players remove @s rapierBackStepTimer 1
execute as @a[scores={ready=1,dead=0}] if score @s rapierBlockTimer matches 1.. run function props_skadi:effection/common/rapier/rapier_block_tick



#乙醇
execute as @e[type=area_effect_cloud] if predicate {condition:"minecraft:entity_properties",\
                                                    entity:"this",\
                                                    predicate:{\
                                                        components:{\
                                                            "minecraft:potion_contents":{custom_color:8647167}\
                                                                }\
                                                            }\
                                                    } at @s run function props_skadi:effection/common/ethanol/ethanol_cloud_replace

execute as @e[type=area_effect_cloud] if predicate {condition:"minecraft:entity_properties",\
                                                    entity:"this",\
                                                    predicate:{\
                                                        components:{\
                                                            "minecraft:potion_contents":{custom_color:8647166}\
                                                                }\
                                                            }\
                                                    } at @s run function props_skadi:effection/common/ethanol/ethanol_cloud_tick

execute as @a[scores={ready=1,dead=0}] if predicate {condition:"minecraft:entity_properties",entity:"this",predicate:{effects:{"minecraft:unluck":{amplifier:102}}}} run damage @s 1.5 in_fire

#莫洛托夫
execute as @e[type=area_effect_cloud] if predicate {condition:"minecraft:entity_properties",\
                                                    entity:"this",\
                                                    predicate:{\
                                                        components:{\
                                                            "minecraft:potion_contents":{custom_color:8647165}\
                                                                }\
                                                            }\
                                                    } at @s run function props_skadi:effection/common/simple_molotov/simple_molotov_cloud_replace


#玻璃碎片
execute as @a[advancements={props_skadi:mirror_shard_status=true},scores={dead=0,ready=1}] at @s run particle block{block_state:{Name:glass}} ~ ~ ~ 0.4 0.4 0.4 1 50



#nnk
execute as @a[scores={ready=1,dead=0}] if predicate {\
                                                    "condition": "minecraft:entity_properties",\
                                                    "entity": "this",\
                                                    "predicate": {\
                                                        "slots": {\
                                                        "weapon.mainhand": {\
                                                            "items": "minecraft:gold_ingot",\
                                                            "components": {\
                                                            "minecraft:item_model": "manosaba:nnk_rifle"\
                                                            }\
                                                        }\
                                                        }\
                                                    }\
} at @s run function props_skadi:effection/unique/nnk_rifle/nnk_rifle_hold_tick

execute as @a[scores={ready=1,dead=0}] if predicate {\
                                                    "condition": "minecraft:entity_properties",\
                                                    "entity": "this",\
                                                    "predicate": {\
                                                        "slots": {\
                                                        "weapon.offhand": {\
                                                            "items": "minecraft:gold_ingot",\
                                                            "components": {\
                                                            "minecraft:item_model": "manosaba:nnk_rifle"\
                                                            }\
                                                        }\
                                                        }\
                                                    }\
} at @s run function props_skadi:effection/unique/nnk_rifle/nnk_rifle_hold_tick