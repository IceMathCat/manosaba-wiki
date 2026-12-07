##bossbar
#bossbar-name
execute if score manosaba:data executingT matches 600 run bossbar remove executing
execute if score manosaba:data executingT matches 600 run bossbar add executing [{text:"●",color:white,bold:true},{text:" 处刑 ",color:"#EA0103",bold:true},{text:" · ",color:"yellow",bold:true},{text:" 血腥祭坛 ",color:"#700000",bold:true},{text:"●",color:white,bold:true}]
execute if score manosaba:data executingT matches 600 run bossbar set executing players @a
execute if score manosaba:data executingT matches 600 run bossbar set minecraft:executing max 600
execute if score manosaba:data executingT matches 600 run bossbar set minecraft:executing style notched_12
#bossbar-visible
execute if score manosaba:data executingT matches 600 run bossbar set executing players @a
execute if score manosaba:data executingT matches 600 run bossbar set executing visible true
#bossbar-invisible
execute if score manosaba:data executingT matches 1 run bossbar set executing visible false
#bossbar-value-mapping
execute store result bossbar executing value run scoreboard players get manosaba:data executingT
#bossbar-color
execute if score manosaba:data executingT matches 599 run bossbar set executing color green
execute if score manosaba:data executingT matches 399 run bossbar set executing color yellow
execute if score manosaba:data executingT matches 199 run bossbar set executing color red
#循环tp
execute if score manosaba:data executingT matches 1.. run tp @a[scores={ready=1,dead=0},tag=isExecuting] -113.0 36 469.5
#诅咒匕首
execute if score manosaba:data executingT matches 600 run give @a[scores={ready=1,dead=0},tag=isExecuting] wooden_pickaxe[custom_name=[{"text":"诅咒匕首","bold":true,"italic":false,"color":"dark_red"}],lore=["",[{"text":"每使用一次获得一层流血，20秒后它将直接杀死你","italic":false,"color":"white"}],"",[{"text":"它有强烈的直接刺入你心脏的冲动","color":"gray"}],[{"text":"但是一个念头在你的脑海中响彻：","color":"gray"}],[{"text":"难道你不想死得更“华丽”些吗？","color":"gray"}],[{"text":"weapon","bold":true,"color":"red"}]],enchantment_glint_override=true,attribute_modifiers=[{type:attack_damage,amount:-666,slot:mainhand,operation:add_value,id:"1774611405612"}],food={nutrition:0,saturation:0,can_always_eat:1b},consumable={consume_seconds:1,animation:block,sound:"minecraft:block.mud.step",has_consume_particles:0b,on_consume_effects:[{type:apply_effects,effects:[{id:blindness,duration:40},{id:nausea,duration:100,amplifier:91}]}]},unbreakable={},item_model="manosaba:dagger"]


#使用匕首
execute if score manosaba:data executingT matches 200..600 as @a[scores={ready=1,dead=0},tag=isExecuting] if entity @s[nbt={active_effects:[{id:"minecraft:nausea",amplifier:91b,duration:100}]}] at @s run function manosaba:framework/tribunal/execution/anim/9/ex9_use_dagger
execute if score manosaba:data executingT matches 200..600 as @a[scores={ready=1,dead=0},tag=isExecuting] if entity @s[nbt={active_effects:[{id:"minecraft:nausea",amplifier:91b,duration:100}]}] at @s run give @s wooden_pickaxe[custom_name=[{"text":"沾满血的诅咒匕首","bold":true,"italic":false,"color":"dark_red"}],lore=["",[{"text":"每使用一次获得一层流血，20秒后它将直接杀死你","italic":false,"color":"white"}],"",[{"text":"它仍然有强烈的直接刺入你心脏的冲动","color":"gray"}],[{"text":"它也仍然渴望更多的血","color":"gray"}],[{"text":"weapon","bold":true,"color":"red"}]],enchantment_glint_override=true,attribute_modifiers=[{type:attack_damage,amount:-666,slot:mainhand,operation:add_value,id:"1774611405612"}],food={nutrition:0,saturation:0,can_always_eat:1b},consumable={consume_seconds:1,animation:block,sound:"minecraft:block.mud.step",has_consume_particles:0b,on_consume_effects:[{type:apply_effects,effects:[{id:blindness,duration:40},{id:nausea,duration:100,amplifier:92}]}]},unbreakable={},item_model="manosaba:dagger"]
execute if score manosaba:data executingT matches 200..600 as @a[scores={ready=1,dead=0},tag=isExecuting] if entity @s[nbt={active_effects:[{id:"minecraft:nausea",amplifier:91b,duration:100}]}] at @s run function manosaba:framework/tribunal/execution/anim/9/frames/ex9_suicide_phase1
execute if score manosaba:data executingT matches 200..600 as @a[scores={ready=1,dead=0},tag=isExecuting] if entity @s[nbt={active_effects:[{id:"minecraft:nausea",amplifier:91b,duration:100}]}] at @s run scoreboard players add @a[scores={role=1,ready=1,dead=0}] dwitchProg 1

