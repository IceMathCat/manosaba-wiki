execute as @e[tag=ex8_projectile] run spreadplayers -113.5 469.5 0 2.5 true @s
execute as @e[tag=ex8_projectile] at @s run tp @s ~ 38 ~
execute as @e[tag=ex8_projectile] run data modify entity @s Motion set value [0.0d,-0.5d,0.0d]
execute as @e[tag=ex8_projectile] run tag @s remove ex8_projectile

execute if score manosaba:data executingT matches 1.. run schedule function manosaba:framework/tribunal/execution/anim/8/ex8_launch_projectile 1t