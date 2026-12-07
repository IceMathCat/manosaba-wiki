execute store result score @s general_random run random value 1..21

execute if score @s general_random matches 1 run return run tellraw @s [\
    {"text":"我猜……你这把的身份是蓝色的，所以启动很慢。",color:aqua,italic:true}\
]

execute if score @s general_random matches 2 run return run tellraw @s [\
    {"text":"如果你真的想安分的玩游戏的话……建议让自己看起来很不好惹。",color:aqua,italic:true}\
]

execute if score @s general_random matches 3 run return run tellraw @s [\
    {"text":"审判庭的推理很重要，证据同样很重要。",color:aqua,italic:true}\
]

execute if score @s general_random matches 4 run return run tellraw @s [\
    {"text":"查验魔法和人数查看是重要的信息位，务必保护好他们。",color:aqua,italic:true}\
]

execute if score @s general_random matches 5 run return run tellraw @s [\
    {"text":"如果实在不可敌……逃跑也不失为一种选择……",color:aqua,italic:true}\
]

execute if score @s general_random matches 6 run return run tellraw @s [\
    {"text":"惩罚室或许是一个令人窒息的地方，不过同样可以拦住来自外部的恶意……",color:aqua,italic:true}\
]

execute if score @s general_random matches 7 run return run tellraw @s [\
    {"text":"庭审是残酷的，所以每一次的庭审召开都极其重要。",color:aqua,italic:true}\
]

execute if score @s general_random matches 8 run return run tellraw @s [\
    {"text":"对于预备魔女而言，沟通十分重要。至于如何将松散的力量汇集成一股绳，那就是语言的艺术了。",color:aqua,italic:true}\
]

execute if score @s general_random matches 9 run return run tellraw @s [\
    {"text":"如果不想被栽赃嫁祸……那么在完成个人任务之后尽可能的暴露在目光之下吧。",color:aqua,italic:true}\
]

execute if score @s general_random matches 10 run return run tellraw @s [\
    {"text":"想要逃出这里……尽力完成任务是必要的。",color:aqua,italic:true}\
]

execute if score @s general_random matches 11 run return run tellraw @s [\
    {"text":"不要尝试单独躲在太深的地方，除非你愿意带着自己的声音进坟墓里。",color:aqua,italic:true}\
]

execute if score @s general_random matches 12 run return run tellraw @s [\
    {"text":"独处对有些人是充电，对有些人是放电。\n如果你是后者，就别逞强一个人待着。",color:aqua,italic:true}\
]

execute if score @s general_random matches 13 run return run tellraw @s [\
    {"text":"你体内的魔女因子不是疾病，也不是诅咒。它只是一种可能性。\n你有可能因此失控，也有可能一辈子都不会。区别在于你接下来的选择。",color:aqua,italic:true}\
]

execute if score @s general_random matches 14 run return run tellraw @s [\
    {"text":"恶心、耳鸣、视野受限。这是杀意转变触发前的三个常见信号。\n如果你同时感受到了其中两个以上，请尽可能的保护好自己吧。",color:aqua,italic:true}\
]

execute if score @s general_random matches 15 run return run tellraw @s [\
    {"text":"信任不是全有或全无的东西。\n你可以相信一个人不会伤害你，同时不相信对方说的每一句话。这不矛盾。",color:aqua,italic:true}\
]

execute if score @s general_random matches 16 run return run tellraw @s [\
    {"text":"不要因为一个人帮过你就认为他永远安全。也不要因为一个人伤过你就认为他永远危险。\n人是会变的，尤其是在这种地方。",color:aqua,italic:true}\
]

execute if score @s general_random matches 17 run return run tellraw @s [\
    {"text":"审判中，你的目标不是“找到凶手”。你的目标是“不被选为魔女”。\n这两件事有时候一致，有时候不一致。行事时请分清楚。",color:aqua,italic:true}\
]

execute if score @s general_random matches 18 run return run tellraw @s [\
    {"text":"发言太多和完全沉默一样危险。\n发言太多会让人觉得你在操纵，完全沉默会让人觉得你在隐瞒。找到中间值。",color:aqua,italic:true}\
]

execute if score @s general_random matches 19 run return run tellraw @s [\
    {"text":"如果你有证据，不要在讨论一开始就全部亮出来。留一张牌。投票之前再用。",color:aqua,italic:true}\
]

execute if score @s general_random matches 20 run return run tellraw @s [\
    {"text":"如果你是无辜的，最有效的自证方法不是喊冤，而是提供一个别人无法反驳的不在场证明。\n没有不在场证明的话，就提供一个合理的替代嫌疑人。",color:aqua,italic:true}\
]

execute if score @s general_random matches 21 run return run tellraw @s [\
    {"text":"不要在公共场合讨论你发现的任何异常。找一个你信任的人单独说。",color:aqua,italic:true}\
]