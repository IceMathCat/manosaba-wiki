execute as @a[scores={ready=1,dead=0,role=5}] at @s run function wreckage:player/transit

##自调用
execute if score manosaba:data Gaming matches 1 run schedule function wreckage:wreckage_tick 1t replace
