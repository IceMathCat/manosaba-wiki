#荧光笔
execute if items entity @s weapon.mainhand minecraft:feather[item_model="manosaba:used_highlighter",damage=4] run function props_songbing:break_give/highlighter_break

#轻便长枪
execute if items entity @s weapon.mainhand minecraft:feather[item_model="manosaba:pike",damage=9] run function props_songbing:break_give/pike_break

#冈格尼尔（家用
execute if items entity @s weapon.mainhand minecraft:feather[item_model="manosaba:gungnir",damage=11] run function props_songbing:break_give/gungnir_break
execute if items entity @s weapon.mainhand minecraft:feather[item_model="manosaba:gungnir",damage=12] run function props_songbing:break_give/gungnir_break
