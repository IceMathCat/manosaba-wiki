
#fireaxe all
function manosaba:weapon/main/summon/fireaxe/fireaxe_all

#random Count
execute unless score weapon:data alive matches 10.. run scoreboard players set weapon:data fireaxeC 1
execute if score weapon:data alive matches 10.. store result score weapon:data fireaxeC run random value 1..2

#protect tag
execute if score weapon:data fireaxeC matches 1 run tag @e[type=item_display,tag=weapon_display,tag=fireaxe,limit=1,sort=random] add weapon_active
execute if score weapon:data fireaxeC matches 2 run tag @e[type=item_display,tag=weapon_display,tag=fireaxe,limit=2,sort=random] add weapon_active

#kill other
kill @e[type=item_display,tag=fireaxe,tag=!weapon_active]


