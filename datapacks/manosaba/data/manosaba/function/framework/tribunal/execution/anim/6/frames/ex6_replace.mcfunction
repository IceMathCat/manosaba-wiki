#player tele
tp @a[scores={ready=1,dead=0},tag=isExecuting] -114.5 35 469.5
#entity clear
function manosaba:framework/tribunal/execution/anim/display_entity_clear
#build
execute positioned 1030 0 1150 run clone ~ ~ ~ ~20 ~35 ~20 -124 18 459
#entity
summon minecraft:block_display -111.5 36.0 471.5 {Tags:["ex6_anvil_head"],Passengers: [{Rotation: [-180.0f, 0.0f], block_state: {Name: "minecraft:piston_head", Properties: {facing: "down", short: "false", type: "normal"}}, brightness: {block: 0, sky: 15}, id: "minecraft:block_display", transformation: {left_rotation: [0.0f, 0.0f, 0.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f], scale: [4.125f, 4.0f, 4.125f], translation: [-0.0625f, 3.0625f, -0.0625f]}}], Rotation: [180.0f, 0.0f], block_state: {Name: "minecraft:anvil", Properties: {facing: "north"}}, brightness: {block: 0, sky: 15}, transformation: {left_rotation: [0.0f, 0.0f, 0.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f], scale: [4.0f, 4.0f, 4.0f], translation: [0.0f, 0.0f, 0.0f]}}