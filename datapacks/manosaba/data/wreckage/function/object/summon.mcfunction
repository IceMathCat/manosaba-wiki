##传入{num,object_id}

$summon $(object_id) ~ ~ ~ \
{attributes:[\
    {base:0,id:"minecraft:movement_speed"},\
    {base:0,id:"minecraft:jump_strength"},\
    {base:1.2,id:"minecraft:scale"},\
    {base:60,id:"minecraft:max_health"},\
    {base:6,id:"minecraft:attack_damage"}\
],PersistenceRequired:true,Silent:true,Tags:[wreckage,wreckage$(num)]}
$effect give @n[tag=wreckage$(num)] minecraft:instant_damage infinite 10 true
