
#kill
kill @e[type=item_display,tag=weapon_display]

#all
function manosaba:weapon/main/summon/chisel/chisel_all
function manosaba:weapon/main/summon/stone/stone_all
function manosaba:weapon/main/summon/shortspear/shortspear_all
function manosaba:weapon/main/summon/candlestand/candlestand_all
function manosaba:weapon/main/summon/trainsword/trainsword_all
function manosaba:weapon/main/summon/cue/cue_all
function manosaba:weapon/main/summon/burnstick/burnstick_all
function manosaba:weapon/main/summon/fireaxe/fireaxe_all
function manosaba:weapon/main/summon/brick/brick_all
function manosaba:weapon/main/summon/crossbow/crossbow_all
function manosaba:weapon/main/summon/baton/baton_all
function manosaba:weapon/main/summon/revolver/revolver_all
function manosaba:weapon/main/summon/dagger/dagger_all
function manosaba:weapon/main/summon/rapier/rapier_all

team add cost1
team modify cost1 color green
team add cost2
team modify cost2 color blue
team add cost3
team modify cost3 color dark_purple
team add cost4
team modify cost4 color gold
team add cost5
team modify cost5 color red

team join cost1 @e[type=item_display,tag=weapon_display,nbt={data:{"cost":1}}]
team join cost2 @e[type=item_display,tag=weapon_display,nbt={data:{"cost":2}}]
team join cost3 @e[type=item_display,tag=weapon_display,nbt={data:{"cost":3}}]
team join cost4 @e[type=item_display,tag=weapon_display,nbt={data:{"cost":4}}]
team join cost5 @e[type=item_display,tag=weapon_display,nbt={data:{"cost":5}}]

#glow
execute as @e[type=item_display,tag=weapon_display] run data merge entity @s {Glowing:1b}