execute store result score @s general_random run random value 1..7

execute if score @s general_random matches 1 run return run tellraw @s [\
    {"text":"简易长矛是这个游戏不得不品的一环。",color:green,italic:true}\
]

execute if score @s general_random matches 2 run return run tellraw @s [\
    {"text":"压力值一般用来衡量你当前的状态……\n同时暗示你，你真的做好准备了吗？",color:green,italic:true}\
]

execute if score @s general_random matches 3 run return run tellraw @s [\
    {"text":"冷知识：其实魔力值是无上限的。",color:green,italic:true}\
]

execute if score @s general_random matches 4 run return run tellraw @s [\
    {"text":"据说这里是少女们一切发生之后的预演……\n换言之我们也是游戏的一部分？",color:green,italic:true}\
]

execute if score @s general_random matches 5 run return run tellraw @s [\
    {"text":"这条tips没有任何建议。\n它只是想告诉你——有人花了很长时间写了这些东西给你看。",color:green,italic:true}\
]

execute if score @s general_random matches 6 run return run tellraw @s [\
    {"text":"似乎所有超自然的方式导致的死亡都会被定义为“窒息”……",color:green,italic:true}\
]

execute if score @s general_random matches 7 run return run tellraw @s [\
    {"text":"外围的围墙并非坚不可摧……\n可惜我们的反抗力量都源自于魔法……",color:green,italic:true}\
]