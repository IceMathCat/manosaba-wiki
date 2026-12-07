##接受参数 $(num) $(dz)

# #debug
# tellraw @a {text:"[CAST] cast_relic_macro run",color:gold}

##正向映射
#物品映射
#1
$execute positioned 1000 42 1000 run item replace entity @s container.18 from block ~ ~ ~$(dz) container.0
#2
$execute positioned 1000 42 1000 run item replace entity @s container.19 from block ~ ~ ~$(dz) container.1
#3
$execute positioned 1000 42 1000 run item replace entity @s container.20 from block ~ ~ ~$(dz) container.2
#4
$execute positioned 1000 42 1000 run item replace entity @s container.21 from block ~ ~ ~$(dz) container.3
#饰品映射
#1 green
$execute positioned 1000 42 1000 run item replace entity @s container.22 from block ~ ~ ~$(dz) container.4
#2 orange
$execute positioned 1000 42 1000 run item replace entity @s container.23 from block ~ ~ ~$(dz) container.5
#3 pink
$execute positioned 1000 42 1000 run item replace entity @s container.24 from block ~ ~ ~$(dz) container.6
#4 yellow
$execute positioned 1000 42 1000 run item replace entity @s container.25 from block ~ ~ ~$(dz) container.7
#offhand
$execute positioned 1000 42 1000 run item replace entity @s container.26 from block ~ ~ ~$(dz) container.8

