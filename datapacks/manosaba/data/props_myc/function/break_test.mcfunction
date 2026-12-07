#烛台
execute if items entity @s weapon.mainhand blaze_rod[item_model="manosaba:candlestand",damage=3] run return run function props_myc:break_give/candlestand_break
#粗树枝
execute if items entity @s weapon.mainhand feather[item_model="manosaba:branch",damage=5] run return run function props_myc:break_give/branch_break
#覆碳砖
execute if items entity @s weapon.mainhand feather[item_model="manosaba:brick",damage=6] run return run function props_myc:break_give/carbonized_brick_break
#凿刻刀
execute if items entity @s weapon.mainhand feather[item_model="manosaba:chisel",damage=5] run return run function props_myc:break_give/chisel_break
#练习剑
execute if items entity @s weapon.mainhand copper_sword[item_model="manosaba:wooden_sword",damage=6] run return run function props_myc:break_give/train_sword_break
#消防斧
execute if items entity @s weapon.mainhand feather[item_model="manosaba:fireaxe",damage=9] run return run function props_myc:break_give/fireaxe_break
#花盆
execute if items entity @s weapon.mainhand feather[item_model="manosaba:flowerpot",damage=1] run return run function props_myc:break_give/flowerpot_break