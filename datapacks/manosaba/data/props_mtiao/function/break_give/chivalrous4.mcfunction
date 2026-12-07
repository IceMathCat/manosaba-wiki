#sound

#replace item
execute if score @s TalentSort matches 3 run item replace entity @s weapon.mainhand with minecraft:bow[\
        item_name={"text":"「弓」",color:yellow,"italic":false,"bold":true},\
        lore=[\
        [{"text":"主动天赋远程","color":"#1ad1ff"}],\
        ["",{"text":"19.0","bold":true,"italic":false,"color":"white"},{"text":" 🏹","italic":false,"color":"green"},{"text":" | ","italic":false,"color":"gray"},{"text":"1.0s","bold":true,"italic":false,"color":"white"},{"text":" ⌚","italic":false,"color":"#ffd438"}],\
        [{"text":"无限魔咒仅对「箭」生效","bold":true,"italic":false,"color":"gold"}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"弓的最终解放形态，你真的愿意付出生命么","italic":false,"color":"blue"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"一张散发着诡秘气息的角弓，触其弓体令人感到微微胆颤...","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"......总要有人去赴会吧","italic":false,"color":"gray"}]\
        ],\
        tooltip_display={hidden_components:[enchantments]},\
        max_damage=5,\
        damage=4,\
        max_stack_size=1,\
        custom_data={chivalrous:1b},\
        enchantment_glint_override=true,\
        enchantments={power:10}\
        ]