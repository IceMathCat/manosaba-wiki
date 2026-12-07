#撤销进度
advancement revoke @s only props_mtiao:eject_button
#庭审截停
execute if score manosaba:data judging matches 1 if score manosaba:data surveyT matches 0 run return 0
#清除按钮本体防重复使用
clear @s minecraft:resin_brick 1
#punishTimer禁闭计分项
scoreboard players set @s punishTimer 1
#粒子
particle trial_spawner_detection_ominous ~ ~1 ~ 0.5 0.5 0.5 0.1 100
particle trial_spawner_detection_ominous ~ ~2 ~ 0.5 0.5 0.5 0.1 100
#音效
playsound entity.enderman.teleport master @a ~ ~ ~
#禁止移动
effect give @s slowness infinite 100 true
effect give @s weakness infinite 100 true
attribute @s jump_strength base set 0
scoreboard players set @s MP 0
tag @s add Magic_prohibition

function props_tiroaw:api/item_operation/switch_item
function props_tiroaw:api/item_operation/hotbar_clear
#传送禁闭室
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
#反馈

tellraw @s [{"text":"你并不清楚发生了什么，但鬼使神差地按下了按钮","color":"yellow"}]
tellraw @s [{"text":"*  将在下一次任务结束释放","color":"red"}]
execute as @s at @s run playsound manosaba:notice player @s

function clues:api/broken_item/broken_summon {\
        name:"按钮空壳",\
        color:"dark_purple",\
        desc:[{"text":"只剩空壳的按钮,魔力已消失殆尽",color:"white",italic:false,bold:false}],\
        item_model:"manosaba:button_clue"}