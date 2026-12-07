
#revolver all
function manosaba:weapon/main/summon/revolver/revolver_all

#protect tag
tag @e[type=item_display,tag=weapon_display,tag=revolver,limit=1,sort=random] add weapon_active

#kill other
kill @e[type=item_display,tag=revolver,tag=!weapon_active]


