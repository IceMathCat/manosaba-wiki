
#对魔女玩家进行初始化
function manosaba:framework/players/role/role_assign/majo_operation

#解除定身
execute as @a[scores={ready=1,dead=0}] run attribute @s movement_speed base set 0.1
execute as @a[scores={ready=1,dead=0}] run attribute @s jump_strength base set 0.42

#魔法道具分发 -MagicProps
function manosaba:framework/players/magic/magic_props_give

#物品栏初始化
#as @a[scores={ready=1,dead=0}] function manosaba:framework/players/inventory/slot_limit/inv_test_force

#text
tellraw @a[scores={ready=1,dead=0}] [{text:"* ",color:white,italic:false},{text:" 魔力值恢复、玩家受伤将在第一次任务结束后逐步解禁，请注意...",color:red,italic:true}]
execute as @a at @s run playsound entity.item.pickup ambient @s ~ ~ ~ 1 0.75

#压力值判定开始
function manosaba:framework/players/witchprog/witchprog_check

#调用任务开始组件
scoreboard players set manosaba:data day 0
schedule function tasks:task_frame/daily_task_start 8s

#清理上一轮尸体&线索
kill @e[type=mannequin,tag=Corpse]
execute as @e[type=interaction,tag=Corpse] unless predicate {\
    "condition":"entity_properties",\
    "entity":"this",\
    "predicate":{vehicle:{"type":"mannequin"}}\
} run kill @s
function clues:clue_reset

#流血
function damage:damages/bleed_damage/bleed_main

#武器刷新
function manosaba:weapon/main/assign/assign_main
