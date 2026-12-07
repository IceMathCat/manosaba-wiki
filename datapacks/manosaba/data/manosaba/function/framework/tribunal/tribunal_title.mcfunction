
#观察者黑暗
    execute if score manosaba:data tribunalT matches 510 run effect give @a[gamemode=spectator] darkness 3 255 true
#传送组件调用
    execute if score manosaba:data tribunalT matches 481 as @a[scores={ready=1,dead=0}] run execute as @e[tag=judgeP,type=armor_stand] run function manosaba:framework/tribunal/tribunal_tele with entity @s
#传送观察者
    execute if score manosaba:data tribunalT matches 481 run tp @a[gamemode=spectator] -113.5 45 469.5 facing -113.5 32.5 469.5
#音乐播放
    execute if score manosaba:data tribunalT matches 481 run execute as @a[scores={volume=3}] at @s run playsound manosaba:tribunal voice @s ~ ~ ~ 0.5
    execute if score manosaba:data tribunalT matches 481 run execute as @a[scores={volume=2}] at @s run playsound manosaba:tribunal voice @s ~ ~ ~ 0.3
    execute if score manosaba:data tribunalT matches 481 run execute as @a[scores={volume=1}] at @s run playsound manosaba:tribunal voice @s ~ ~ ~ 0.1
