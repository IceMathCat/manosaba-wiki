#replace item
execute if score @s TalentSort matches 3 run item replace entity @s weapon.mainhand with minecraft:bow[\
        item_name={"text":"「弓」",color:"#eebb66","italic":false,"bold":true},\
        lore=[\
        [{"text":"主动天赋远程","color":"#1ad1ff"}],\
        ["",{"text":"18.0","bold":true,"italic":false,"color":"white"},{"text":" 🏹","italic":false,"color":"green"},{"text":" | ","italic":false,"color":"gray"},{"text":"1.0s","bold":true,"italic":false,"color":"white"},{"text":" ⌚","italic":false,"color":"#ffd438"}],\
        [{"text":"无限魔咒仅对「箭」生效","bold":true,"italic":false,"color":"gold"}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"拥有天赋「注魂夷羿」时，使用后弓进入下一个阶段（共5个阶段）；否则该道具损毁","italic":false,"color":"blue"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"一张散发着诡秘气息的角弓，触其弓体令人感到微微胆颤...","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"...后人会把你歌颂么","italic":false,"color":"gray"}]\
        ],\
        tooltip_display={hidden_components:[enchantments]},\
        max_damage=5,\
        damage=3,\
        max_stack_size=1,\
        custom_data={chivalrous:1b},\
        enchantments={power:4,infinity:1},\
        enchantment_glint_override=false\
        ]
                #item_model="manosaba:chivalrous",
execute unless score @s TalentSort matches 3 run item replace entity @s weapon.mainhand with minecraft:bow[\
        item_name={"text":"「弓」",color:gray,"italic":false,"bold":true},\
        lore=[\
        [{"text":"主动天赋远程","color":"#1ad1ff"}],\
        ["",{"text":"18.0","bold":true,"italic":false,"color":"white"},{"text":" 🏹","italic":false,"color":"green"},{"text":" | ","italic":false,"color":"gray"},{"text":"1.0s","bold":true,"italic":false,"color":"white"},{"text":" ⌚","italic":false,"color":"#ffd438"}],\
        [{"text":"无限魔咒仅对「箭」生效","bold":true,"italic":false,"color":"gold"}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"拥有天赋「注魂夷羿」时，使用后弓进入下一个阶段（共5个阶段）；否则该道具损毁","italic":false,"color":"blue"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"一张散发着诡秘气息的角弓，触其弓体令人感到微微胆颤...","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"“那我索性为侠，以此来拯救苍生”。","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"...你真的丝毫无悔么","italic":false,"color":"gray"}]\
        ],\
        tooltip_display={hidden_components:[enchantments]},\
        max_damage=4,\
        damage=3,\
        max_stack_size=1,\
        custom_data={chivalrous:1b},\
        enchantments={power:4},\
        enchantment_glint_override=false\
        ]