execute if score manosaba:data executingT matches 200..600 as @a[scores={ready=1,dead=0},tag=isExecuting] if entity @s[nbt={active_effects:[{id:"minecraft:nausea",amplifier:92b,duration:100}]}] at @s run function manosaba:framework/tribunal/execution/anim/9/ex9_use_dagger
execute if score manosaba:data executingT matches 200..600 as @a[scores={ready=1,dead=0},tag=isExecuting] if entity @s[nbt={active_effects:[{id:"minecraft:nausea",amplifier:92b,duration:100}]}] at @s run give @s wooden_pickaxe[custom_name=[{"text":"沾满更多血的诅咒匕首","bold":true,"italic":false,"color":"dark_red"}],lore=["",[{"text":"每使用一次获得一层流血，20秒后它将直接杀死你","italic":false,"color":"white","obfuscated":true}],"",[{"text":"你的时间不多了","color":"gray"}],[{"text":"请继续。","color":"gray"}],[{"text":"weapon","bold":true,"color":"red"}]],enchantment_glint_override=true,attribute_modifiers=[{type:attack_damage,amount:-666,slot:mainhand,operation:add_value,id:"1774611405612"}],food={nutrition:0,saturation:0,can_always_eat:1b},consumable={consume_seconds:1,animation:block,sound:"minecraft:block.mud.step",has_consume_particles:0b,on_consume_effects:[{type:apply_effects,effects:[{id:blindness,duration:40},{id:nausea,duration:100,amplifier:93}]}]},unbreakable={},item_model="manosaba:dagger"]
execute if score manosaba:data executingT matches 200..600 as @a[scores={ready=1,dead=0},tag=isExecuting] if entity @s[nbt={active_effects:[{id:"minecraft:nausea",amplifier:92b,duration:100}]}] at @s run function manosaba:framework/tribunal/execution/anim/9/frames/ex9_suicide_phase2
execute if score manosaba:data executingT matches 200..600 as @a[scores={ready=1,dead=0},tag=isExecuting] if entity @s[nbt={active_effects:[{id:"minecraft:nausea",amplifier:92b,duration:100}]}] at @s run scoreboard players add @a[scores={role=1,ready=1,dead=0}] dwitchProg 1

execute if score manosaba:data executingT matches 200..600 as @a[scores={ready=1,dead=0},tag=isExecuting] if entity @s[nbt={active_effects:[{id:"minecraft:nausea",amplifier:93b,duration:100}]}] at @s run function manosaba:framework/tribunal/execution/anim/9/ex9_use_dagger
execute if score manosaba:data executingT matches 200..600 as @a[scores={ready=1,dead=0},tag=isExecuting] if entity @s[nbt={active_effects:[{id:"minecraft:nausea",amplifier:93b,duration:100}]}] at @s run give @s wooden_pickaxe[custom_name=[{"text":"沾满更多血的诅咒匕首","bold":true,"italic":false,"color":"dark_red","obfuscated":true}],lore=["",[{"text":"每使用一次获得一层流血，20秒后它将直接杀死你","italic":false,"color":"white","obfuscated":true}],"",[{"text":"这样便好","color":"gray"}],[{"text":"weapon","bold":true,"color":"red"}]],enchantment_glint_override=true,attribute_modifiers=[{type:attack_damage,amount:-666,slot:mainhand,operation:add_value,id:"1774611405612"}],food={nutrition:0,saturation:0,can_always_eat:1b},consumable={consume_seconds:1,animation:block,sound:"minecraft:block.mud.step",has_consume_particles:0b,on_consume_effects:[{type:apply_effects,effects:[{id:blindness,duration:40},{id:nausea,duration:100,amplifier:94}]}]},unbreakable={},item_model="manosaba:dagger"]
execute if score manosaba:data executingT matches 200..600 as @a[scores={ready=1,dead=0},tag=isExecuting] if entity @s[nbt={active_effects:[{id:"minecraft:nausea",amplifier:93b,duration:100}]}] at @s run function manosaba:framework/tribunal/execution/anim/9/frames/ex9_suicide_phase3
execute if score manosaba:data executingT matches 200..600 as @a[scores={ready=1,dead=0},tag=isExecuting] if entity @s[nbt={active_effects:[{id:"minecraft:nausea",amplifier:93b,duration:100}]}] at @s run scoreboard players add @a[scores={role=1,ready=1,dead=0}] dwitchProg 1

