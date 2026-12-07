kill @e[type=armor_stand,tag=dandelion]
scoreboard players set #supplies:frame dandelion_bool 1
execute at @s run summon armor_stand ~ ~ ~ {\
    Marker:true,\
    Tags:[dandelion],\
    attributes:[{id:scale,base:0.1}],\
    Invisible:true\
}