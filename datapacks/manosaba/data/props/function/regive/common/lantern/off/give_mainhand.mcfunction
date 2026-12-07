$item replace entity @s weapon.mainhand with \
minecraft:redstone[\
    item_model="minecraft:soul_lantern",\
    custom_name={\
        text:"灯笼",\
        color:"green",\
        bold:true,italic:false\
    },\
    lore=[\
        [{"text":"杂项","color":"#69ff24"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"造型别致的灯笼，可以照亮黑暗。","italic":false,"color":"gray"}],\
        ],\
    max_stack_size=1,\
    max_damage=90,\
    damage=$(damage),\
    consumable={\
        animation:"none",\
        has_consume_particles:false,\
        consume_seconds:0.2,\
        sound:"minecraft:block.lantern.hit"\
    },\
    use_cooldown={\
        cooldown_group:"lantern",\
        seconds:1\
    }\
]
