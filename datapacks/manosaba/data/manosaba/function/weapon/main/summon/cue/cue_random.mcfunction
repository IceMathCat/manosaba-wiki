
#cue all
function manosaba:weapon/main/summon/cue/cue_all

#random Count
execute unless score weapon:data alive matches 10.. store result score weapon:data cueC run random value 1..2
execute if score weapon:data alive matches 10.. store result score weapon:data cueC run random value 3..4

#protect tag
execute if score weapon:data cueC matches 1 run tag @e[type=item_display,tag=weapon_display,tag=cue,limit=1,sort=random] add weapon_active
execute if score weapon:data cueC matches 2 run tag @e[type=item_display,tag=weapon_display,tag=cue,limit=2,sort=random] add weapon_active
execute if score weapon:data cueC matches 3 run tag @e[type=item_display,tag=weapon_display,tag=cue,limit=3,sort=random] add weapon_active
execute if score weapon:data cueC matches 4 run tag @e[type=item_display,tag=weapon_display,tag=cue,limit=4,sort=random] add weapon_active

#kill other
kill @e[type=item_display,tag=cue,tag=!weapon_active]


