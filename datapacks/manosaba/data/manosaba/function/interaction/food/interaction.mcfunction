advancement revoke @s only manosaba:interaction/food
execute unless entity @s[nbt=!{SelectedItem:{}}] if score @s isTipFoodTakeT matches 1.. run return fail
execute unless entity @s[nbt=!{SelectedItem:{}}] run scoreboard players set @s isTipFoodTakeT 3
execute unless entity @s[nbt=!{SelectedItem:{}}] run return run tellraw @s [{text:"*  "},{"text":"空手右键以获取食物",color:yellow,italic:true}]
item replace entity @s weapon.mainhand with minecraft:suspicious_stew[\
    custom_name={text:"不可名状的糊状物",color:"green",bold:true,italic:false},\
    lore=[\
        [{"text":"食物","color":"#756239"}],\
        ["",{"text":"6.0","bold":true,"italic":false,"color":"white"},{"text":" 🍖","color":"#c04d00","italic":false},{"text":" | ","italic":false,"color":"gray"},{"text":"8.0","bold":true,"italic":false,"color":"white"},{"text":" 🍖","italic":false,"color":"#ffd000"}],\
        [{"text":"主动效果：","bold":true,"italic":false,"color":"aqua"}],\
        ["",{"text":"⊱  ","italic":false,"color":"dark_aqua"},{"text":"意志力略微下降","italic":false,"color":"blue"}],\
        "",\
        ["",{"text":"⊱  ","italic":false,"color":"yellow"},{"text":"一碗几乎无法被称作 “食物” 的不明糊状物，","italic":false,"color":"gray"}],\
        ["",{"text":"    ","italic":false,"color":"yellow"},{"text":"除此以外，餐厅中鲜有别的食品了...","italic":false,"color":"gray"}],\
        ["",{"text":"    ","italic":false,"color":"yellow"},{"text":"真的要吃吗...","color":"light_purple"}],\
        ],\
    custom_data={stew:1b},\
    !use_remainder,\
    food={can_always_eat:false,nutrition:6,saturation:8},\
]
execute as @s at @s run playsound entity.cow.milk ambient @a ~ ~ ~ 0.5 1.3