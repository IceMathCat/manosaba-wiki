tag @s add tarot8

execute store result score @s TarotRandom run random value 0..7
execute if score @s TarotRandom matches 0 run title @s title [\
    {text:"「",color:gray,bold:true,italic:true},\
    {text:"隐者",color:aqua,bold:true,italic:true},\
    {text:"」",color:gray,bold:true,italic:true}\
]
execute if score @s TarotRandom matches 0 run title @s subtitle [{text:"你将隐身一段时间",color:aqua,bold:true,italic:true}]
execute if score @s TarotRandom matches 1 run title @s title [\
    {text:"「",color:gray,bold:true,italic:true},\
    {text:"命运之轮",color:red,bold:true,italic:true},\
    {text:"」",color:gray,bold:true,italic:true}\
]
execute if score @s TarotRandom matches 1 run title @s subtitle [{text:"你感到压力倍增",color:red,bold:true,italic:true}]
execute if score @s TarotRandom matches 2 run title @s title [\
    {text:"「",color:gray,bold:true,italic:true},\
    {text:"命运之轮",color:green,bold:true,italic:true},\
    {text:"」",color:gray,bold:true,italic:true}\
]
execute if score @s TarotRandom matches 2 run title @s subtitle [{text:"你感到十分轻松",color:green,bold:true,italic:true}]
execute if score @s TarotRandom matches 3 run title @s title [\
    {text:"「",color:gray,bold:true,italic:true},\
    {text:"太阳",color:gold,bold:true,italic:true},\
    {text:"」",color:gray,bold:true,italic:true}\
]
execute if score @s TarotRandom matches 3 run title @s subtitle [{text:"你的魔力变得充盈了",color:gold,bold:true,italic:true}]
execute if score @s TarotRandom matches 4 run title @s title [\
    {text:"「",color:gray,bold:true,italic:true},\
    {text:"月亮",color:white,bold:true,italic:true},\
    {text:"」",color:gray,bold:true,italic:true}\
]
execute if score @s TarotRandom matches 4 run title @s subtitle [{text:"你的魔力突然流失了",color:white,bold:true,italic:true}]
execute if score @s TarotRandom matches 5 run title @s title [\
    {text:"「",color:gray,bold:true,italic:true},\
    {text:"倒吊人",color:dark_red,bold:true,italic:true},\
    {text:"」",color:gray,bold:true,italic:true}\
]
execute if score @s TarotRandom matches 5 run title @s subtitle [{text:"你将承受巨额的伤害……",color:dark_red,bold:true,italic:true}]
execute if score @s TarotRandom matches 6 run title @s title [\
    {text:"「",color:gray,bold:true,italic:true},\
    {text:"大祭司",color:blue,bold:true,italic:true},\
    {text:"」",color:gray,bold:true,italic:true}\
]
execute if score @s TarotRandom matches 6 run title @s subtitle [{text:"你将获得新生",color:blue,bold:true,italic:true}]
execute if score @s TarotRandom matches 7 run title @s title [\
    {text:"「",color:gray,bold:true,italic:true},\
    {text:"星星",color:yellow,bold:true,italic:true},\
    {text:"」",color:gray,bold:true,italic:true}\
]
execute if score @s TarotRandom matches 7 run title @s subtitle [{text:"你变得闪闪发光了",color:yellow,bold:true,italic:true}]
