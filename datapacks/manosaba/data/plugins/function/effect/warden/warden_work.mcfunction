execute if score #plugin:warden pluginWardenTimer matches 0 run tellraw @a [\
    {text:"[",color:gold,bold:false},{text:" 典狱长 ",color:white,bold:true},{text:"] ",color:gold,bold:false},\
    {text:" 那么，接下来将进行处刑环节",color:yellow,bold:false}\
]

execute if score #plugin:warden pluginWardenTimer matches 0 run function manosaba:framework/tribunal/tribunal_shutdown

execute if score #plugin:warden pluginWardenTimer matches 1 run tellraw @a [\
    {text:"[",color:gold,bold:false},{text:" 典狱长 ",color:white,bold:true},{text:"] ",color:gold,bold:false},\
    {text:" 本次处刑的对象是...",color:yellow,bold:false}\
]

execute if score #plugin:warden pluginWardenTimer matches 2 run tellraw @a [\
    {text:"[",color:gold,bold:false},{text:" 典狱长 ",color:white,bold:true},{text:"] ",color:gold,bold:false},\
    {text:" ...",color:yellow,bold:false}\
]

execute if score #plugin:warden pluginWardenTimer matches 3 run tellraw @a [\
    {text:"[",color:gold,bold:false},{text:" 典狱长 ",color:white,bold:true},{text:"] ",color:gold,bold:false},\
    {text:" 看起来，要被处刑的罪人帮我找到了我最珍贵的东西呢",color:yellow,bold:false}\
]

execute if score #plugin:warden pluginWardenTimer matches 4 run tellraw @a [\
    {text:"[",color:gold,bold:false},{text:" 典狱长 ",color:white,bold:true},{text:"] ",color:gold,bold:false},\
    {text:" 各位能不能看在我的面子上，饶过ta一次呢？",color:yellow,bold:false}\
]

execute if score #plugin:warden pluginWardenTimer matches 5 run tellraw @a [\
    {text:"[",color:gold,bold:false},{text:" 典狱长 ",color:white,bold:true},{text:"] ",color:gold,bold:false},\
    {text:" 那么现在收集一下大家的意见吧！",color:yellow,bold:false}\
]

execute if score #plugin:warden pluginWardenTimer matches 6 run tellraw @a [\
    {text:"*  ",color:white,italic:false,bold:false},{text:"是否同意典狱长的提议？\n",color:red,bold:false},\
    {text:"【同意】",color:green,bold:true,underlined:true},{text:"  "},{text:"【不同意】",color:dark_red,bold:true,underlined:true,strikethrough:true,hover_event:{action:"show_text",value:{text:"将会被看守带走...",color:red,underlined:true}}},{text:"  "}\
]

##顿6s
execute if score #plugin:warden pluginWardenTimer matches 8 run tellraw @a [\
    {text:"[",color:gold,bold:false},{text:" 典狱长 ",color:white,bold:true},{text:"] ",color:gold,bold:false},\
    {text:" 看来大家全票通过呢，真是可喜可贺",color:yellow,bold:false}\
]

execute if score #plugin:warden pluginWardenTimer matches 9 run tellraw @a [\
    {text:"[",color:gold,bold:false},{text:" 典狱长 ",color:white,bold:true},{text:"] ",color:gold,bold:false},\
    {text:" 那么第 ",color:yellow,bold:false},{score:{name:"manosaba:data",objective:"case"},color:red},{text:" 次魔女审判就此闭庭！",color:yellow,bold:false}\
]

execute unless score #plugin:warden pluginWardenTimer matches 7 unless score #plugin:warden pluginWardenTimer matches 10.. as @a[scores={volume=3}] at @s run playsound manosaba:owl ambient @s ~ ~ ~ 0.6 1.0
execute unless score #plugin:warden pluginWardenTimer matches 7 unless score #plugin:warden pluginWardenTimer matches 10.. as @a[scores={volume=2}] at @s run playsound manosaba:owl ambient @s ~ ~ ~ 0.4 1.0
execute unless score #plugin:warden pluginWardenTimer matches 7 unless score #plugin:warden pluginWardenTimer matches 10.. as @a[scores={volume=1}] at @s run playsound manosaba:owl ambient @s ~ ~ ~ 0.2 1.0

execute if score #plugin:warden pluginWardenTimer matches 11.. run return run function manosaba:framework/tribunal/tribunal_end

scoreboard players add #plugin:warden pluginWardenTimer 1
schedule function plugins:effect/warden/warden_work 3s replace
