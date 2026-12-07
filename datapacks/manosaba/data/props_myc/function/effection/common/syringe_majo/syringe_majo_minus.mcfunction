##自调用计时器

#minus
scoreboard players remove @a[scores={ready=1,dead=0,syringeMajoMinus=1..}] syringeMajoMinus 1

#timeout
execute as @a[scores={ready=1,dead=0,syringeMajoMinus=1}] run function props_myc:effection/common/syringe_majo/syringe_majo_timeout

execute as @a[scores={ready=1,dead=0,syringeMajoMinus=1..}] at @s run particle minecraft:raid_omen ~ ~1 ~ 0.5 0.5 0.5 0.5 16

execute as @a[scores={ready=1,dead=0,syringeMajoMinus=1..}] at @s run playsound entity.warden.heartbeat ambient @s ~ ~ ~ 0.7 1.25

#tail
execute if entity @a[scores={ready=1,dead=0,syringeMajoMinus=1..}] run scoreboard players set manosaba:data isMajoMinusing 1
execute unless entity @a[scores={ready=1,dead=0,syringeMajoMinus=1..}] run scoreboard players set manosaba:data isMajoMinusing 0
#zdy
execute if score manosaba:data isMajoMinusing matches 1 run schedule function props_myc:effection/common/syringe_majo/syringe_majo_minus 1s