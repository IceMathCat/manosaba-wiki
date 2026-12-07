#player tele
tp @a[scores={ready=1,dead=0},tag=isExecuting] -113.0 36 469.5
#entity clear
function manosaba:framework/tribunal/execution/anim/display_entity_clear
#build
execute positioned 1060 0 1175 run clone ~ ~ ~ ~20 ~35 ~20 -124 18 459 strict
#entity
