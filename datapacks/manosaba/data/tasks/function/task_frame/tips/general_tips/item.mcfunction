execute store result score @s general_random run random value 1..16

execute if score @s general_random matches 1 run return run tellraw @s [\
    {"text":"这座岛上很多地方寄宿着鬼魂……可能它现在就在你的手里。",color:green,italic:true}\
]

execute if score @s general_random matches 2 run return run tellraw @s [\
    {"text":"有一种颜料可以中和一个人的色彩，不知道是不是真的",color:green,italic:true}\
]

execute if score @s general_random matches 3 run return run tellraw @s [\
    {"text":"在二楼的某些地方可能会看到某种玩偶，它真的很可爱。",color:green,italic:true}\
]

execute if score @s general_random matches 4 run return run tellraw @s [\
    {"text":"“信则其有，疑则其无。”骗你的，它根本没有给你选择的余地，别把自己搭进去了哦？",color:green,italic:true}\
]

execute if score @s general_random matches 5 run return run tellraw @s [\
    {"text":"据说有一柄剑散发着妖冶光芒的利刃……不过已经很久没有它的线索了。",color:green,italic:true}\
]

execute if score @s general_random matches 6 run return run tellraw @s [\
    {"text":"为什么一把匕首会有如此精细的做工…？感觉它的意义远远大于其实用价值。",color:green,italic:true}\
]

execute if score @s general_random matches 7 run return run tellraw @s [\
    {"text":"指南针的效果是发出播报……这很匪夷所思，因为你不仅看不到，你也听不到。",color:green,italic:true}\
]

execute if score @s general_random matches 8 run return run tellraw @s [\
    {"text":"有一种晶莹剔透的水晶，据说有一条鲜活的生命被镌刻在其中。",color:green,italic:true}\
]

execute if score @s general_random matches 9 run return run tellraw @s [\
    {"text":"如果你看到了一本黑色的笔记本，请务必写上自己的名字，这样它就是你的啦。",color:green,italic:true}\
]

execute if score @s general_random matches 10 run return run tellraw @s [\
    {"text":"恋爱是一种醉心的毒药，毒死的可能是你自己，也可能是所有人。",color:green,italic:true}\
]

execute if score @s general_random matches 11 run return run tellraw @s [\
    {"text":"有一种相貌凄惨的娃娃，可惜它的主人和它一样凄惨。",color:green,italic:true}\
]

execute if score @s general_random matches 12 run return run tellraw @s [\
    {"text":"镜子中倒映着自己的影子……欸？为什么是景……",color:green,italic:true}\
]

execute if score @s general_random matches 13 run return run tellraw @s [\
    {"text":"如果你的位置突然变了，请不要怀疑自己眼花了。\n这可能是某位魔女对你进行的小小报复。",color:green,italic:true}\
]

execute if score @s general_random matches 14 run return run tellraw @s [\
    {"text":"这是什么？宝藏！挖一下www",color:green,italic:true}\
]

execute if score @s general_random matches 15 run return run tellraw @s [\
    {"text":"众所周知，绳索只能从背面勒人，所以我面对着敌人不就好了？",color:green,italic:true}\
]

execute if score @s general_random matches 16 run return run tellraw @s [\
    {"text":"扫帚应该是用来扫地的！而不是用来给你们玩的！",color:green,italic:true}\
]