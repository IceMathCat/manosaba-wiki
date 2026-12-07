give @s minecraft:bow[\
        item_name={"text":"摄魂角弓",color:dark_purple,"italic":false,"bold":true},\
        lore=[\
        [{"text":"主动天赋远程","color":"#1ad1ff"}],\
        ["",{"text":"11.5","bold":true,"italic":false,"color":"white"},{"text":" 🏹","italic":false,"color":"green"},{"text":" | ","italic":false,"color":"gray"},{"text":"1.0s","bold":true,"italic":false,"color":"white"},{"text":" ⌚","italic":false,"color":"#ffd438"}],\
        [{"text":"无限魔咒仅对「箭」生效","bold":true,"italic":false,"color":"gold"}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"拥有天赋「注魂夷羿」时，使用后弓进入下一个阶段（共5个阶段）；否则该道具损毁","italic":false,"color":"blue"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"一张散发着诡秘气息的角弓，触其弓体令人感到微微胆颤...","italic":false,"color":"gray"}],\
        ],\
        tooltip_display={hidden_components:[enchantments]},\
        max_damage=5,\
        damage=0,\
        max_stack_size=1,\
        custom_data={chivalrous:1b},\
        enchantments={power:1,infinity:1},\
        enchantment_glint_override=false\
        ]
give @s arrow[\
        item_name={text:"「魂箭原象」",color:blue,bold:true},\
        lore=[\
        [{"text":"天赋远程弹药","color":"#A724FF"}],\
        [{"text":"兼容：摄魂角弓，弩枪","color":gold,"italic":false,"bold":true}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"同样散发着不详气息的奇怪箭矢","italic":false,"color":"gray"}],\
        ["",{"text":"     ","italic":false,"color":"yellow"},{"text":"在与摄魂角弓搭配使用时，能够利用角弓所摄的魂力射出「魂象」而保留「原象」","italic":false,"color":"gray"}],\
        ],\
]

scoreboard players set @s TalentSort 3

# tellraw @s [{text:"「侠之大者」",color:"#a0abce","bold":true,hover_event:{action:"show_text","value":{text:"「摄魂角弓」的负面效果对你无效，但会扣除血量上限。当「弓」的损坏度为4时，获得短效增益，并于弓彻底折断以前解放弓的所有潜力，但你将与弓同陨！",color:"#8fc4b8"}}}]
# tellraw @s [{"text":"你初始携带「弓」，且你使用「弓」时将以血量上限抵抗负面效果，并可以触发「弓」的天赋效果","color":"#a0abce"}]