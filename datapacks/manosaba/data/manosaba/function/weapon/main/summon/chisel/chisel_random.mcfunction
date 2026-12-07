
#chisel all
function manosaba:weapon/main/summon/chisel/chisel_all

#random Count
execute unless score weapon:data alive matches 10.. store result score weapon:data chiselC run random value 1..2
execute if score weapon:data alive matches 10.. store result score weapon:data chiselC run random value 3..4

#protect tag
execute if score weapon:data chiselC matches 1 run tag @e[type=item_display,tag=weapon_display,tag=chisel,limit=1,sort=random] add weapon_active
execute if score weapon:data chiselC matches 2 run tag @e[type=item_display,tag=weapon_display,tag=chisel,limit=2,sort=random] add weapon_active
execute if score weapon:data chiselC matches 3 run tag @e[type=item_display,tag=weapon_display,tag=chisel,limit=3,sort=random] add weapon_active
execute if score weapon:data chiselC matches 4 run tag @e[type=item_display,tag=weapon_display,tag=chisel,limit=4,sort=random] add weapon_active

#kill other
kill @e[type=item_display,tag=chisel,tag=!weapon_active]


