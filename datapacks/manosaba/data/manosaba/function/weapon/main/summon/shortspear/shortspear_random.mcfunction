
#shortspear all
function manosaba:weapon/main/summon/shortspear/shortspear_all

#random Count
execute unless score weapon:data alive matches 10.. store result score weapon:data shortspearC run random value 2..3
execute if score weapon:data alive matches 10.. store result score weapon:data shortspearC run random value 3..5

#protect tag
execute if score weapon:data shortspearC matches 1 run tag @e[type=item_display,tag=weapon_display,tag=shortspear,limit=1,sort=random] add weapon_active
execute if score weapon:data shortspearC matches 2 run tag @e[type=item_display,tag=weapon_display,tag=shortspear,limit=2,sort=random] add weapon_active
execute if score weapon:data shortspearC matches 3 run tag @e[type=item_display,tag=weapon_display,tag=shortspear,limit=3,sort=random] add weapon_active

#kill other
kill @e[type=item_display,tag=shortspear,tag=!weapon_active]


