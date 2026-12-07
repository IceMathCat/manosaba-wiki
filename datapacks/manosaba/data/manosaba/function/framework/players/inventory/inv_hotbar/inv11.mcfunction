###storage
#1
execute as @a[scores={num=11}] positioned 1000 42 1000 run item replace block ~ ~ ~10 container.0 from entity @s hotbar.0
#2
execute as @a[scores={num=11}] positioned 1000 42 1000 run item replace block ~ ~ ~10 container.1 from entity @s hotbar.1
#3
execute as @a[scores={num=11}] positioned 1000 42 1000 run item replace block ~ ~ ~10 container.2 from entity @s hotbar.2
#4
execute as @a[scores={num=11}] positioned 1000 42 1000 run item replace block ~ ~ ~10 container.3 from entity @s hotbar.3
#off
execute as @a[scores={num=11}] positioned 1000 42 1000 run item replace block ~ ~ ~10 container.8 from entity @s weapon.offhand