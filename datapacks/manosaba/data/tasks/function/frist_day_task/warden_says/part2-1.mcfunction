
execute if score #task:warden taskWardenTimer matches 0 run tellraw @a [\
    {text:"[",color:gold,bold:false},{text:" 典狱长 ",color:white,bold:true},{text:"] ",color:gold,bold:false},\
    {text:" 哎呀呀……看来还是有那种“有个性”的孩子呢。",color:yellow,bold:false}\
]


execute if score #task:warden taskWardenTimer matches 1 run tellraw @a [\
    {text:"[",color:gold,bold:false},{text:" 典狱长 ",color:white,bold:true},{text:"] ",color:gold,bold:false},\
    {text:" 虽然我也很欣赏那种想要打破常规的勇气，但是……",color:yellow,bold:false}\
]

execute if score #task:warden taskWardenTimer matches 2 run tellraw @a [\
    {text:"[",color:gold,bold:false},{text:" 典狱长 ",color:white,bold:true},{text:"] ",color:gold,bold:false},\
    {text:" 打扫起来会很麻烦啊……",color:yellow,bold:false}\
]

execute if score #task:warden taskWardenTimer matches 3 run function tasks:frist_day_task/arrest/arrest
execute if score #task:warden taskWardenTimer matches 3 run tellraw @a [\
    {text:"[",color:gold,bold:false},{text:" 典狱长 ",color:white,bold:true},{text:"] ",color:gold,bold:false},\
    {text:" 看守的工作比较粗糙，还请各位多多谅解",color:yellow,bold:false}\
]

execute if score #task:warden taskWardenTimer matches 4 run tellraw @a [\
    {text:"[",color:gold,bold:false},{text:" 典狱长 ",color:white,bold:true},{text:"] ",color:gold,bold:false},\
    {text:" 所以说啊，这并不是威胁，真的只是我的一个的真诚建议。",color:yellow,bold:false}\
]

execute if score #task:warden taskWardenTimer matches 5 run tellraw @a [\
    {text:"[",color:gold,bold:false},{text:" 典狱长 ",color:white,bold:true},{text:"] ",color:gold,bold:false},\
    {text:" 请务必遵守时间。",color:yellow,bold:false}\
]

execute if score #task:warden taskWardenTimer matches 5 run function tasks:frist_day_task/warden_says/part3

execute unless score #task:warden taskWardenTimer matches 6.. as @a[scores={volume=3}] at @s run playsound manosaba:owl ambient @s ~ ~ ~ 0.6 1.0
execute unless score #task:warden taskWardenTimer matches 6.. as @a[scores={volume=2}] at @s run playsound manosaba:owl ambient @s ~ ~ ~ 0.4 1.0
execute unless score #task:warden taskWardenTimer matches 6.. as @a[scores={volume=1}] at @s run playsound manosaba:owl ambient @s ~ ~ ~ 0.2 1.0

execute unless score #task:warden taskWardenTimer matches 6.. run scoreboard players add #task:warden taskWardenTimer 1
execute unless score #task:warden taskWardenTimer matches 6.. run schedule function tasks:frist_day_task/warden_says/part2-1 3s replace