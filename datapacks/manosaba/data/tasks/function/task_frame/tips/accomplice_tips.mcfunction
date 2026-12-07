execute store result score @s general_random run random value 1..15

execute if score @s general_random matches 1 run return run tellraw @s [\
    {"text":"【忠犬须知】你是场上最安全的人群，毋庸置疑。",color:gold,italic:true}\
]

execute if score @s general_random matches 2 run return run tellraw @s [\
    {"text":"你效忠的对象是魔女，你的一切都是为了祂。",color:gold,italic:true}\
]

execute if score @s general_random matches 3 run return run tellraw @s [\
    {"text":"你和预备魔女并没有任何区别……只不过你知道魔女是谁罢了。",color:gold,italic:true}\
]

execute if score @s general_random matches 4 run return run tellraw @s [\
    {"text":"你不需要活着赢。这是你最大的自由，也是你最大的武器。",color:gold,italic:true}\
]

execute if score @s general_random matches 5 run return run tellraw @s [\
    {"text":"不需要活着，意味着你可以做任何需要付出生命代价的事。\n挡刀、背锅、自爆。预备魔女和杀意魔女都做不到的事，你可以。",color:gold,italic:true}\
]

execute if score @s general_random matches 6 run return run tellraw @s [\
    {"text":"不需要活着不等于急着去死。活着的共犯永远比死去的共犯有用。\n能活则活，只有在死比活更有利于魔女的时候，才选择死。",color:gold,italic:true}\
]

execute if score @s general_random matches 7 run return run tellraw @s [\
    {"text":"在审判庭上，讨论与你无关的时候，最为真诚的办法就是永远的保持困惑。",color:gold,italic:true}\
]

execute if score @s general_random matches 8 run return run tellraw @s [\
    {"text":"魔女没有义务为你提供你需要的东西。",color:gold,italic:true}\
]

execute if score @s general_random matches 9 run return run tellraw @s [\
    {"text":"和魔女保持适当的距离……你也不知道你会不会是下一个目标……",color:gold,italic:true}\
]

execute if score @s general_random matches 10 run return run tellraw @s [\
    {"text":"你的社交关系网是你最重要的工具。你越受信任，你在审判中的发言权就越大。",color:gold,italic:true}\
]

execute if score @s general_random matches 11 run return run tellraw @s [\
    {"text":"共犯没有必要伪装自己的魔法，因为共犯的伪装不在魔法上，而在认知上。",color:gold,italic:true}\
]

execute if score @s general_random matches 12 run return run tellraw @s [\
    {"text":"和魔女的沟通渠道必须是隐蔽的，不要约定单独见面，小心隔墙有耳。",color:gold,italic:true}\
]

execute if score @s general_random matches 13 run return run tellraw @s [\
    {"text":"永远不要在公开场合为魔女说话。\n你的辩护会被记住，会被翻出来，会被用来证明你们之间的关系。",color:gold,italic:true}\
]

execute if score @s general_random matches 14 run return run tellraw @s [\
    {"text":"作为替罪羊被投票处死，也是一种胜利……前提是魔女还活着。",color:gold,italic:true}\
]

execute if score @s general_random matches 15 run return run tellraw @s [\
    {"text":"你的死亡只有在能为魔女创造优势时才有价值，如果付出你自己能够破坏预备魔女的组织结构……那么就放手去做吧。",color:gold,italic:true}\
]
