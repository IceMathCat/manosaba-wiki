##自调用计时器

#minus
scoreboard players remove @a[scores={ready=1,dead=0,syringeShrinkMinus=1..}] syringeShrinkMinus 1

#timeout
execute as @a[scores={ready=1,dead=0,syringeShrinkMinus=1}] run function props_myc:effection/common/syringe_shrink/shrink_timeout

#tail
execute if entity @a[scores={ready=1,dead=0,syringeShrinkMinus=1..}] run scoreboard players set manosaba:data isShrinkMinusing 1
execute unless entity @a[scores={ready=1,dead=0,syringeShrinkMinus=1..}] run scoreboard players set manosaba:data isShrinkMinusing 0
#zdy
execute if score manosaba:data isShrinkMinusing matches 1 run schedule function props_myc:effection/common/syringe_shrink/shrink_minus 1s