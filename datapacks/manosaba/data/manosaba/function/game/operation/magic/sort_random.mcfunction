##接收参数 $(num)
#sort random -try
execute store result storage magic:data sort_test int 1.0 run random value 1..24
#func macro -test
execute as @s run function manosaba:game/operation/magic/sort_random_macro with storage magic:data

