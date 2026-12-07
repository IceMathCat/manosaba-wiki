advancement revoke @s only props_tiroaw:tourniquet
execute unless score @s bleed_degree matches 1.. run return 0
return run function damage:damages/bleed_damage/bleed_clear