tag @s[nbt={HasBeenShot:0b}] add g3_arrow
data modify entity @s[nbt={HasBeenShot:0b}] damage set value 1.0d
$execute positioned 23.5 32 2078.5 if entity @s[distance=0..200] run function minigames:mini3/interaction_props/arrow_color_macro/$(custom_color)