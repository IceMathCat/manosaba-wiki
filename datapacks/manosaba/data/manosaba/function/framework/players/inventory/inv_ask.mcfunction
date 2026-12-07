##物品栏组件quest

#mode test
execute if entity @s[gamemode=creative] run advancement revoke @s only manosaba:inv_monitor
execute if entity @s[gamemode=creative] run return fail

#gaming test
execute if score manosaba:data Gaming matches 0 as @s at @s run return run function manosaba:framework/players/inventory/inv_lobby

#condition
execute if score manosaba:data Gaming matches 1 as @s[scores={ready=1,dead=0}] run return run function manosaba:framework/players/inventory/inv_main
execute as @s[scores={ready=0,dead=0,Playing=0},team=!noclib] run return run function manosaba:framework/players/inventory/inv_noplaying
execute if score minigame:data miniGaming matches 0 as @s[scores={Playing=2},team=!noclib] run return run function manosaba:framework/players/inventory/inv_noplaying
execute as @s[scores={ready=1,dead=1}] unless score @s scp3001Status matches 1.. run return run function manosaba:framework/players/inventory/inv_noplaying
#advancement revoke
advancement revoke @s only manosaba:inv_monitor