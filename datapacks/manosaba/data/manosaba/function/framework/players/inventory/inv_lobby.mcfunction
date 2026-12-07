#clear
clear @s
#kill item
function lobby:trigger_items/item_kill
#temp tag +
tag @s add lobby_inv_reset
#schedule
schedule function lobby:trigger_items/lobby_inv 1t