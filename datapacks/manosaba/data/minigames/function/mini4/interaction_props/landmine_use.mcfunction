playsound minecraft:entity.tnt.primed player @a ~ ~ ~ 3 1
summon minecraft:item_display ~ ~0.45 ~ {Tags:["g4_item_display","g4_landmine"], item: {count: 1, id: "minecraft:tnt"}, transformation: {left_rotation: [0.0f,0.0f,0.0f,1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f], scale: [0.2f,0.2f,0.2f], translation: [0.0f, 0.0f, 0.0f]}}
advancement revoke @s only minigames:g4/landmine