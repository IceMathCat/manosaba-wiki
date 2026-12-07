# #小游戏进程终止
# function #minigames:minigame_reset
# function #minigames:reset
# execute as @a[scores={Playing=2}] run function #minigames:player_reset
# scoreboard players set @a[scores={Playing=2,ready=0}] Playing 0
# scoreboard players set @a[scores={Playing=2,ready=1}] Playing 1

#daylight false
gamerule doDaylightCycle false
#resistance
effect give @a[scores={ready=1,dead=0}] resistance infinite 255 true

#尸体编辑状态结束
execute as @a[scores={EditCorpse=1}] run function manosaba:framework/corpse/relic/leave_range/leave_clear

#存储玩家魔力值
execute as @a[scores={ready=1,dead=0}] run scoreboard players operation @s MPsave = @s MP
#清空玩家魔力值
scoreboard players set @a[scores={ready=1,dead=0}] MP 0

#魔力值自然恢复关闭
schedule clear manosaba:framework/players/mp/regeneration
#越狱进度隐藏
bossbar set exit visible false
schedule clear manosaba:game/exitprog/exitprog_display

#尸体过期标记
tag @e[type=mannequin,tag=Corpse] add overdate

##场景清理
#掉落物
execute as @e[type=item,tag=!clues] unless entity @s[nbt={Item:{components:{"minecraft:custom_data":{surverable:1b}}}}] run kill @s
kill @e[type=item,tag=Corpse,scores={discovered=1}] 
#已发现线索
kill @e[tag=clues,scores={discovered=1}]
#已发现尸体
execute as @e[type=mannequin,tag=Corpse,scores={discovered=1}] at @s run tp @s ~ ~-100 ~
kill @e[type=mannequin,tag=Corpse,scores={discovered=1}]
execute as @e[type=interaction,tag=Corpse] unless predicate {\
    "condition":"entity_properties",\
    "entity":"this",\
    "predicate":{vehicle:{"type":"mannequin"}}\
} run kill @s

#未发现实体附近血迹保护
execute as @e[type=mannequin,tag=Corpse,scores={discovered=0}] at @s run tag @e[type=block_display,tag=blood,distance=..20] add clue_protection
#清理不必要血迹
kill @e[type=block_display,tag=blood,tag=!clue_protection]
#未发现实体附近线索保护
execute as @e[type=mannequin,tag=Corpse,scores={discovered=0}] at @s run tag @e[type=item,tag=clue_tip,distance=..20] add clue_protection
#清理不必要线索
kill @e[type=item,tag=clue_tip,tag=!clue_protection]

#temp tag (-)
tag @e[type=block_display,tag=blood] remove clue_protection

#常加载区块卸载
function manosaba:game/tickingarea/all_unload
#监狱区域区块常加载
function manosaba:game/tickingarea/prison_forceload

#sound stop
stopsound @a
#lobby dead player spect.
team join Dead @a[scores={ready=1,dead=1}]
# gamemode spectator @a[scores={ready=1,dead=1},gamemode=!creative]

#scores
scoreboard players set manosaba:data tribunalT 540
scoreboard players set manosaba:data judging 1
scoreboard players set manosaba:data judge_start 1
scoreboard players add manosaba:data case 1
#title
title @a times 5 50 3
title @a subtitle [{text:">> ",color:gold,bold:true,italic:false},{text:"第 ",color:yellow,bold:true,italic:false},{score:{name:"manosaba:data",objective:"case"},color:red,bold:true,italic:false},{text:"  案",color:yellow,bold:true,italic:false},{text:" <<",color:gold,bold:true,italic:false}]
title @a title [{text:"◈ 开庭 ◈",color:white,bold:true}]
#sound
execute as @a[scores={Playing=0..1,volume=3}] at @s run playsound manosaba:bell ambient @s ~ ~ ~ 0.3
execute as @a[scores={Playing=0..1,volume=2}] at @s run playsound manosaba:bell ambient @s ~ ~ ~ 0.1
execute as @a[scores={Playing=0..1,volume=1}] at @s run playsound manosaba:bell ambient @s ~ ~ ~ 0.05
#attributes
execute as @a[scores={ready=1,dead=0}] run attribute @s movement_speed base set 0.0
execute as @a[scores={ready=1,dead=0}] run attribute @s jump_strength base set 0.0
#开始自调用组件
function manosaba:framework/tribunal/tribunal_title

#玩家名称显示
function manosaba:framework/tribunal/nametag_visible

#任务Bossbar隐藏
bossbar set task1 visible false
bossbar set task2 visible false 
bossbar set task3 visible false
bossbar set task4 visible false
bossbar set task5 visible false
bossbar set task6 visible false
bossbar set task7 visible false
bossbar set task8 visible false
bossbar set task9 visible false
bossbar set task10 visible false
bossbar set task11 visible false
bossbar set task12 visible false
bossbar set task13 visible false
bossbar set task14 visible false
bossbar set task15 visible false
bossbar set task16 visible false
bossbar set task17 visible false
bossbar set task18 visible false
bossbar set task19 visible false
bossbar set task20 visible false
bossbar set taskgroup visible false
bossbar set task_special visible false

#档案替换
execute as @a[scores={ready=1,dead=0}] run function manosaba:interactive_props/give/profile