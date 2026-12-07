give @s minecraft:bamboo[\
    item_model="minecraft:netherite_hoe",\
    custom_name={\
        text:"手杖",\
        color:"gold",\
        bold:true,italic:false\
    },\
    lore=[\
        [{"text":"独特主动道具","color":"#00ffbf"}],\
        [{"text":"一次性","color":red,"italic":false,"bold":true}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"交给预备魔女使用可使其转化为共犯，其余角色使用则会销毁此道具。","italic":false,"color":"blue"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"你以为自己迎来了救赎……实际上只是换了个地方慢性死亡……","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"那么，答案只有一个了...！我将，效忠于您！","color":"light_purple"}]\
        ],\
    consumable={\
        animation:"block",\
        has_consume_particles:true,\
        consume_seconds:0.5,\
        sound:{sound_id:""}\
    },\
    damage_resistant={types:"#is_fire"},\
    max_stack_size=1,\
    custom_data={\
        cane:1\
    }\
] 1
tag @s add cane_given
tellraw @s [{"text":"手杖",color:"gold"},{"text":"已解锁！",color:"green"}]
execute at @s run playsound entity.player.levelup