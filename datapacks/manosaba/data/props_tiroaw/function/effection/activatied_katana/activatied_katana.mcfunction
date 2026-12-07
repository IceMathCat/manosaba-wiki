tag @a remove katana
tag @s add katana
#判定开始
scoreboard players set @s PropsBool 0
execute at @s as @a[scores={ready=1,dead=0},distance=..4,tag=!katana] run scoreboard players remove @p[tag=katana] PropsBool 7
execute if score @s PropsBool matches 0 run return fail
#执行击杀
tellraw @s {text:"\n你的一部分，随着他们的生命一并消逝了\n",color:dark_red,italic:true,bold:true}
tellraw @a[scores={ready=1,dead=0},distance=..4,tag=!katana] {text:"\n这柄刀从未忘记，她最后许愿时灼热的颤抖\n",color:dark_red,italic:true,bold:true}
execute as @a[scores={ready=1,dead=0},distance=..4,tag=!katana] run damage @s 30 starve by @p[tag=katana]
#进入冷却
scoreboard players set @s attack_cooling 11
#扣血
execute store result storage manosaba:katana data int 1 run scoreboard players get @s PropsBool
function props_tiroaw:api/health_operation/data_get with storage manosaba:katana

