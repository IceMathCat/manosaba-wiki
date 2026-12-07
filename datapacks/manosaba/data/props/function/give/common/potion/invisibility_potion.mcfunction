give @s minecraft:iron_ingot[\
    item_model="minecraft:lingering_potion",\
    potion_contents={custom_color:8843518},\
    custom_name={\
        text:"未知的药水",\
        color:"blue",\
        bold:true,italic:false\
    },\
    lore=[\
        [{"text":"警告：使用该道具的最坏后果是死亡。除非你知道自己在干什么，请不要使用。","color":"red"}],\    
        [{"text":"主动药物","color":"#ff24c8"}],\
        [{"text":"一次性","color":red,"italic":false,"bold":true}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"？？？","italic":false,"color":"blue"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"不知谁人遗留的药水，并没有标注是什么药。","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"按照常识来讲，应该不能随便喝药，尤其是不知道是什么药的药吧...","italic":false,"color":"gray"}]\
        ],\
    tooltip_display={hidden_components:[potion_contents]},\    
    consumable={\
        animation:drink,\
        has_consume_particles:false,\
        consume_seconds:1.6,\
        sound:"minecraft:entity.witch.drink",\
        on_consume_effects:[\
            {\
                type:"apply_effects",\
                "effects":[\
                    {\
                        id:"minecraft:invisibility",\
                        amplifier:0,\
                        duration:300,\
                        show_particles:false\
                    }\
                ]\
            }\
        ]\
    },\
    max_stack_size=1,\
    custom_data={potion:4}\
]
