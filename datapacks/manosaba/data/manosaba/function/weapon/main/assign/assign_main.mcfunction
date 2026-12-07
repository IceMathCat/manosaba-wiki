
#kill
kill @e[type=item_display,tag=weapon_display]

#calc alive c
execute as @a[scores={ready=1,dead=0}] run scoreboard players add weapon:data alive 1

##assign
#chisel
function manosaba:weapon/main/summon/chisel/chisel_random
#stone
function manosaba:weapon/main/summon/stone/stone_random
#shortspear
function manosaba:weapon/main/summon/shortspear/shortspear_random
#trainsword
function manosaba:weapon/main/summon/trainsword/trainsword_random
#cue
function manosaba:weapon/main/summon/cue/cue_random
#burnstick
function manosaba:weapon/main/summon/burnstick/burnstick_random
#fireaxe
function manosaba:weapon/main/summon/fireaxe/fireaxe_random
#brick
function manosaba:weapon/main/summon/brick/brick_random
#baton
function manosaba:weapon/main/summon/baton/baton_random
#revolver
function manosaba:weapon/main/summon/revolver/revolver_random
#dagger
function manosaba:weapon/main/summon/dagger/dagger_random
#rapier
function manosaba:weapon/main/summon/rapier/rapier_random

##all
#candlestand
function manosaba:weapon/main/summon/candlestand/candlestand_all
#crossbow
function manosaba:weapon/main/summon/crossbow/crossbow_all


#end
scoreboard players reset weapon:data alive