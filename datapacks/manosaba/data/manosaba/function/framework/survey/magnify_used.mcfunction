#advancement
advancement revoke @s only manosaba:magnify

#first tip
execute if score @s isTipMagnify matches 0 run function manosaba:cue/tips/magnify_text

##尸体发现
#尸体调查
execute as @s if predicate manosaba:corpse_looking_at at @s if entity @n[distance=..3,tag=Corpse] run return run function manosaba:framework/corpse/corpse_check

##射线检测
function manosaba:framework/survey/magnify_ray/survey

