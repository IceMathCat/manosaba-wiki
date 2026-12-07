advancement revoke @s only props_songbing:eastern_on
advancement revoke @s only props_songbing:eastern_give
#切换
execute if items entity @s weapon.mainhand minecraft:archer_pottery_sherd[minecraft:item_model="manosaba:eastern_master_off"] run return run function props_songbing:regive/common/master/on/master_mainhand
execute if items entity @s weapon.offhand minecraft:archer_pottery_sherd[minecraft:item_model="manosaba:eastern_master_off"] run return run function props_songbing:regive/common/master/on/master_offhand

