tag @s add highlighter
execute if items entity @s weapon.mainhand minecraft:gold_nugget[item_model="manosaba:highlighter"] run schedule function props_songbing:regive/common/highlighter/highlighter_mainhand 2t replace
execute if items entity @s weapon.offhand minecraft:gold_nugget[item_model="manosaba:highlighter"] run schedule function props_songbing:regive/common/highlighter/highlighter_offhand 2t replace
advancement revoke @s only props_songbing:highlighter_use
execute if score @s color_select matches 0 run function props_songbing:effection/highlight/painter_skill/yellow
execute if score @s color_select matches 1 run function props_songbing:effection/highlight/painter_skill/red
execute if score @s color_select matches 2 run function props_songbing:effection/highlight/painter_skill/blue
execute if score @s color_select matches 3 run function props_songbing:effection/highlight/painter_skill/purple
schedule function props_songbing:effection/highlight/highlighter_end 2t replace
