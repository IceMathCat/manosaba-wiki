#summon
$summon minecraft:item_display ~ ~0.035 ~ {Rotation: [0.0f, 0.0f], item: $(Item), transformation: {left_rotation: [-0.28760624f, -0.6459742f, 0.6459742f, -0.28760624f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f], scale: [1.0f,1.0f,1.0f], translation: [0.0f, 0.0f, 0.0f]},Tags:["weapon_display","dropped","summon"]}
#rotation random
execute store result score weapon:data rotation run random value -1800..1800
#rotation set
execute as @e[type=item_display,tag=summon,tag=weapon_display,tag=dropped] store result entity @s Rotation[0] float 0.1 run scoreboard players get weapon:data rotation
#temp tag (-)
tag @e[type=item_display,tag=summon,tag=weapon_display,tag=dropped] remove summon
#sound
playsound block.iron.place ambient @a ~ ~ ~ 1 1.5
#kill item
kill @s

