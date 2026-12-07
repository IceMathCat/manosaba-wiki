
#minus
execute as @a[scores={ready=1,dead=0}] unless score @s cd1d matches -1 run function magic:api/cd/decrement/cd1/cd1_execute

#minus
execute as @a[scores={ready=1,dead=0}] unless score @s cd2d matches -1 run function magic:api/cd/decrement/cd2/cd2_execute

#minus
execute as @a[scores={ready=1,dead=0}] unless score @s cd3d matches -1 run function magic:api/cd/decrement/cd3/cd3_execute

#minus
execute as @a[scores={ready=1,dead=0}] unless score @s mcd1d matches -1 run function magic:api/cd/decrement/mcd1/mcd1_execute

#minus
execute as @a[scores={ready=1,dead=0}] unless score @s mcd2d matches -1 run function magic:api/cd/decrement/mcd2/mcd2_execute

#loop
execute if score manosaba:data Gaming matches 1 run schedule function magic:api/cd/decrement/cd_minus_loop 2t