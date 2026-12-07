advancement revoke @s only props_songbing:eastern_off
advancement revoke @s only props_songbing:eastern_clear
execute if items entity @s weapon.mainhand minecraft:angler_pottery_sherd[minecraft:item_model="manosaba:eastern_master_on"] run return run function props_songbing:regive/common/master/off/master_mainhand
execute if items entity @s weapon.offhand minecraft:angler_pottery_sherd[minecraft:item_model="manosaba:eastern_master_on"] run return run function props_songbing:regive/common/master/off/master_offhand

