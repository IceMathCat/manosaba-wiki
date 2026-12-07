item replace entity @a[scores={TalentSort=23}] weapon.mainhand with minecraft:glow_ink_sac[\
    item_model="ghast_tear",\
    custom_name={\
        text:"癫狂之触",\
        color:"dark_purple",\
        bold:true,italic:false\
    },\
    lore=[\
        [{"text":"主动天赋道具","color":"#00ffbf"}],\
        [{"text":"90.0s","bold":true,"italic":false,"color":"white"},{"text":" ⌚","italic":false,"bold":false,"color":"#ffd438"}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"切换天赋「狂嗜无度」状态为「癫狂」","italic":false,"color":"blue"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"其他小朋友误食的话...后果自负喔","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"小巧的玻璃瓶里禁锢着的......是你的灵魂呢......","color":"light_purple"}]\    
        ],\
    consumable={\
        has_consume_particles:false,\
        consume_seconds:2,\
        sound:entity.panda.eat,\
    },\
    use_cooldown={seconds:90},\
    max_stack_size=1,\
    custom_data={"tablet":1},\
] 1