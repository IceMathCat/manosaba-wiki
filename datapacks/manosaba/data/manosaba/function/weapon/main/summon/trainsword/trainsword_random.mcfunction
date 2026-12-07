
#trainsword all
function manosaba:weapon/main/summon/trainsword/trainsword_all

#random Count
execute unless score weapon:data alive matches 10.. store result score weapon:data trainswordC run random value 1..2
execute if score weapon:data alive matches 10.. store result score weapon:data trainswordC run random value 2..4

#protect tag
execute if score weapon:data trainswordC matches 1 run tag @e[type=item_display,tag=weapon_display,tag=trainsword,limit=1,sort=random] add weapon_active
execute if score weapon:data trainswordC matches 2 run tag @e[type=item_display,tag=weapon_display,tag=trainsword,limit=2,sort=random] add weapon_active
execute if score weapon:data trainswordC matches 3 run tag @e[type=item_display,tag=weapon_display,tag=trainsword,limit=3,sort=random] add weapon_active
execute if score weapon:data trainswordC matches 4 run tag @e[type=item_display,tag=weapon_display,tag=trainsword,limit=4,sort=random] add weapon_active

#kill other
kill @e[type=item_display,tag=trainsword,tag=!weapon_active]


