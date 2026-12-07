$item replace entity @s weapon.mainhand with minecraft:redstone_torch[\
    item_model="manosaba:resonance_laser",\
    item_name="unique",\
    custom_name={\
        text:"快速谐振步枪",\
        color:"red",\
        bold:true,italic:false\
    },\
    lore=[\
        {text:"发射单束高能激光，可经墙壁反射",color:white,bold:false,italic:true},\
        "",\
        {text:"在对魔法的研究中，我们掌握了更加高效的能量转换方式",color:gray,bold:false,italic:true},\
        {text:"单兵能量武器将不再是小说中的幻想        -某研究员",color:gray,bold:false,italic:true},\
        {text:"weapon",color:"red",bold:true,italic:true}\
    ],\
    consumable={\
        animation:"none",\
        has_consume_particles:false,\
        consume_seconds:0,\
        sound:{sound_id:""}\
    },\
    use_cooldown={seconds:0.2,cooldown_group:energy_props},\
    max_stack_size=1,\
    max_damage=10,\
    damage=$(damage),\
    custom_data={\
        resonance_laser:1\
    },\
] 1 
tag @s remove main_laser