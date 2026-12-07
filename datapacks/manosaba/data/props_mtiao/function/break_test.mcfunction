#螺纹钢
execute if items entity @s weapon.mainhand copper_sword[item_model="manosaba:steel",damage=5] run function props_mtiao:break_give/rebar_break
#吸血鬼尖牙
execute if items entity @s weapon.mainhand feather[item_model="manosaba:vampire_tooth",damage=0] run function props_mtiao:break_give/vampire
