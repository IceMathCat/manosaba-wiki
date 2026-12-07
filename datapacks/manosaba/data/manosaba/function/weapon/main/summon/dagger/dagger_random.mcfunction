
#dagger all
function manosaba:weapon/main/summon/dagger/dagger_all

#protect tag
tag @e[type=item_display,tag=weapon_display,tag=dagger,limit=1,sort=random] add weapon_active

#kill other
kill @e[type=item_display,tag=dagger,tag=!weapon_active]


