advancement revoke @s only props:simple_spear
execute unless items entity @s weapon.mainhand minecraft:iron_chain run return fail
playsound minecraft:entity.item.break
item replace entity @s weapon.mainhand with \
minecraft:copper_chain[\
    item_model="manosaba:spear",\
    custom_name={\
        text:"简易长矛",\
        color:"red",\
        bold:true,italic:false\
    },\
    lore=[\
        "",\
        {text:"拥有极长的攻击距离",color:white,bold:false,italic:true},\
        {text:"可以从背后扎破彩色气球",color:white,bold:false,italic:true},\
        "",\
        {text:"i诺tv",color:"aqua",bold:false,italic:true},\
        {text:"weapon",color:red,bold:true,italic:true}\
    ],\
    max_stack_size=1,\
    max_damage=1,\
    damage=1\
]
