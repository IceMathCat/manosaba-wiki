#sound
execute as @a at @s run playsound block.beacon.deactivate ambient @s ~ ~ ~ 1 0.75

#reload
data modify storage game:logs_role role1 set value []
data modify storage game:logs_role role2 set value []
data modify storage game:logs_role role3 set value []
data modify storage game:logs_role role4 set value []

execute store result score manosaba:data alive run data get storage game:logs playerNum
execute store result storage game:logs_role num int 1 run scoreboard players get manosaba:data alive
function manosaba:game/logs/role_log/report/macro with storage game:logs_role

data modify storage game:logs_role role1 append value {text:""}
data modify storage game:logs_role role2 append value {text:""}
data modify storage game:logs_role role3 append value {text:""}
data modify storage game:logs_role role4 append value {text:""}

function manosaba:game/logs/role_log/report/report with storage game:logs_role