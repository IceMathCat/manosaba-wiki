##接收参数 $(cd)
#单局唯一道具
#魔女狼刀
$item replace entity @s hotbar.4 with minecraft:breeze_rod[item_model="manosaba:ceremonial_deactived",\
    custom_name=[\
        {text:"仪礼剑",color:red,bold:true,italic:false},\
        {text:"(未激活)",color:gray,bold:true,italic:true}],\
    lore=[\
        [{"text":"独特主动道具","color":"#00ffbf"}],\
        [{"text":"$(cd).0s","bold":true,"italic":false,"color":"white"},{"text":" ⌚","italic":false,"bold":false,"color":"#ffd438"}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"变化为剑形态持续10秒 ,可作为致命武器使用","italic":false,"color":"blue"}],\
        [{"text":"在未激活时手持该物品其他玩家不可见","bold":true,"italic":false,"color":"gold"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"通体散发着不祥气息的仪式剑，能够变化成各种形态","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"...","color":"light_purple"}]\
        ],\
    unbreakable={},\
    max_stack_size=1,\
    use_cooldown={cooldown_group:"manosaba:ceremonial",seconds:$(cd)},\
    custom_data={noDrop:1b},\
    consumable={\
        animation:"bow",\
        has_consume_particles:false,\
        consume_seconds:0,\
        sound:{sound_id:""}\
    },\
]

