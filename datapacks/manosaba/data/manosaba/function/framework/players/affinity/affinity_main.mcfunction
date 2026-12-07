##自调用

#抱团判定
execute as @a[scores={ready=1,dead=0}] run function manosaba:framework/players/affinity/witchprog_regen/group/grouping_check

#zdy
execute if score manosaba:data Gaming matches 1 run schedule function manosaba:framework/players/affinity/affinity_main 10s