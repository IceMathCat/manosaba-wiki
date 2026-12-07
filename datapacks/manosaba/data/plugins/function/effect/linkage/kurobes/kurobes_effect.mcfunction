tag @s remove kurobes_effect

summon minecraft:armor_stand ~ ~ ~ {Marker:true,Invisible:true,Tags:[kurobes],attributes:[{id:"minecraft:scale",base:0}],Silent:true}
tp @s @p[sort=furthest]
tp @p[sort=furthest] @n[type=armor_stand,tag=kurobes]
kill @n[type=armor_stand,tag=kurobes]

clear @s minecraft:popped_chorus_fruit[item_model="plugin:kurobe"] 1
function props:give/unique/simple_spear/hairband
