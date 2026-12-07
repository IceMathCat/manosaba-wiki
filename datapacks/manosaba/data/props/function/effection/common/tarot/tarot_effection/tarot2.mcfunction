execute store result score @s TarotRandom run random value 0..1

execute if score @s TarotRandom matches 0 run title @s title [\
    {text:"「",color:gray,bold:true,italic:true},\
    {text:"命运之轮",color:red,bold:true,italic:true},\
    {text:"」",color:gray,bold:true,italic:true}\
]
execute if score @s TarotRandom matches 0 run title @s subtitle [{text:"你感到压力倍增",color:red,bold:true,italic:true}]
execute if score @s TarotRandom matches 0 run tag @s add tarot2a

execute if score @s TarotRandom matches 1 run title @s title [\
    {text:"「",color:gray,bold:true,italic:true},\
    {text:"命运之轮",color:green,bold:true,italic:true},\
    {text:"」",color:gray,bold:true,italic:true}\
]
execute if score @s TarotRandom matches 1 run title @s subtitle [{text:"你感到十分轻松",color:green,bold:true,italic:true}]
execute if score @s TarotRandom matches 1 run tag @s add tarot2b

