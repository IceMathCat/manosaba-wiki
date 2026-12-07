tag @s add undead_effect

execute at @s run summon item ~ ~ ~ {Tags:[uninitialized],Item:{id:structure_void}}
item replace block 1029 43 999 container.0 from entity @s weapon.offhand
execute at @s run data modify entity @n[type=item,tag=uninitialized] Item set from block 1029 43 999 Items[0]
kill @n[type=item,tag=uninitialized,nbt={Item:{id:"minecraft:structure_void"}}]
tag @n[type=item,tag=uninitialized] remove uninitialized


$item replace entity @s weapon.offhand with minecraft:totem_of_undying[\
    item_model="$(item_model)",\
    death_protection={death_effects:$(death_effects)},\
    custom_data={undead:1}\
] 1

$execute at @s run summon armor_stand ~ ~0.5 ~ {Marker:true,Tags:[undead_mark,"$(num)"],Invisible:true,attributes:[{id:scale,base:0.1}]}
schedule function props_tiroaw:dead_test/undead/back_detect 1t