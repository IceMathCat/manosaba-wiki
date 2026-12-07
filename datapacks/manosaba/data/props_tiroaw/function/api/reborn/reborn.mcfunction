##属性重置
scoreboard players set @s ready 1
scoreboard players set @s dead 0
scoreboard players set @s Playing 1
scoreboard players set @s ghost_state 0
scoreboard players set @s health_operation 0
tag @s remove newdead

execute as @s run function manosaba:framework/reset/player_start

#时间戳同步
scoreboard players operation @s gameSec = manosaba:data gameSec

##魔法分发
function manosaba:game/operation/magic/magic_assign

##编号分发
scoreboard players set @s num 0
execute unless entity @a[scores={ready=1,dead=0,num=1}] run return run function props_tiroaw:api/reborn/num_assgin {"num":1}

execute unless entity @a[scores={ready=1,dead=0,num=2}] run return run function props_tiroaw:api/reborn/num_assgin {"num":2}

execute unless entity @a[scores={ready=1,dead=0,num=3}] run return run function props_tiroaw:api/reborn/num_assgin {"num":3}

execute unless entity @a[scores={ready=1,dead=0,num=4}] run return run function props_tiroaw:api/reborn/num_assgin {"num":4}

execute unless entity @a[scores={ready=1,dead=0,num=5}] run return run function props_tiroaw:api/reborn/num_assgin {"num":5}

execute unless entity @a[scores={ready=1,dead=0,num=6}] run return run function props_tiroaw:api/reborn/num_assgin {"num":6}

execute unless entity @a[scores={ready=1,dead=0,num=7}] run return run function props_tiroaw:api/reborn/num_assgin {"num":7}

execute unless entity @a[scores={ready=1,dead=0,num=8}] run return run function props_tiroaw:api/reborn/num_assgin {"num":8}

execute unless entity @a[scores={ready=1,dead=0,num=9}] run return run function props_tiroaw:api/reborn/num_assgin {"num":9}

execute unless entity @a[scores={ready=1,dead=0,num=10}] run return run function props_tiroaw:api/reborn/num_assgin {"num":10}

execute unless entity @a[scores={ready=1,dead=0,num=11}] run return run function props_tiroaw:api/reborn/num_assgin {"num":11}

execute unless entity @a[scores={ready=1,dead=0,num=12}] run return run function props_tiroaw:api/reborn/num_assgin {"num":12}

execute unless entity @a[scores={ready=1,dead=0,num=13}] run return run function props_tiroaw:api/reborn/num_assgin {"num":13}

execute unless entity @a[scores={ready=1,dead=0,num=14}] run return run function props_tiroaw:api/reborn/num_assgin {"num":14}

execute unless entity @a[scores={ready=1,dead=0,num=15}] run return run function props_tiroaw:api/reborn/num_assgin {"num":15}

execute unless entity @a[scores={ready=1,dead=0,num=16}] run return run function props_tiroaw:api/reborn/num_assgin {"num":16}

execute unless entity @a[scores={ready=1,dead=0,num=17}] run return run function props_tiroaw:api/reborn/num_assgin {"num":17}

execute unless entity @a[scores={ready=1,dead=0,num=18}] run return run function props_tiroaw:api/reborn/num_assgin {"num":18}

execute unless entity @a[scores={ready=1,dead=0,num=19}] run return run function props_tiroaw:api/reborn/num_assgin {"num":19}

execute unless entity @a[scores={ready=1,dead=0,num=20}] run return run function props_tiroaw:api/reborn/num_assgin {"num":20}
