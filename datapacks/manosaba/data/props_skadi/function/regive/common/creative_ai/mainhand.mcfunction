item replace entity @a[tag=CreativeAIUsed] weapon.mainhand with minecraft:gunpowder[\
    custom_name={\
        text:"创造性AI",\
        color:"dark_purple",\
        bold:true,italic:false\
    },\
    lore=[\
        [{"text":"警告：使用该道具的最坏后果是死亡。除非你知道自己在干什么，请不要使用。","color":"red"}],\
        [{"text":"主动道具","color":"#00ffbf"}],\
        [{"text":"180.0s","bold":true,"italic":false,"color":"white"},{"text":" ⌚","italic":false,"bold":false,"color":"#ffd438"}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"根据顺序判定：血量≤10时获得2个绷带；饱食度≤12时获得2两个面包；意志力≤🙂时大幅提升意志力","italic":false,"color":"blue"}],\
        ["",{"text":"    ","italic":false,"color":"dark_aqua"},{"text":"不同阵营有不同的特殊效果：","italic":false,"color":"blue"}],\
        ["",{"text":"    ","italic":false,"color":"dark_aqua"},{"text":"预备魔女：第4次使用无效果，第5次使用时死亡","italic":false,"color":"blue"}],\
        ["",{"text":"    ","italic":false,"color":"dark_aqua"},{"text":"杀意魔女/共犯/魔女：第3次开始每次使用获得1点武器获取进度；第8次使用后该道具损毁并获得毁灭性AI","italic":false,"color":"blue"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"似乎是某个会编程的前辈留下的酷似电脑的小玩意。","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"为什么将精致的它随手丢掉了...？","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"SCP-079","color":"light_purple"}]\
        ],\
    use_cooldown={seconds:180,cooldown_group:"manosaba:creative_ai"},\
    consumable={\
    has_consume_particles:false,\
    consume_seconds:0,\
    sound:intentionally_empty,\
    },\
    item_model="minecraft:player_head",\
    profile={properties:[{name:"textures",value:"eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvYzhmYzE3ZGQwYTdmNGI5ZjZjODg3NDhlZjllZDExYmQyY2M0ODliODk2NzhmM2JiY2FmY2MxNDVhZjBkMTZjZSJ9fX0="}]},\
    max_stack_size=1,\
    custom_data={creative_ai:1b},\
] 1
tag @a remove CreativeAIUsed