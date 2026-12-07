##由 inv_main 调用 --(trigger-->inv_monitor) 接受参数 entity @s(Corpse)
##$(CustomName)值为尸体主人的num值

#storage num
$data merge storage relic:data {num:$(CustomName)}
#calc.
$scoreboard players set relic:dz num $(CustomName)
scoreboard players remove relic:dz num 1
#storage dz
execute store result storage relic:data dz int 1.0 run scoreboard players get relic:dz num


##反映射尸体背包 -edc 1
$execute at @s as @a[tag=inv_changed,scores={EditCorpse=$(CustomName)},distance=..2] run function manosaba:framework/corpse/relic/recast_relic_macro with storage relic:data
# $execute at @s as @a[tag=inv_changed,scores={EditCorpse=$(CustomName)},distance=..2] run tellraw @a {text:"[RECAST] recast_relic_macro run",color:green}

##调用尸体背包储存 -edc 0
#edc赋值 0 -> -CsN
$execute at @s as @a[tag=inv_changed,scores={EditCorpse=0},distance=..2] run scoreboard players set @s EditCorpse -$(CustomName)
#二次调用
$execute as @a[tag=inv_changed,scores={EditCorpse=-$(CustomName)}] run tag @s add relic_delayfunc
execute if entity @a[tag=relic_delayfunc] run schedule function manosaba:framework/corpse/relic/delayfunc_main 1t

#storage reset
data remove storage relic:data num
data remove storage relic:data dz
#score reset
scoreboard players set relic:dz num 0

##调用范围检测进程
schedule clear manosaba:framework/corpse/relic/leave_range/select_cycle
function manosaba:framework/corpse/relic/leave_range/select_cycle

