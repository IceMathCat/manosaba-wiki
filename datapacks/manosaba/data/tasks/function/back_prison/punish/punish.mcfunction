#豁免
data modify storage props_tiroaw:data UUID set from entity @s UUID
function props_tiroaw:effection/standing/protect with storage props_tiroaw:data
execute if score @s punishTimer matches 0 run return run tellraw @s {"text":"牢房内的假人骗过了看守...",color:"green"}

#扣除血量上限
function props_tiroaw:api/health_operation/data_get {"data":-2}

#禁止移动
effect give @s slowness infinite 100 true
effect give @s weakness infinite 100 true
attribute @s jump_strength base set 0
scoreboard players set @s MP 0
tag @s add Magic_prohibition

function props_tiroaw:api/item_operation/switch_item
function props_tiroaw:api/item_operation/hotbar_clear

tellraw @s [{"text":"因\"夜不归宿\"被看守抓入了惩戒室...","color":"yellow"}]
tellraw @s [{"text":"*  将在下一次任务结束释放","color":"red"}]

##传送惩戒室
execute unless entity @a[scores={ready=1,dead=0,punishPos=1},limit=1] run scoreboard players set @s punishPos 1
execute unless entity @a[scores={ready=1,dead=0,punishPos=2},limit=1] run scoreboard players set @s punishPos 2
execute unless entity @a[scores={ready=1,dead=0,punishPos=3},limit=1] run scoreboard players set @s punishPos 3
execute unless entity @a[scores={ready=1,dead=0,punishPos=4},limit=1] run scoreboard players set @s punishPos 4
execute unless entity @a[scores={ready=1,dead=0,punishPos=5},limit=1] run scoreboard players set @s punishPos 5
execute unless entity @a[scores={ready=1,dead=0,punishPos=6},limit=1] run scoreboard players set @s punishPos 6
execute if entity @s[scores={ready=1,dead=0,punishPos=0}] store result score @s punishPos run random value 1..2
execute if score @s punishPos matches 1 run tp @s 427 -11 426
execute if score @s punishPos matches 2 run tp @s 413 -11 429
execute if score @s punishPos matches 3 run tp @s 399 -11 425
execute if score @s punishPos matches 4 run tp @s 399 -11 406
execute if score @s punishPos matches 5 run tp @s 413 -11 402
execute if score @s punishPos matches 6 run tp @s 427 -11 405
