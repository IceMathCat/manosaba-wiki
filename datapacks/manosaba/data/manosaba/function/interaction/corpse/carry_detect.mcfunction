
execute as @a[tag=carrying] unless predicate manosaba:is_sneaking run function manosaba:interaction/corpse/putdown with entity @s

execute as @a[tag=carrying] run function manosaba:interaction/corpse/carry_effect with entity @s

execute if entity @a[tag=carrying] run schedule function manosaba:interaction/corpse/carry_detect 1t