#sort random -try
execute store result storage talent:data talent_test int 1.0 run random value 1..21

#func macro -test 
execute as @s run function talent:select/random_macro with storage talent:data