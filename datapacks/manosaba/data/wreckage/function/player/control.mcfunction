##传入{num}

$execute unless entity @n[tag=wreckage$(num)] run return run function manosaba:framework/dead/dead_effect with entity @s
$ride @s mount @n[tag=wreckage$(num)]
execute on vehicle run data modify entity @s Rotation[0] set from entity @p Rotation[0]
execute on vehicle run data modify entity @s Rotation[1] set value 0

execute as @s if predicate {\
    condition:"entity_properties",entity:"this",\
    predicate:{\
        type_specific:{\
            type:"player",\
            input:{left:true}\
        }\
    }\
} at @s run function wreckage:player/move/left
execute as @s if predicate {\
    condition:"entity_properties",entity:"this",\
    predicate:{\
        type_specific:{\
            type:"player",\
            input:{right:true}\
        }\
    }\
} at @s run function wreckage:player/move/right
execute as @s if predicate {\
    condition:"entity_properties",entity:"this",\
    predicate:{\
        type_specific:{\
            type:"player",\
            input:{backward:true}\
        }\
    }\
} at @s run function wreckage:player/move/backward
execute as @s if predicate {\
    condition:"entity_properties",entity:"this",\
    predicate:{\
        type_specific:{\
            type:"player",\
            input:{forward:true}\
        }\
    }\
} at @s run function wreckage:player/move/forward

execute as @s if predicate {\
    condition:"entity_properties",entity:"this",\
    predicate:{\
        type_specific:{\
            type:"player",\
            input:{jump:true}\
        },\
        vehicle:{nbt:"{OnGround:1b}"}\
    }\
} at @s run function wreckage:player/move/jump
