
$execute if score @n[type=armor_stand,tag=anchor] anchor_id matches $(anchor_id) run return run function props_anan:asks/common/echo_use

summon armor_stand ~ ~ ~ {Invisible:1b,NoGravity:1b,Marker:1b,Tags:["anchor","uninitialized"],CustomName:'{"text":"锚点"}',attributes:[{id:scale,base:0.1}]}

$execute as @e[type=armor_stand,tag=uninitialized,tag=anchor] run scoreboard players set @s anchor_id $(anchor_id)
execute as @e[type=armor_stand,tag=uninitialized,tag=anchor] run scoreboard players set @s witchProg -1
execute as @e[type=armor_stand,tag=uninitialized,tag=anchor] run tag @s remove uninitialized

schedule function props_anan:effection/echo_anchor/anchor_tick 1s replace
execute as @e[type=armor_stand,tag=anchor,limit=1] run function props_anan:effection/echo_anchor/spread_ring/spread_ring
tellraw @s {"text":"水晶部署完成","color":"green"}