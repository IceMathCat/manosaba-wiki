#execute store result score @s PropsTime run time query gametime
#execute if score @s PropsTime < @s KatanaTime run return fail
#scoreboard players add @s PropsTime 20
#execute store result score @s KatanaTime run scoreboard players get @s PropsTime

tag @a remove katana
tag @s add katana
scoreboard players set @s PropsBool 0
execute unless entity @a[scores={ready=1,dead=0},distance=..4,tag=!katana] run scoreboard players set @s PropsBool 1
execute if score @s PropsBool matches 1 run return fail
clear @s minecraft:bell[minecraft:item_model="manosaba:katana"]
tellraw @a[scores={ready=1,dead=0},distance=..4] {text:"\n这柄刀从未忘记，她最后许愿时灼热的颤抖\n\n",color:dark_red,italic:true,bold:true}
execute at @s as @a[scores={ready=1,dead=0},distance=..4] run damage @s 30 starve by @p[tag=katana]
damage @s 30 starve
