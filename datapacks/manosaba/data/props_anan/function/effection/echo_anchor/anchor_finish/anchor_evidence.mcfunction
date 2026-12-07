$summon item ~ ~ ~ {\
    Item:{\
        id:"minecraft:amethyst_shard",\
        components:{\
            item_model:"manosaba:echo",\
            custom_name:{text:"观测水晶",color:"white",bold:true,italic:false},\
            lore:[\
                [{"text":"线索","color":"#A9E5FE"}],\
                [{text:"该道具掉落物状态可被调查",color:gold,italic:false,bold:true}],\
                "",\
                ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"记录结果：危险等级处于","color":gray,"italic":false},$(level),{text:"水平，以下为记录名单","color":gray,"italic":false}],\
                ["",{"text":"     ","italic":false,"color":"yellow"},$(raw_names)],\
        ],\
            custom_data:{surveyable:1b},\
            max_stack_size:1,\
            max_damage:1,\
            item_name:"special_clue"\
        },\
    },\
    PickupDelay:60,\
}
#这里，有一个max_damage,我用它来存储额外的行数信息
#然后名称这里我说一下吧
#hao
#    lore:[\
#        [{"text":"线索","color":"#A9E5FE"}],\
#        [{text:"该道具掉落物状态可被调查",color:gold,italic:false,bold:true}],\
#        "",\
#        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"记录结果：危险等级处于","color":gray,"italic":false},$(level),{text:"水平，以下为记录名单","color":gray,"italic":false}],\
#        ["",{"text":"     ","italic":false,"color":"yellow"},$(raw_names)],\
#        ]