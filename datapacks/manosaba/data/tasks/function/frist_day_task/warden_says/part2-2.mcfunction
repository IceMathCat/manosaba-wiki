execute if score #task:warden taskWardenTimer matches 0 run tellraw @a [\
    {text:"[",color:gold,bold:false},{text:" 典狱长 ",color:white,bold:true},{text:"] ",color:gold,bold:false},\
    {text:" 哦呀？居然全员到齐了？",color:yellow,bold:false}\
]

execute if score #task:warden taskWardenTimer matches 1 run tellraw @a [\
    {text:"[",color:gold,bold:false},{text:" 典狱长 ",color:white,bold:true},{text:"] ",color:gold,bold:false},\
    {text:" 原以为还需要动用一些非必要的强制手段...",color:yellow,bold:false}\
]

execute if score #task:warden taskWardenTimer matches 2 run tellraw @a [\
    {text:"[",color:gold,bold:false},{text:" 典狱长 ",color:white,bold:true},{text:"] ",color:gold,bold:false},\
    {text:" 亦或是不得不面对诸位歇斯底里的哭喊与质问",color:yellow,bold:false}\
]

execute if score #task:warden taskWardenTimer matches 3 run tellraw @a [\
    {text:"[",color:gold,bold:false},{text:" 典狱长 ",color:white,bold:true},{text:"] ",color:gold,bold:false},\
    {text:" 看来是我多虑了，很高兴各位能够做出理智的选择",color:yellow,bold:false}\
]

execute if score #task:warden taskWardenTimer matches 4 run tellraw @a [\
    {text:"[",color:gold,bold:false},{text:" 典狱长 ",color:white,bold:true},{text:"] ",color:gold,bold:false},\
    {text:" 希望各位能够一直保持今日的理性...",color:yellow,bold:false}\
]

execute if score #task:warden taskWardenTimer matches 5 run tellraw @a [\
    {text:"[",color:gold,bold:false},{text:" 典狱长 ",color:white,bold:true},{text:"] ",color:gold,bold:false},\
    {text:" 否则的话...打扫起来会很麻烦啊...",color:yellow,bold:false}\
]

execute if score #task:warden taskWardenTimer matches 5 run function tasks:frist_day_task/warden_says/part3

execute unless score #task:warden taskWardenTimer matches 6.. as @a[scores={volume=3}] at @s run playsound manosaba:owl ambient @s ~ ~ ~ 0.6 1.0
execute unless score #task:warden taskWardenTimer matches 6.. as @a[scores={volume=2}] at @s run playsound manosaba:owl ambient @s ~ ~ ~ 0.4 1.0
execute unless score #task:warden taskWardenTimer matches 6.. as @a[scores={volume=1}] at @s run playsound manosaba:owl ambient @s ~ ~ ~ 0.2 1.0

execute unless score #task:warden taskWardenTimer matches 6.. run scoreboard players add #task:warden taskWardenTimer 1
execute unless score #task:warden taskWardenTimer matches 6.. run schedule function tasks:frist_day_task/warden_says/part2-2 3s replace