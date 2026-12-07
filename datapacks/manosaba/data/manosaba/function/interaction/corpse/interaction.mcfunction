advancement revoke @s only manosaba:interaction/corpse
#return
execute unless predicate manosaba:is_sneaking if score @s isTipCorpseCarryT matches 1.. run return fail
execute unless entity @s[nbt=!{SelectedItem:{}}] run return 0
execute if entity @s[tag=carrying] run return 0
execute unless predicate manosaba:is_sneaking run scoreboard players set @s isTipCorpseCarryT 3
execute unless predicate manosaba:is_sneaking run return run tellraw @s [{text:"*  "},{"text":"下蹲以抱起尸体，若要调查请先指向别的地方使用放大镜",color:"yellow",italic:true}]


function manosaba:interaction/corpse/traget_get with entity @s