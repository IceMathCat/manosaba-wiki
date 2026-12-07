
#burnstick all
function manosaba:weapon/main/summon/burnstick/burnstick_all

#random Count
execute unless score weapon:data alive matches 10.. run scoreboard players set weapon:data burnstickC 1
execute if score weapon:data alive matches 10.. store result score weapon:data burnstickC run random value 1..2

#protect tag
execute if score weapon:data burnstickC matches 1 run tag @e[type=item_display,tag=weapon_display,tag=burnstick,limit=1,sort=random] add weapon_active
execute if score weapon:data burnstickC matches 2 run tag @e[type=item_display,tag=weapon_display,tag=burnstick,limit=2,sort=random] add weapon_active

#kill other
kill @e[type=item_display,tag=burnstick,tag=!weapon_active]


