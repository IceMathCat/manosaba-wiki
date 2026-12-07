item replace entity @a[tag=regive8c] hotbar.7 with coal\
    [custom_name=\
        [\
            {text:"▣",color:white,bold:false,italic:false},\
            {text:"回魂",color:"#cfcfcf",bold:true,italic:false},\
            {text:"▣",color:white,bold:false,italic:false}\
        ],\
    lore=\
        [\
            {text:""},\
            {text:"提前结束隐身和额外速度,回到假身的位置",color:white,bold:false,italic:true},\
            {text:"如果假身死亡也会提前结束效果",color:white,bold:false,italic:true},\
        ],\
    item_model="magics:magic_8c",\
    consumable=\
        {\
            consume_seconds:0,\
            animation:bow,\
            has_consume_particles:false,\
            sound:intentionally_empty\
        },\
    custom_data={"noDrop":1b}]

tag @a remove regive8c