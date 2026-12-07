
data modify entity @s data.unlocking set value 0
$data modify entity @s data.total set value $(slot)
data modify entity @s data.Items set from block 1029 42 999 Items
tag @s add unfinish
data modify entity @s Invulnerable set value true
data modify entity @s NoGravity set value true