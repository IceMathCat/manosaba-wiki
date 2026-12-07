tag @s add beethoven
execute if items entity @s weapon.mainhand blue_dye[item_model="manosaba:beethoven"] run schedule function props_mtiao:regive/common/beethoven_mainhand 2t replace
execute if items entity @s weapon.offhand blue_dye[item_model="manosaba:beethoven"] run schedule function props_mtiao:regive/common/beethoven_offhand 2t replace
playsound entity.player.levelup
tag @s add paint
effect give @s strength 5 0 true
scoreboard players set @s paint_time 100
schedule function props_mtiao:effection/beauty/paint 2t replace
advancement revoke @s only props_mtiao:beethoven