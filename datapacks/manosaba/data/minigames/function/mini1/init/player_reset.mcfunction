##玩家组件
scoreboard players set @s g1Operation 0
scoreboard players set @s g1Accumulate 0
scoreboard players set @s g1DefendCD 0

#attributes
function minigames:mini1/init/attributes_remove
function minigames:mini1/main/attributes/unfreeze

#temp tag
tag @s remove g1Defend
tag @s remove g1Attack