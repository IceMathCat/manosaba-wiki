
$data modify storage game:player.$(num) name set from block 1000 45 999 Items[$(num)].components."minecraft:item_name".hover_event.name
$execute store result storage game:player.$(num) role int 1 run scoreboard players get @s role
$data modify storage game:player.$(num) num set value $(num)
