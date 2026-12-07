execute store result score @s general_random run random value 1..16

execute if score @s general_random matches 1 run return run tellraw @s [\
    {"text":"食堂的餐桌上稳定供应着日常所需的食物，可以根据需求适量拿取。",color:green,italic:true}\
]

execute if score @s general_random matches 2 run return run tellraw @s [\
    {"text":"不同于看不出成分的营养餐……后厨似乎可以找到更加合口的食物。",color:green,italic:true}\
]

execute if score @s general_random matches 3 run return run tellraw @s [\
    {"text":"接客室的装潢明显与周围环境不同，但是这里已经很久没有来过客人了。",color:green,italic:true}\
]

execute if score @s general_random matches 4 run return run tellraw @s [\
    {"text":"会客厅是那位典狱长讲述规则的场所，不过它并不经常露面。",color:green,italic:true}\
]

execute if score @s general_random matches 5 run return run tellraw @s [\
    {"text":"卫生间，一个非常适合躲藏的地方。\n因为这里什么也没有，以至于根本不会有人来（划掉）",color:green,italic:true}\
]

execute if score @s general_random matches 6 run return run tellraw @s [\
    {"text":"浴室可以找到一些通用的衣物，不过在实用方面并得不到保障。",color:green,italic:true}\
]

execute if score @s general_random matches 7 run return run tellraw @s [\
    {"text":"中庭是这里少数可以看见天空的地方，不过天空无法成为所需的慰藉。",color:green,italic:true}\
]

execute if score @s general_random matches 8 run return run tellraw @s [\
    {"text":"洋馆的楼梯建设是经过考量的，但是显然不欢迎过于跳脱的坏孩子……",color:green,italic:true}\
]

execute if score @s general_random matches 9 run return run tellraw @s [\
    {"text":"图书馆的藏书远比你想象的要更多。",color:green,italic:true}\
]

execute if score @s general_random matches 10 run return run tellraw @s [\
    {"text":"娱乐室的唱片机已经很久没有用了……也许那些唱片确实不好听。",color:green,italic:true}\
]

execute if score @s general_random matches 11 run return run tellraw @s [\
    {"text":"楼梯通道的下方通常会堆放着杂物，只不过因为年代久远已经数不清藏了什么了。",color:green,italic:true}\
]

execute if score @s general_random matches 12 run return run tellraw @s [\
    {"text":"展览厅展品空缺！请帮帮我们！啊……请不要把您自己交上来。",color:green,italic:true}\
]

execute if score @s general_random matches 13 run return run tellraw @s [\
    {"text":"这里的夜晚非常的安静……因为未归的孩子已经因为违规被处理掉了。",color:green,italic:true}\
]

execute if score @s general_random matches 14 run return run tellraw @s [\
    {"text":"规矩是很重要的，请不要对惩罚室里的人抱有同情。",color:green,italic:true}\
]

execute if score @s general_random matches 15 run return run tellraw @s [\
    {"text":"焚烧炉一般用于集中清理废料，但是看守在进行打扫时从不在意这个东西还有没有用。",color:green,italic:true}\
]

execute if score @s general_random matches 16 run return run tellraw @s [\
    {"text":"垃圾滑槽作为设施的排污系统，它几乎贯穿了洋馆的整个坐标轴。",color:green,italic:true}\
]