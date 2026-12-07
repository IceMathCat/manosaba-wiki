
#宏函数传参(最高得票数>=1时)
execute if score manosaba:data voteM matches 1.. run function manosaba:framework/tribunal/vote/vote_result_macro with storage manosaba:votemax

#所有人弃票
execute if score manosaba:data voteM matches 0 if score manosaba:data finalvote matches 0 run tellraw @a [{text:"[",color:gold,bold:false},{text:" 典狱长 ",color:white,bold:true},{text:"] ",color:gold,bold:false},{text:" 本轮大家居然一致的选择了弃票呢，那么就继续进行接下来的环节吧",color:yellow,bold:false}]
execute if score manosaba:data voteM matches 0 as @a[scores={volume=3}] at @s run playsound manosaba:owl ambient @s ~ ~ ~ 0.6 1.0
execute if score manosaba:data voteM matches 0 as @a[scores={volume=2}] at @s run playsound manosaba:owl ambient @s ~ ~ ~ 0.4 1.0
execute if score manosaba:data voteM matches 0 as @a[scores={volume=1}] at @s run playsound manosaba:owl ambient @s ~ ~ ~ 0.2 1.0
#所有人终审弃票
execute if score manosaba:data voteM matches 0 if score manosaba:data finalvote matches 1 run tellraw @a [{text:"[",color:gold,bold:false},{text:" 典狱长 ",color:white,bold:true},{text:"] ",color:gold,bold:false},{text:" 终审全员弃票...麻烦的工作又增加了，真是的...",color:yellow,bold:false}]
execute if score manosaba:data voteM matches 0 if score manosaba:data finalvote matches 1 as @a[scores={ready=1,dead=0}] run damage @s 6 minecraft:thorns
execute if score manosaba:data voteM matches 0 if score manosaba:data finalvote matches 1 as @a at @s run playsound block.beacon.deactivate ambient @s ~ ~ ~ 0.5 0.75
execute if score manosaba:data voteM matches 0 if score manosaba:data finalvote matches 1 run schedule function manosaba:framework/tribunal/vote/vote_punish/vote_punish 1t

#trigger重置
execute as @a[scores={ready=1,dead=0}] run trigger vote set 0
execute as @a[scores={ready=1,dead=0}] run trigger changevote set 0

#highlight votemax
effect give @a[tag=votemax] glowing 5 255 true

#清除storage
data remove storage manosaba:votemax votemax

##判定是否为最终审判
#插件拦截
execute if score manosaba:data finalvote matches 1 as @a[tag=votemax] if items entity @s container.29 popped_chorus_fruit[item_model="plugin:warden"] if function plugins:effect/warden/warden_effect run return 0
#正常判定
execute if score manosaba:data finalvote matches 1 run tag @a[tag=votemax] add executed
#调用处刑
execute if entity @a[tag=executed,scores={ready=1,dead=0}] run schedule function manosaba:framework/tribunal/execution/execution_start 99t

##判定是否有人满足处刑条件，若满足则调用处刑环节
#插件拦截
execute if score manosaba:data finalvote matches 0 as @a[scores={ready=1,dead=0,voteMS=2}] if items entity @s container.29 popped_chorus_fruit[item_model="plugin:warden"] if function plugins:effect/warden/warden_effect run return 0
#正常判定
execute if score manosaba:data finalvote matches 0 run tag @a[scores={ready=1,dead=0,voteMS=2}] add executed
#调用处刑
execute if score manosaba:data finalvote matches 0 if entity @a[scores={ready=1,dead=0,voteMS=2}] run schedule function manosaba:framework/tribunal/execution/execution_start 99t

#判定是否处于自由辩阶段，regive发言道具
execute if score manosaba:data debateT matches 200.. if score manosaba:data isExecuting matches 0 run tag @a[scores={ready=1,dead=0}] add speech_regive
execute if score manosaba:data debateT matches 200.. if score manosaba:data isExecuting matches 0 run schedule function manosaba:interactive_props/debate_regive 100t