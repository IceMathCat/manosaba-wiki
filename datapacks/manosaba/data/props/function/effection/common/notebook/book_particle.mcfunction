execute as @e[type=item,tag=savingbook] at @s run particle minecraft:end_rod ~ ~ ~ 0.1 0.1 0.1 0.15 3
execute if score manosaba:data Gaming matches 1 run schedule function props:effection/common/notebook/book_particle 50t replace
