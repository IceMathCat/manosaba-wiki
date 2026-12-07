
#baton all
function manosaba:weapon/main/summon/baton/baton_all

#protect tag
tag @e[type=item_display,tag=weapon_display,tag=baton,limit=1,sort=random] add weapon_active

#kill other
kill @e[type=item_display,tag=baton,tag=!weapon_active]


