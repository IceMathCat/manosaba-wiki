
execute if items entity @s weapon.mainhand minecraft:breeze_rod[item_model="manosaba:simple_short_spear",damage=6] run function clues:api/broken_item/broken_replace {\
    name:"断裂的简易短矛",\
    color:"white",\
    desc:[{text:"一根折断的中庭栅栏，其尖端留有少量血液","color":"gray","italic":false}],\
    item_model:"manosaba:broken_simple_short_spear",\
}

execute if items entity @s weapon.mainhand minecraft:breeze_rod[item_model="manosaba:dagger",damage=11] run function clues:api/broken_item/broken_replace {\
    name:"损坏的匕首",\
    color:"white",\
    desc:[{text:"刀身缺损，刀刃钝化，显然已经无法使用","color":"gray","italic":false}],\
    item_model:"manosaba:broken_dagger",\
}


execute if items entity @s weapon.mainhand minecraft:breeze_rod[item_model="manosaba:cue",damage=6] run function clues:api/broken_item/broken_replace {\
    name:"断裂的台球杆",\
    color:"white",\
    desc:[{text:"一根折断的台球杆","color":"gray","italic":false}],\
    item_model:"manosaba:broken_cue",\
}
