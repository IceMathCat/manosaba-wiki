tag @s add picasso
execute if items entity @s weapon.mainhand red_dye[item_model="manosaba:picasso"] run schedule function props_mtiao:regive/common/picasso_mainhand 2t
execute if items entity @s weapon.offhand red_dye[item_model="manosaba:picasso"] run schedule function props_mtiao:regive/common/picasso_offhand 2t
playsound entity.player.levelup
tag @s add music
effect give @s speed 5 1 true
scoreboard players set @s music_time 100
schedule function props_mtiao:effection/beauty/music 2t
advancement revoke @s only props_mtiao:picasso
