execute if score #task:warden taskWardenTimer matches 0 run tellraw @a [\
    {text:"[",color:gold,bold:false},{text:" 典狱长 ",color:white,bold:true},{text:"] ",color:gold,bold:false},\
    {text:" 啊...喂喂...能听到吗？",color:yellow,bold:false}\
]

execute if score #task:warden taskWardenTimer matches 1 run tellraw @a [\
    {text:"[",color:gold,bold:false},{text:" 典狱长 ",color:white,bold:true},{text:"] ",color:gold,bold:false},\
    {text:" 大家好，我是典狱长",color:yellow,bold:false}\
]
execute if score #task:warden taskWardenTimer matches 1 as @a[scores={volume=3}] at @s run playsound manosaba:bg_warden ambient @s ~ ~ ~ 0.3
execute if score #task:warden taskWardenTimer matches 1 as @a[scores={volume=2}] at @s run playsound manosaba:bg_warden ambient @s ~ ~ ~ 0.2
execute if score #task:warden taskWardenTimer matches 1 as @a[scores={volume=1}] at @s run playsound manosaba:bg_warden ambient @s ~ ~ ~ 0.1

execute if score #task:warden taskWardenTimer matches 2 run tellraw @a [\
    {text:"[",color:gold,bold:false},{text:" 典狱长 ",color:white,bold:true},{text:"] ",color:gold,bold:false},\
    {text:" 我想给大家做详细的情况说明",color:yellow,bold:false}\
]

execute if score #task:warden taskWardenTimer matches 3 run tellraw @a [\
    {text:"[",color:gold,bold:false},{text:" 典狱长 ",color:white,bold:true},{text:"] ",color:gold,bold:false},\
    {text:" 请各位到会客厅来集合",color:yellow,bold:false}\
]

execute if score #task:warden taskWardenTimer matches 4 run tellraw @a [\
    {text:"[",color:gold,bold:false},{text:" 典狱长 ",color:white,bold:true},{text:"] ",color:gold,bold:false},\
    {text:" 我会给大家打开牢房的锁",color:yellow,bold:false}\
]

execute if score #task:warden taskWardenTimer matches 5 run tellraw @a [\
    {text:"[",color:gold,bold:false},{text:" 典狱长 ",color:white,bold:true},{text:"] ",color:gold,bold:false},\
    {text:" 请各位自行前往会客厅",color:yellow,bold:false}\
]

execute if score #task:warden taskWardenTimer matches 6 run tellraw @a [\
    {text:"[",color:gold,bold:false},{text:" 典狱长 ",color:white,bold:true},{text:"] ",color:gold,bold:false},\
    {text:" 迟到也无所谓...看守会盯着各位",color:yellow,bold:false}\
]

execute if score #task:warden taskWardenTimer matches 7 run tellraw @a [\
    {text:"[",color:gold,bold:false},{text:" 典狱长 ",color:white,bold:true},{text:"] ",color:gold,bold:false},\
    {text:" 不想小命不保的话，最好还是快点哦",color:yellow,bold:false}\
]
execute if score #task:warden taskWardenTimer matches 7 run function tasks:back_prison/door_operation/open_door

execute unless score #task:warden taskWardenTimer matches 8.. as @a[scores={volume=3}] at @s run playsound manosaba:owl ambient @s ~ ~ ~ 0.6 1.0
execute unless score #task:warden taskWardenTimer matches 8.. as @a[scores={volume=2}] at @s run playsound manosaba:owl ambient @s ~ ~ ~ 0.4 1.0
execute unless score #task:warden taskWardenTimer matches 8.. as @a[scores={volume=1}] at @s run playsound manosaba:owl ambient @s ~ ~ ~ 0.2 1.0

scoreboard players add #task:warden taskWardenTimer 1
execute unless score #task:warden taskWardenTimer matches 8.. run schedule function tasks:frist_day_task/warden_says/part1 3s replace