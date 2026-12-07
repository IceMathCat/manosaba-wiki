##loop 2t

#
execute as @a[scores={ready=1,dead=0}] unless score @s dMP matches 0 run function magic:api/mp/change/dmp_check

# 
execute if score manosaba:data Gaming matches 1 run schedule function magic:api/mp/change/mp_change_loop 1t