##接收参数 $(num) $(dz)
##storage
#1 red
$execute as @a[scores={num=$(num)}] positioned 1000 42 1000 run item replace block ~ ~ ~$(dz) container.4 from entity @s container.27
#2 orange
$execute as @a[scores={num=$(num)}] positioned 1000 42 1000 run item replace block ~ ~ ~$(dz) container.5 from entity @s container.28
#3 pink
$execute as @a[scores={num=$(num)}] positioned 1000 42 1000 run item replace block ~ ~ ~$(dz) container.6 from entity @s container.29
#4 yellow
$execute as @a[scores={num=$(num)}] positioned 1000 42 1000 run item replace block ~ ~ ~$(dz) container.7 from entity @s container.30