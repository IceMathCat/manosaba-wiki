
#burnstick all
function manosaba:weapon/main/summon/rapier/rapier_all

#random Count
execute store result score weapon:data rapierProb run random value 1..10

#protect tag
execute if score weapon:data rapierProb matches 1..4 run tag @e[type=item_display,tag=weapon_display,tag=rapier,limit=1,sort=random] add weapon_active

#kill other
kill @e[type=item_display,tag=rapier,tag=!weapon_active]


