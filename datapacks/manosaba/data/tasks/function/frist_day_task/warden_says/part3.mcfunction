execute if score #task:warden taskWardenTimer matches 6 run tellraw @a [\
    {text:"[",color:gold,bold:false},{text:" 典狱长 ",color:white,bold:true},{text:"] ",color:gold,bold:false},\
    {text:" ...因为下班时间快到了...我就尽快开始说明咯...",color:yellow,bold:false}\
]

execute if score #task:warden taskWardenTimer matches 7 run tellraw @a [\
    {text:"[",color:gold,bold:false},{text:" 典狱长 ",color:white,bold:true},{text:"] ",color:gold,bold:false},\
    {text:" ...非常遗憾的告诉大家，各位的身上拥有成为『魔女』的因子",color:yellow,bold:false}\
]

execute if score #task:warden taskWardenTimer matches 8 run tellraw @a [\
    {text:"[",color:gold,bold:false},{text:" 典狱长 ",color:white,bold:true},{text:"] ",color:gold,bold:false},\
    {text:" 『魔女』，是给人类社会带来危险的存在",color:yellow,bold:false}\
]

execute if score #task:warden taskWardenTimer matches 9 run tellraw @a [\
    {text:"[",color:gold,bold:false},{text:" 典狱长 ",color:white,bold:true},{text:"] ",color:gold,bold:false},\
    {text:" 因为各位都有成为『魔女』的可能，我们绝不能坐视不管",color:yellow,bold:false}\
]

execute if score #task:warden taskWardenTimer matches 10 run tellraw @a [\
    {text:"[",color:gold,bold:false},{text:" 典狱长 ",color:white,bold:true},{text:"] ",color:gold,bold:false},\
    {text:" 从这个春季开始，请大家以囚犯的身份，在这里生活下去",color:yellow,bold:false}\
]

execute if score #task:warden taskWardenTimer matches 11 run tellraw @a [\
    {text:"[",color:gold,bold:false},{text:" 典狱长 ",color:white,bold:true},{text:"] ",color:gold,bold:false},\
    {text:" 由于即将转变为『魔女』的人会产生无法抑制的杀意或妄想",color:yellow,bold:false}\
]

execute if score #task:warden taskWardenTimer matches 12 run tellraw @a [\
    {text:"[",color:gold,bold:false},{text:" 典狱长 ",color:white,bold:true},{text:"] ",color:gold,bold:false},\
    {text:" 囚犯中总有一天会发生凶杀案",color:yellow,bold:false}\
]

execute if score #task:warden taskWardenTimer matches 13 run tellraw @a [\
    {text:"[",color:gold,bold:false},{text:" 典狱长 ",color:white,bold:true},{text:"] ",color:gold,bold:false},\
    {text:" 只要发生了凶杀案，我们就会进行『魔女审判』",color:yellow,bold:false}\
]

execute if score #task:warden taskWardenTimer matches 14 run tellraw @a [\
    {text:"[",color:gold,bold:false},{text:" 典狱长 ",color:white,bold:true},{text:"] ",color:gold,bold:false},\
    {text:" 经两次投票被确定为魔女的囚犯呢...嗯...",color:yellow,bold:false}\
]

execute if score #task:warden taskWardenTimer matches 15 run tellraw @a [\
    {text:"[",color:gold,bold:false},{text:" 典狱长 ",color:white,bold:true},{text:"] ",color:gold,bold:false},\
    {text:" ...我们会对其处以死刑",color:yellow,bold:false}\
]

execute if score #task:warden taskWardenTimer matches 16 run tellraw @a [\
    {text:"[",color:gold,bold:false},{text:" 典狱长 ",color:white,bold:true},{text:"] ",color:gold,bold:false},\
    {text:" 大概就是这样...我就先失陪了...",color:yellow,bold:false}\
]

execute if score #task:warden taskWardenTimer matches 16 run function tasks:frist_day_task/frist_task_finish

execute unless score #task:warden taskWardenTimer matches 17.. as @a[scores={volume=3}] at @s run playsound manosaba:owl ambient @s ~ ~ ~ 0.6 1.0
execute unless score #task:warden taskWardenTimer matches 17.. as @a[scores={volume=2}] at @s run playsound manosaba:owl ambient @s ~ ~ ~ 0.4 1.0
execute unless score #task:warden taskWardenTimer matches 17.. as @a[scores={volume=1}] at @s run playsound manosaba:owl ambient @s ~ ~ ~ 0.2 1.0

scoreboard players add #task:warden taskWardenTimer 1
execute unless score #task:warden taskWardenTimer matches 17.. run schedule function tasks:frist_day_task/warden_says/part3 3s replace