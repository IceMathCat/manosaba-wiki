execute as @a[scores={ready=1,dead=0,role=4}] run scoreboard players add @s wreckage_time 1
execute as @a[scores={ready=1,dead=0,role=4,wreckage_time=120..}] run scoreboard players add @s dwitchProg 15
execute as @a[scores={ready=1,dead=0,role=4,witchProg=70..,wreckage_time=120..}] run function wreckage:effect/wreckage_add
execute as @a[scores={ready=1,dead=0,role=4,wreckage_time=120..}] run scoreboard players set @s wreckage_time 0

execute as @a[scores={ready=1,dead=0,role=4,wreckage_count=1..}] run function wreckage:effect/wreckage_effect

##自调用
execute if score manosaba:data Gaming matches 1 run schedule function wreckage:wreckage_sec 1s replace