#审判庭字幕呈现
    execute if score manosaba:data tribunalT matches 480 run title @a times 10 70 20
    execute if score manosaba:data tribunalT matches 475 run title @a subtitle [{text:""}]
    execute if score manosaba:data tribunalT matches 475 run title @a title [{text:"⚖",color:yellow}]
    execute if score manosaba:data tribunalT matches 474 run title @a times 0 90 10
    execute if score manosaba:data tribunalT matches 472 run title @a subtitle [{text:""}]
    execute if score manosaba:data tribunalT matches 472 run title @a title [{text:"-⚖-",color:yellow}]
    execute if score manosaba:data tribunalT matches 470 run title @a subtitle [{text:""}]
    execute if score manosaba:data tribunalT matches 470 run title @a title [{text:"-⚖-",color:yellow}]
    execute if score manosaba:data tribunalT matches 468 run title @a subtitle [{text:""}]
    execute if score manosaba:data tribunalT matches 468 run title @a title [{text:"◈",color:gold,bold:true},{text:"-⚖-",color:yellow,bold:false},{text:"◈",color:gold,bold:true}]
    execute if score manosaba:data tribunalT matches 465 run title @a subtitle [{text:"",color:white,bold:true},{text:"判",color:white,bold:true},{text:"",color:white,bold:true}]
    execute if score manosaba:data tribunalT matches 465 run title @a title [{text:"◈",color:gold,bold:true},{text:"-⚖-",color:yellow,bold:false},{text:"◈",color:gold,bold:true}]
    execute if score manosaba:data tribunalT matches 464 run title @a subtitle [{text:"审",color:white,bold:true},{text:"判",color:red,bold:true},{text:"庭",color:white,bold:true}]
    execute if score manosaba:data tribunalT matches 464 run title @a title [{text:"◈",color:gold,bold:true},{text:"-⚖-",color:yellow,bold:false},{text:"◈",color:gold,bold:true}]
    execute if score manosaba:data tribunalT matches 463 run title @a subtitle [{text:" ",color:white,bold:true},{text:"审判庭",color:red,bold:true},{text:" ",color:white,bold:true}]
    execute if score manosaba:data tribunalT matches 463 run title @a title [{text:"◈",color:gold,bold:true},{text:"-⚖-",color:yellow,bold:false},{text:"◈",color:gold,bold:true}]
    execute if score manosaba:data tribunalT matches 462 run title @a subtitle [{text:"-",color:white,bold:true},{text:" ",color:gray,bold:true},{text:"审判庭",color:red,bold:true},{text:" ",color:gray,bold:true},{text:"-",color:white,bold:true}]
    execute if score manosaba:data tribunalT matches 462 run title @a title [{text:"◈",color:gold,bold:true},{text:"-⚖-",color:yellow,bold:false},{text:"◈",color:gold,bold:true}]
    execute if score manosaba:data tribunalT matches 461 run title @a subtitle [{text:"-",color:white,bold:true},{text:"- ",color:gray,bold:true},{text:"审判庭",color:red,bold:true},{text:" -",color:gray,bold:true},{text:"-",color:white,bold:true}]
    execute if score manosaba:data tribunalT matches 461 run title @a title [{text:"◈",color:gold,bold:true},{text:"-⚖-",color:yellow,bold:false},{text:"◈",color:gold,bold:true}]
    execute if score manosaba:data tribunalT matches 460 run title @a subtitle [{text:"-",color:white,bold:true},{text:"-- ",color:gray,bold:true},{text:"审判庭",color:red,bold:true},{text:" --",color:gray,bold:true},{text:"-",color:white,bold:true}]
    execute if score manosaba:data tribunalT matches 460 run title @a title [{text:"◈",color:gold,bold:true},{text:"-⚖-",color:yellow,bold:false},{text:"◈",color:gold,bold:true}]
    execute if score manosaba:data tribunalT matches 459 run title @a subtitle [{text:"-",color:white,bold:true},{text:"--- ",color:gray,bold:true},{text:"审判庭",color:red,bold:true},{text:" ---",color:gray,bold:true},{text:"-",color:white,bold:true}]
    execute if score manosaba:data tribunalT matches 459 run title @a title [{text:"◈",color:gold,bold:true},{text:"-⚖-",color:yellow,bold:false},{text:"◈",color:gold,bold:true}]
    execute if score manosaba:data tribunalT matches 458 run title @a subtitle [{text:"◁",color:white,bold:true},{text:"---- ",color:gray,bold:true},{text:"审判庭",color:red,bold:true},{text:" ----",color:gray,bold:true},{text:"▷",color:white,bold:true}]
    execute if score manosaba:data tribunalT matches 458 run title @a title [{text:"◈",color:gold,bold:true},{text:"-⚖-",color:yellow,bold:false},{text:"◈",color:gold,bold:true}]
    execute if score manosaba:data tribunalT matches 457 run title @a subtitle [{text:"◁◁",color:white,bold:true},{text:"---- ",color:gray,bold:true},{text:"审判庭",color:red,bold:true},{text:" ----",color:gray,bold:true},{text:"▷▷",color:white,bold:true}]
    execute if score manosaba:data tribunalT matches 457 run title @a title [{text:"◈",color:gold,bold:true},{text:"-⚖-",color:yellow,bold:false},{text:"◈",color:gold,bold:true}]
    execute if score manosaba:data tribunalT matches 456 run title @a subtitle [{text:"◁◁",color:white,bold:true},{text:"----◈ ",color:gray,bold:true},{text:"审判庭",color:red,bold:true},{text:" ◈----",color:gray,bold:true},{text:"▷▷",color:white,bold:true}]
    execute if score manosaba:data tribunalT matches 456 run title @a title [{text:"◈",color:gold,bold:true},{text:"-⚖-",color:yellow,bold:false},{text:"◈",color:gold,bold:true}]
    execute if score manosaba:data tribunalT matches 340 run title @a times 10 70 20
    execute if score manosaba:data tribunalT matches 360 run execute as @a[scores={ready=1,dead=0}] run attribute @s movement_speed base set 0.1
    execute if score manosaba:data tribunalT matches 360 run execute as @a[scores={ready=1,dead=0}] run attribute @s jump_strength base set 0.42

#审判庭典狱长发言调用
    execute if score manosaba:data tribunalT matches 1..340 run function manosaba:framework/tribunal/tribunal_warden_said
#tribunalT自减
    execute if score manosaba:data tribunalT matches 1.. run schedule function manosaba:scoreboard/decrements/tribunal 1t
#自调用
    execute if score manosaba:data tribunalT matches 1.. run schedule function manosaba:framework/tribunal/tribunal_title 1t
