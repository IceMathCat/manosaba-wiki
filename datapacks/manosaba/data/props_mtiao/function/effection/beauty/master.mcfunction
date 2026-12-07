tag @s add master_a
execute if items entity @s weapon.mainhand purple_dye[item_model="manosaba:master"] run schedule function props_mtiao:regive/common/master_mainhand 2t
execute if items entity @s weapon.offhand purple_dye[item_model="manosaba:master"] run schedule function props_mtiao:regive/common/master_offhand 2t
playsound entity.player.levelup
tag @s add master 
effect give @s strength 10 0 true
effect give @s speed 10 1 true
effect give @s absorption 10 2 true
effect give @s resistance 10 0 true
scoreboard players set @s master_time 200
schedule function props_mtiao:effection/beauty/art 2t
advancement revoke @s only props_mtiao:master