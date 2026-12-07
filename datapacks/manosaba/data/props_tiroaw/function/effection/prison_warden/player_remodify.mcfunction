function api:forbid_hotbar/exit

effect clear @s invisibility
effect clear @s resistance
effect clear @s weakness
tag @s remove using_monitor
clear @s minecraft:open_eyeblossom

function props_tiroaw:api/item_operation/return_item