execute if score manosaba:data executingT matches 200..600 as @a[scores={ready=1,dead=0},tag=isExecuting] if entity @s[nbt={active_effects:[{id:"minecraft:nausea",amplifier:94b,duration:100}]}] at @s run summon area_effect_cloud -113.0 32 469.5 {Radius:4,RadiusPerTick:0.03,Duration:100,custom_particle:{type:item,item:nether_wart_block}}
execute if score manosaba:data executingT matches 200..600 as @a[scores={ready=1,dead=0},tag=isExecuting] if entity @s[nbt={active_effects:[{id:"minecraft:nausea",amplifier:94b,duration:100}]}] at @s run effect give @a darkness 2 255 true
execute if score manosaba:data executingT matches 200..600 as @a[scores={ready=1,dead=0},tag=isExecuting] if entity @s[nbt={active_effects:[{id:"minecraft:nausea",amplifier:94b,duration:100}]}] at @s run effect give @a blindness 2 255 true
execute if score manosaba:data executingT matches 200..600 as @a[scores={ready=1,dead=0},tag=isExecuting] if entity @s[nbt={active_effects:[{id:"minecraft:nausea",amplifier:94b,duration:100}]}] at @s run function manosaba:framework/tribunal/execution/anim/9/ex9_summon_corpse with entity @s
execute if score manosaba:data executingT matches 200..600 as @a[scores={ready=1,dead=0},tag=isExecuting] if entity @s[nbt={active_effects:[{id:"minecraft:nausea",amplifier:94b,duration:100}]}] at @s run gamemode spectator @s
execute if score manosaba:data executingT matches 200..600 as @a[scores={ready=1,dead=0},tag=isExecuting] if entity @s[nbt={active_effects:[{id:"minecraft:nausea",amplifier:94b,duration:100}]}] at @s run schedule function manosaba:framework/tribunal/execution/anim/9/ex9_skip 1t
execute if score manosaba:data executingT matches 200..600 as @a[scores={ready=1,dead=0},tag=isExecuting] if entity @s[nbt={active_effects:[{id:"minecraft:nausea",amplifier:94b,duration:100}]}] at @s run scoreboard players set @s dead 1
execute if score manosaba:data executingT matches 200..600 as @a[scores={ready=1,dead=0},tag=isExecuting] if entity @s[nbt={active_effects:[{id:"minecraft:nausea",amplifier:94b,duration:100}]}] at @s run scoreboard players add @a[scores={role=1,ready=1,dead=0}] dwitchProg 2
#20秒后
#kill-dead
execute if score manosaba:data executingT matches 200 as @a[tag=isExecuting,scores={ready=1,dead=0}] run scoreboard players add @a[scores={role=1,ready=1,dead=0}] dwitchProg 7
execute if score manosaba:data executingT matches 200 as @a[tag=isExecuting,scores={ready=1,dead=0}] run effect give @a darkness 5 255 true
execute if score manosaba:data executingT matches 200 as @a[tag=isExecuting,scores={ready=1,dead=0}] run effect give @a blindness 5 255 true

