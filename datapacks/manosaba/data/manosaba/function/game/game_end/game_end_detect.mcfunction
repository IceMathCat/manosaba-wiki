##自调用组件 --判定阵营胜利+游戏结束
execute if block 1036 42 1007 lever[powered=true] run return 0
execute unless score manosaba:data day matches 1.. run return 0
#计算存活人数
scoreboard players set #game:alive alive 0
execute as @a[scores={ready=1,dead=0}] run scoreboard players add #game:alive alive 1

execute if score #game:alive alive matches 2 as @a[scores={ready=1,dead=0,role=3},tag=!cane_given] run function props_tiroaw:give/unique/cane/cane

#预备魔女胜利
execute if score manosaba:data exitProg matches 100.. run return run schedule function manosaba:game/game_end/game_end_1 3s

execute unless entity @a[scores={ready=1,dead=0,role=2}] unless entity @a[scores={ready=1,dead=0,role=3}] unless entity @a[scores={ready=1,dead=0,role=4}] if entity @a[scores={ready=1,dead=0,role=1}] run return run schedule function manosaba:game/game_end/game_end_1 3s

#魔女胜利
execute unless entity @a[scores={ready=1,dead=0,role=1}] unless entity @a[scores={ready=1,dead=0,role=4}] unless score #game:alive alive matches 0 run return run schedule function manosaba:game/game_end/game_end_2 3s

#杀意魔女胜利
execute if score #game:alive alive matches 1 as @a[scores={ready=1,dead=0,role=4}] run return run schedule function manosaba:game/game_end/game_end_3 3s

#无人生还
execute if score #game:alive alive matches 0 run return run schedule function manosaba:game/game_end/game_end_4 3s

#自调用
execute if score manosaba:data Gaming matches 1 run schedule function manosaba:game/game_end/game_end_detect 1s
