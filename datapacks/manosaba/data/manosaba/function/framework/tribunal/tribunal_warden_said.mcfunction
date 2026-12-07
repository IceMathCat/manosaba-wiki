#典狱长讲话内容
    execute if score manosaba:data tribunalT matches 339 if score manosaba:data case matches 1 run tellraw @a [{text:"[",color:gold,bold:false},{text:" 典狱长 ",color:white,bold:true},{text:"] ",color:gold,bold:false},{text:" 唉，还是发生杀人事件了呢",color:yellow,bold:false}]
    execute if score manosaba:data tribunalT matches 339 run execute as @a[scores={volume=3}] at @s run playsound manosaba:owl voice @s ~ ~ ~ 0.6 1.0
    execute if score manosaba:data tribunalT matches 339 run execute as @a[scores={volume=2}] at @s run playsound manosaba:owl voice @s ~ ~ ~ 0.4 1.0
    execute if score manosaba:data tribunalT matches 339 run execute as @a[scores={volume=1}] at @s run playsound manosaba:owl voice @s ~ ~ ~ 0.2 1.0
    execute if score manosaba:data tribunalT matches 339 if score manosaba:data case matches 2.. run tellraw @a [{text:"[",color:gold,bold:false},{text:" 典狱长 ",color:white,bold:true},{text:"] ",color:gold,bold:false},{text:" 啊，又发生杀人事件了吗",color:yellow,bold:false}]

    execute if score manosaba:data tribunalT matches 279 if score manosaba:data case matches 1 run tellraw @a [{text:"[",color:gold,bold:false},{text:" 典狱长 ",color:white,bold:true},{text:"] ",color:gold,bold:false},{text:" 那么，接下来将举办第一次『魔女审判』",color:yellow,bold:false}]
    execute if score manosaba:data tribunalT matches 279 run execute as @a[scores={volume=3}] at @s run playsound manosaba:owl voice @s ~ ~ ~ 0.6 1.0
    execute if score manosaba:data tribunalT matches 279 run execute as @a[scores={volume=2}] at @s run playsound manosaba:owl voice @s ~ ~ ~ 0.4 1.0
    execute if score manosaba:data tribunalT matches 279 run execute as @a[scores={volume=1}] at @s run playsound manosaba:owl voice @s ~ ~ ~ 0.2 1.0
    execute if score manosaba:data tribunalT matches 279 if score manosaba:data case matches 2.. run tellraw @a [{text:"[",color:gold,bold:false},{text:" 典狱长 ",color:white,bold:true},{text:"] ",color:gold,bold:false},{text:" 真是的，你们可真会麻烦鸟呢",color:yellow,bold:false}]

    execute if score manosaba:data tribunalT matches 219 run tellraw @a [{text:"[",color:gold,bold:false},{text:" 典狱长 ",color:white,bold:true},{text:"] ",color:gold,bold:false},{text:" 在审判中，每次讨论的最后30秒都会进行一次投票",color:yellow,bold:false}]
    execute if score manosaba:data tribunalT matches 219 run execute as @a[scores={volume=3}] at @s run playsound manosaba:owl voice @s ~ ~ ~ 0.6 1.0
    execute if score manosaba:data tribunalT matches 219 run execute as @a[scores={volume=2}] at @s run playsound manosaba:owl voice @s ~ ~ ~ 0.4 1.0
    execute if score manosaba:data tribunalT matches 219 run execute as @a[scores={volume=1}] at @s run playsound manosaba:owl voice @s ~ ~ ~ 0.2 1.0

    execute if score manosaba:data tribunalT matches 159 run tellraw @a [{text:"[",color:gold,bold:false},{text:" 典狱长 ",color:white,bold:true},{text:"] ",color:gold,bold:false},{text:" 累积最高得票超过两次的人将会被当做『魔女』处刑",color:yellow,bold:false}]
    execute if score manosaba:data tribunalT matches 159 run execute as @a[scores={volume=3}] at @s run playsound manosaba:owl voice @s ~ ~ ~ 0.6 1.0
    execute if score manosaba:data tribunalT matches 159 run execute as @a[scores={volume=2}] at @s run playsound manosaba:owl voice @s ~ ~ ~ 0.4 1.0
    execute if score manosaba:data tribunalT matches 159 run execute as @a[scores={volume=1}] at @s run playsound manosaba:owl voice @s ~ ~ ~ 0.2 1.0

    execute if score manosaba:data tribunalT matches 99 run tellraw @a [{text:"[",color:gold,bold:false},{text:" 典狱长 ",color:white,bold:true},{text:"] ",color:gold,bold:false},{text:" 顺带一提，尸体的发现者为",color:yellow,bold:false},{selector:"@a[tag=discover]",color:red,bold:true}]
    execute if score manosaba:data tribunalT matches 99 run execute as @a[scores={volume=3}] at @s run playsound manosaba:owl voice @s ~ ~ ~ 0.6 1.0
    execute if score manosaba:data tribunalT matches 99 run execute as @a[scores={volume=2}] at @s run playsound manosaba:owl voice @s ~ ~ ~ 0.4 1.0
    execute if score manosaba:data tribunalT matches 99 run execute as @a[scores={volume=1}] at @s run playsound manosaba:owl voice @s ~ ~ ~ 0.2 1.0

    execute if score manosaba:data tribunalT matches 39 run tellraw @a [{text:"[",color:gold,bold:false},{text:" 典狱长 ",color:white,bold:true},{text:"] ",color:gold,bold:false},{text:" 接下来将进入『魔女审判』的第一个环节",color:yellow,bold:false}]
    execute if score manosaba:data tribunalT matches 39 run execute as @a[scores={volume=3}] at @s run playsound manosaba:owl voice @s ~ ~ ~ 0.6 1.0
    execute if score manosaba:data tribunalT matches 39 run execute as @a[scores={volume=2}] at @s run playsound manosaba:owl voice @s ~ ~ ~ 0.4 1.0
    execute if score manosaba:data tribunalT matches 39 run execute as @a[scores={volume=1}] at @s run playsound manosaba:owl voice @s ~ ~ ~ 0.2 1.0


#调用讨论开始组件
execute if score manosaba:data tribunalT matches 2 run schedule function manosaba:framework/tribunal/discuss/discuss_start 3s
#审判庭展示音乐终止
execute if score manosaba:data tribunalT matches 1 run stopsound @a voice manosaba:tribunal

###被tribunal_title持续调用,无需自调用