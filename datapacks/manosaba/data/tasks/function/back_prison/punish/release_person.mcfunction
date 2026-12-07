attribute @s jump_strength base set 0.42
effect clear @s weakness
effect clear @s slowness
tag @s remove Magic_prohibition
tag @s add return_item
function props_tiroaw:api/item_operation/return_item
tellraw @s {"text":"下次不要再迟到了哦~","color":"dark_red"}

execute as @s[scores={ready=1,dead=0,punishPos=1}] run tp @s 424 -12 420
execute as @s[scores={ready=1,dead=0,punishPos=2}] run tp @s 412 -12 420
execute as @s[scores={ready=1,dead=0,punishPos=3}] run tp @s 404 -12 420
execute as @s[scores={ready=1,dead=0,punishPos=4}] run tp @s 404 -12 411
execute as @s[scores={ready=1,dead=0,punishPos=5}] run tp @s 412 -12 411
execute as @s[scores={ready=1,dead=0,punishPos=6}] run tp @s 424 -12 411
scoreboard players set @s punishPos 0