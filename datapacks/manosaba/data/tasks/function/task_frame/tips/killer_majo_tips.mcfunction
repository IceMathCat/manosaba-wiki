execute store result score @s general_random run random value 1..20

execute if score @s general_random matches 1 run return run tellraw @s [\
    {"text":"你这个叛徒！为什么……",color:red,italic:true}\
]

execute if score @s general_random matches 2 run return run tellraw @s [\
    {"text":"你的杀意冲动是真实的，但你的行为不需要跟着冲动走。",color:red,italic:true}\
]

execute if score @s general_random matches 3 run return run tellraw @s [\
    {"text":"行为是一个很重要的考量因素……当你的行为因为某种原因发生结构性的变化时，就很容易露出破绽。",color:red,italic:true}\
]

execute if score @s general_random matches 4 run return run tellraw @s [\
    {"text":"你的目标永远是“最有可能发现你的人”。不是最强的人，不是最碍眼的人，而是观察力最敏锐、最有可能看穿你伪装的人。",color:red,italic:true}\
]

execute if score @s general_random matches 5 run return run tellraw @s [\
    {"text":"你的次要目标是“最能团结其他人的人”，也就是领袖。\n领袖型人物死后，剩下的人会陷入混乱和猜疑。混乱是你的朋友。",color:red,italic:true}\
]

execute if score @s general_random matches 6 run return run tellraw @s [\
    {"text":"屠戮他人的感觉高人一等吧…？那么恭喜你，已经没有回头路了。",color:red,italic:true}\
]

execute if score @s general_random matches 7 run return run tellraw @s [\
    {"text":"把拥有战斗能力或危险魔法的目标放在中后段。先削弱他们的情报来源和团结核心，再处理硬目标。",color:red,italic:true}\
]

execute if score @s general_random matches 8 run return run tellraw @s [\
    {"text":"永远把和你关系最亲密的人留到最后。因为他是你最好的伪装。只要他还活着、还信任你，其他人就很难怀疑你。",color:red,italic:true}\
]

execute if score @s general_random matches 9 run return run tellraw @s [\
    {"text":"自由时间的交界点是最安全的窗口，也是你梦寐以求的空白时间。",color:red,italic:true}\
]

execute if score @s general_random matches 10 run return run tellraw @s [\
    {"text":"在思考如何进行杀戮之前……更重要的事情应该是如何找到一把趁手的武器……",color:red,italic:true}\
]

execute if score @s general_random matches 11 run return run tellraw @s [\
    {"text":"如果你的魔法适合远距离或间接攻击，尽可能利用它制造时间差。让行动时间和发现时间之间的间隔尽可能大。",color:red,italic:true}\
]

execute if score @s general_random matches 12 run return run tellraw @s [\
    {"text":"不留痕迹比不留目击者更重要。目击者可以被质疑、被混淆，但物理痕迹会说话，而且它说的全是实话……真的吗……？",color:red,italic:true}\
]

execute if score @s general_random matches 13 run return run tellraw @s [\
    {"text":"如果无法完全清理现场，就制造混乱。让现场的信息量超过搜查者的处理能力。十条线索里面只要有七条是假的，真的那三条就会被淹没。",color:red,italic:true}\
]

execute if score @s general_random matches 14 run return run tellraw @s [\
    {"text":"他们的信息承载能力和处理能力终究是有限的，可以适当把握节奏，投出新的信息以转移他们的注意力。",color:red,italic:true}\
]

execute if score @s general_random matches 15 run return run tellraw @s [\
    {"text":"永远准备一个替罪羊。不需要做得很复杂？只需要在现场留下一点点指向他的东西就够了。人在未知与迷茫中倾向于相信最先出现的答案。",color:red,italic:true}\
]

execute if score @s general_random matches 16 run return run tellraw @s [\
    {"text":"你的魔法对于你而言是最好的工具，也可能是最大的破绽。使用前想清楚：你的魔法留不留痕迹？留下的痕迹能不能被识别？",color:red,italic:true}\
]

execute if score @s general_random matches 17 run return run tellraw @s [\
    {"text":"在审判中参与讨论，提出合理的疑问，适度表现困惑和不安。不要太活跃，也不要太沉默。",color:red,italic:true}\
]

execute if score @s general_random matches 18 run return run tellraw @s [\
    {"text":"在审判中参与讨论，提出合理的疑问，适度表现困惑和不安。不要太活跃，也不要太沉默。",color:red,italic:true}\
]

execute if score @s general_random matches 19 run return run tellraw @s [\
    {"text":"不要像个蠢蛋一样觉得别人看不见自己就可以胡作非为了。报应来的永远比想象的更快。",color:red,italic:true}\
]

execute if score @s general_random matches 20 run return run tellraw @s [\
    {"text":"把握着更多的资源永远能让你抢占先机……至于资源哪里来的。（目移）",color:red,italic:true}\
]
