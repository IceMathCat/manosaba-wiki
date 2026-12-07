
execute store result storage props:echo anchor_id int 1 run scoreboard players get @s anchor_id
execute at @s as @a[scores={ready=1,dead=0},distance=..10] run function props_anan:effection/echo_anchor/anchor_update with storage props:echo
