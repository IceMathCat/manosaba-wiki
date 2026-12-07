$summon marker ~ ~ ~ {Tags:["apiGas","apiGasNew",$(gas_marker_tag)]}
$scoreboard players set @e[type=marker,sort=nearest,limit=1,tag=apiGasNew] apiGasAge $(gas_age)
$scoreboard players set @e[type=marker,sort=nearest,limit=1,tag=apiGasNew] apiGasDecayTime $(gas_decay_time)
$scoreboard players set @e[type=marker,sort=nearest,limit=1,tag=apiGasNew] apiGasDecayTimer $(gas_decay_time)
$scoreboard players set @e[type=marker,sort=nearest,limit=1,tag=apiGasNew] apiGasExpandTime $(gas_decay_time)
$scoreboard players set @e[type=marker,sort=nearest,limit=1,tag=apiGasNew] apiGasExpandTimer $(gas_decay_time)
tag @s remove apiGasNew