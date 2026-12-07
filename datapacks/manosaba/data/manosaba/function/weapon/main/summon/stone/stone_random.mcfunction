
#stone all
function manosaba:weapon/main/summon/stone/stone_all

#random Count
execute unless score weapon:data alive matches 10.. store result score weapon:data stoneC run random value 1..2
execute if score weapon:data alive matches 10.. store result score weapon:data stoneC run random value 2..3

#protect tag
execute if score weapon:data stoneC matches 1 run tag @e[type=item_display,tag=weapon_display,tag=stone,limit=1,sort=random] add weapon_active
execute if score weapon:data stoneC matches 2 run tag @e[type=item_display,tag=weapon_display,tag=stone,limit=2,sort=random] add weapon_active
execute if score weapon:data stoneC matches 3 run tag @e[type=item_display,tag=weapon_display,tag=stone,limit=3,sort=random] add weapon_active

#kill other
kill @e[type=item_display,tag=stone,tag=!weapon_active]