execute if score manosaba:data executingT matches 200 as @a[tag=isExecuting,scores={ready=1,dead=0}] run function manosaba:framework/tribunal/execution/anim/9/ex9_heart_particle
execute if score manosaba:data executingT matches 200 as @a[tag=isExecuting,scores={ready=1,dead=0}] run summon minecraft:item_display -113.3125 37.0 469.625 {item: {components: {"minecraft:attribute_modifiers": [{amount: 666.0d, id: "minecraft:1774611405612", operation: "add_value", slot: "mainhand", type: "minecraft:attack_damage"}], "minecraft:consumable": {animation: "block", consume_seconds: 1.0f, has_consume_particles: 0b, on_consume_effects: [{effects: [{duration: 40, id: "minecraft:blindness", show_icon: 1b}, {amplifier: 9b, duration: 100, id: "minecraft:nausea", show_icon: 1b}], type: "minecraft:apply_effects"}], sound: "minecraft:block.mud.step"}, "minecraft:custom_name": {bold: 1b, color: "dark_red", italic: 0b, text: "诅咒匕首"}, "minecraft:enchantment_glint_override": 1b, "minecraft:food": {can_always_eat: 1b, nutrition: 0, saturation: 0.0f}, "minecraft:item_model": "manosaba:dagger", "minecraft:lore": ["", {color: "white", italic: 0b, text: "每使用一次获得一层流血，20秒后它将直接杀死你"}, "", {color: "gray", text: "它有强烈的直接刺入你心脏的冲动"}, {color: "gray", text: "但是一个念头在你的脑海中响彻："}, {color: "gray", text: "难道你不想死得更“华丽”些吗？"}, {bold: 1b, color: "red", text: "weapon"}], "minecraft:unbreakable": {}}, count: 1, id: "minecraft:wooden_pickaxe"}, transformation: {left_rotation: [0.0f, 0.0f, 0.90258527f, -0.4305111f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f], scale: [1.0000001f, 1.0000001f, 1.0000002f], translation: [0.0f, 0.0f, 0.0f]}}
execute if score manosaba:data executingT matches 200 as @a[tag=isExecuting,scores={ready=1,dead=0}] run function manosaba:framework/tribunal/execution/anim/9/ex9_summon_corpse with entity @s
execute if score manosaba:data executingT matches 200 run gamemode spectator @a[tag=isExecuting,scores={ready=1,dead=0}]
execute if score manosaba:data executingT matches 200 run scoreboard players set @a[tag=isExecuting,scores={ready=1,dead=0}] dead 1



#黑幕

execute if score manosaba:data executingT matches 80 run effect give @a darkness 5 255 true
execute if score manosaba:data executingT matches 60 run effect give @a blindness 5 255 true

#切换场景
execute if score manosaba:data executingT matches 40 run function manosaba:framework/tribunal/execution/anim/default/frames/default_11
execute if score manosaba:data executingT matches 40 run kill @e[tag=ex_equip]
execute if score manosaba:data executingT matches 40 as @e[tag=Execution,type=mannequin] at @s run tp @s ~ ~-10 ~
execute if score manosaba:data executingT matches 40 run kill @e[tag=Execution,type=mannequin]
execute if score manosaba:data executingT matches 40 run kill @e[tag=Execution,type=snow_golem]
execute if score manosaba:data executingT matches 40 run function manosaba:framework/tribunal/execution/anim/display_entity_clear

#stopsound
execute if score manosaba:data executingT matches 40 run stopsound @a voice manosaba:gear
#sound
execute if score manosaba:data executingT matches 40 as @a[scores={volume=3}] at @s run playsound manosaba:gear voice @s ~ ~ ~ 0.6
execute if score manosaba:data executingT matches 40 as @a[scores={volume=2}] at @s run playsound manosaba:gear voice @s ~ ~ ~ 0.4
execute if score manosaba:data executingT matches 40 as @a[scores={volume=1}] at @s run playsound manosaba:gear voice @s ~ ~ ~ 0.2


#自减
execute if score manosaba:data executingT matches 1.. run schedule function manosaba:scoreboard/decrements/executing 1t
#自调用
execute if score manosaba:data executingT matches 1.. run schedule function manosaba:framework/tribunal/execution/anim/9/ex9_progress 1t