execute store result score @s general_random run random value 1..11

execute if score @s general_random matches 1 run return run tellraw @s [\
    {"text":"于你而言……真的还需要提示吗？",color:"#FFD2E9",italic:true}\
]

execute if score @s general_random matches 2 run return run tellraw @s [\
    {"text":"很多时候，你能够搜索到的东西对你而言并没有很大的作用，因为你不需要。",color:"#FFD2E9",italic:true}\
]

execute if score @s general_random matches 3 run return run tellraw @s [\
    {"text":"把多出来的资源交给共犯，这何尝不是一款养成游戏呢？",color:"#FFD2E9",italic:true}\
]

execute if score @s general_random matches 4 run return run tellraw @s [\
    {"text":"人类最擅长的就是杀死比自己强的人。如果没有，你就去制造一个。",color:"#FFD2E9",italic:true}\
]

execute if score @s general_random matches 5 run return run tellraw @s [\
    {"text":"信息差对于你而言是最大的武器……一旦你暴露，没有人会和你硬碰硬。",color:"#FFD2E9",italic:true}\
]

execute if score @s general_random matches 6 run return run tellraw @s [\
    {"text":"你可以选择快攻，用仪礼剑尽快消灭关键目标，在预备魔女还没有组织起来之前解决战斗。",color:"#FFD2E9",italic:true}\
]

execute if score @s general_random matches 7 run return run tellraw @s [\
    {"text":"你也可以选择持久战，让共犯和审判机制替你消耗预备魔女的人数\n你只在必要时出手。不过审判机制并不会听你的话。",color:"#FFD2E9",italic:true}\
]

execute if score @s general_random matches 8 run return run tellraw @s [\
    {"text":"公开你的身份可以作为一种玩笑话，虽然不一定有人会信就是了。",color:"#FFD2E9",italic:true}\
]

execute if score @s general_random matches 9 run return run tellraw @s [\
    {"text":"共犯是消耗品。",color:"#FFD2E9",italic:true}\
]

execute if score @s general_random matches 10 run return run tellraw @s [\
    {"text":"你最大的优势，最大的劣势都源自于手中的仪礼剑。",color:"#FFD2E9",italic:true}\
]

execute if score @s general_random matches 11 run return run tellraw @s [\
    {"text":"你会受伤，这同样很痛……\n但是一个应该死了但没死的人，比什么证据都更能证明祂是魔女。",color:"#FFD2E9",italic:true}\
]