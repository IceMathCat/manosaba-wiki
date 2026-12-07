# say choose @s
#num get
execute store result storage player:dead num int 1.0 run scoreboard players get @s num

#func
#data synchronize
execute as @s at @s run function manosaba:framework/dead/data_synchronize with storage player:dead


##broadcast
#change beKilledBy to storage
execute store result storage player:dead murderNum int 1.0 run scoreboard players get @s beKilledBy
function manosaba:framework/dead/dead_broadcast/dead_broadcast with storage player:dead

#tag temp (-)
tag @s remove data_synchronize

#storage reset
data remove storage player:dead num