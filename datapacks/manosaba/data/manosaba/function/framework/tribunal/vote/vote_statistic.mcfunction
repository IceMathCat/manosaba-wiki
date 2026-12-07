#回收玩家投票权限
execute as @a[scores={ready=1,dead=0}] run trigger vote add 0
execute as @a[scores={ready=1,dead=0}] run trigger changevote add 0

#得票数重置
    scoreboard players reset @a votedC
    scoreboard players set @a votedC 0
    scoreboard players set manosaba:data voteM 0
#票数统计
    execute as @a[scores={ready=1,dead=0,vote=1}] run scoreboard players add @a[scores={ready=1,dead=0,num=1}] votedC 1
    execute as @a[scores={ready=1,dead=0,vote=2}] run scoreboard players add @a[scores={ready=1,dead=0,num=2}] votedC 1
    execute as @a[scores={ready=1,dead=0,vote=3}] run scoreboard players add @a[scores={ready=1,dead=0,num=3}] votedC 1
    execute as @a[scores={ready=1,dead=0,vote=4}] run scoreboard players add @a[scores={ready=1,dead=0,num=4}] votedC 1
    execute as @a[scores={ready=1,dead=0,vote=5}] run scoreboard players add @a[scores={ready=1,dead=0,num=5}] votedC 1
    execute as @a[scores={ready=1,dead=0,vote=6}] run scoreboard players add @a[scores={ready=1,dead=0,num=6}] votedC 1
    execute as @a[scores={ready=1,dead=0,vote=7}] run scoreboard players add @a[scores={ready=1,dead=0,num=7}] votedC 1
    execute as @a[scores={ready=1,dead=0,vote=8}] run scoreboard players add @a[scores={ready=1,dead=0,num=8}] votedC 1
    execute as @a[scores={ready=1,dead=0,vote=9}] run scoreboard players add @a[scores={ready=1,dead=0,num=9}] votedC 1
    execute as @a[scores={ready=1,dead=0,vote=10}] run scoreboard players add @a[scores={ready=1,dead=0,num=10}] votedC 1
    execute as @a[scores={ready=1,dead=0,vote=11}] run scoreboard players add @a[scores={ready=1,dead=0,num=11}] votedC 1
    execute as @a[scores={ready=1,dead=0,vote=12}] run scoreboard players add @a[scores={ready=1,dead=0,num=12}] votedC 1
    execute as @a[scores={ready=1,dead=0,vote=13}] run scoreboard players add @a[scores={ready=1,dead=0,num=13}] votedC 1
    execute as @a[scores={ready=1,dead=0,vote=14}] run scoreboard players add @a[scores={ready=1,dead=0,num=14}] votedC 1
    execute as @a[scores={ready=1,dead=0,vote=15}] run scoreboard players add @a[scores={ready=1,dead=0,num=15}] votedC 1
    execute as @a[scores={ready=1,dead=0,vote=16}] run scoreboard players add @a[scores={ready=1,dead=0,num=16}] votedC 1
    execute as @a[scores={ready=1,dead=0,vote=17}] run scoreboard players add @a[scores={ready=1,dead=0,num=17}] votedC 1
    execute as @a[scores={ready=1,dead=0,vote=18}] run scoreboard players add @a[scores={ready=1,dead=0,num=18}] votedC 1
    execute as @a[scores={ready=1,dead=0,vote=19}] run scoreboard players add @a[scores={ready=1,dead=0,num=19}] votedC 1
    execute as @a[scores={ready=1,dead=0,vote=20}] run scoreboard players add @a[scores={ready=1,dead=0,num=20}] votedC 1

#希罗-蕾雅 多一票
    execute as @a[scores={ready=1,dead=0,vote=1}] if items entity @s container.28 minecraft:popped_chorus_fruit[item_model="plugin:hiro"] if items entity @s container.29 minecraft:popped_chorus_fruit[item_model="plugin:reia"] run scoreboard players add @a[scores={ready=1,dead=0,num=1}] votedC 1
    execute as @a[scores={ready=1,dead=0,vote=2}] if items entity @s container.28 minecraft:popped_chorus_fruit[item_model="plugin:hiro"] if items entity @s container.29 minecraft:popped_chorus_fruit[item_model="plugin:reia"] run scoreboard players add @a[scores={ready=1,dead=0,num=2}] votedC 1
    execute as @a[scores={ready=1,dead=0,vote=3}] if items entity @s container.28 minecraft:popped_chorus_fruit[item_model="plugin:hiro"] if items entity @s container.29 minecraft:popped_chorus_fruit[item_model="plugin:reia"] run scoreboard players add @a[scores={ready=1,dead=0,num=3}] votedC 1
    execute as @a[scores={ready=1,dead=0,vote=4}] if items entity @s container.28 minecraft:popped_chorus_fruit[item_model="plugin:hiro"] if items entity @s container.29 minecraft:popped_chorus_fruit[item_model="plugin:reia"] run scoreboard players add @a[scores={ready=1,dead=0,num=4}] votedC 1
    execute as @a[scores={ready=1,dead=0,vote=5}] if items entity @s container.28 minecraft:popped_chorus_fruit[item_model="plugin:hiro"] if items entity @s container.29 minecraft:popped_chorus_fruit[item_model="plugin:reia"] run scoreboard players add @a[scores={ready=1,dead=0,num=5}] votedC 1
    execute as @a[scores={ready=1,dead=0,vote=6}] if items entity @s container.28 minecraft:popped_chorus_fruit[item_model="plugin:hiro"] if items entity @s container.29 minecraft:popped_chorus_fruit[item_model="plugin:reia"] run scoreboard players add @a[scores={ready=1,dead=0,num=6}] votedC 1
    execute as @a[scores={ready=1,dead=0,vote=7}] if items entity @s container.28 minecraft:popped_chorus_fruit[item_model="plugin:hiro"] if items entity @s container.29 minecraft:popped_chorus_fruit[item_model="plugin:reia"] run scoreboard players add @a[scores={ready=1,dead=0,num=7}] votedC 1
    execute as @a[scores={ready=1,dead=0,vote=8}] if items entity @s container.28 minecraft:popped_chorus_fruit[item_model="plugin:hiro"] if items entity @s container.29 minecraft:popped_chorus_fruit[item_model="plugin:reia"] run scoreboard players add @a[scores={ready=1,dead=0,num=8}] votedC 1
    execute as @a[scores={ready=1,dead=0,vote=9}] if items entity @s container.28 minecraft:popped_chorus_fruit[item_model="plugin:hiro"] if items entity @s container.29 minecraft:popped_chorus_fruit[item_model="plugin:reia"] run scoreboard players add @a[scores={ready=1,dead=0,num=9}] votedC 1
    execute as @a[scores={ready=1,dead=0,vote=10}] if items entity @s container.28 minecraft:popped_chorus_fruit[item_model="plugin:hiro"] if items entity @s container.29 minecraft:popped_chorus_fruit[item_model="plugin:reia"] run scoreboard players add @a[scores={ready=1,dead=0,num=10}] votedC 1
    execute as @a[scores={ready=1,dead=0,vote=11}] if items entity @s container.28 minecraft:popped_chorus_fruit[item_model="plugin:hiro"] if items entity @s container.29 minecraft:popped_chorus_fruit[item_model="plugin:reia"] run scoreboard players add @a[scores={ready=1,dead=0,num=11}] votedC 1
    execute as @a[scores={ready=1,dead=0,vote=12}] if items entity @s container.28 minecraft:popped_chorus_fruit[item_model="plugin:hiro"] if items entity @s container.29 minecraft:popped_chorus_fruit[item_model="plugin:reia"] run scoreboard players add @a[scores={ready=1,dead=0,num=12}] votedC 1
    execute as @a[scores={ready=1,dead=0,vote=13}] if items entity @s container.28 minecraft:popped_chorus_fruit[item_model="plugin:hiro"] if items entity @s container.29 minecraft:popped_chorus_fruit[item_model="plugin:reia"] run scoreboard players add @a[scores={ready=1,dead=0,num=13}] votedC 1
    execute as @a[scores={ready=1,dead=0,vote=14}] if items entity @s container.28 minecraft:popped_chorus_fruit[item_model="plugin:hiro"] if items entity @s container.29 minecraft:popped_chorus_fruit[item_model="plugin:reia"] run scoreboard players add @a[scores={ready=1,dead=0,num=14}] votedC 1
    execute as @a[scores={ready=1,dead=0,vote=15}] if items entity @s container.28 minecraft:popped_chorus_fruit[item_model="plugin:hiro"] if items entity @s container.29 minecraft:popped_chorus_fruit[item_model="plugin:reia"] run scoreboard players add @a[scores={ready=1,dead=0,num=15}] votedC 1
    execute as @a[scores={ready=1,dead=0,vote=16}] if items entity @s container.28 minecraft:popped_chorus_fruit[item_model="plugin:hiro"] if items entity @s container.29 minecraft:popped_chorus_fruit[item_model="plugin:reia"] run scoreboard players add @a[scores={ready=1,dead=0,num=16}] votedC 1
    execute as @a[scores={ready=1,dead=0,vote=17}] if items entity @s container.28 minecraft:popped_chorus_fruit[item_model="plugin:hiro"] if items entity @s container.29 minecraft:popped_chorus_fruit[item_model="plugin:reia"] run scoreboard players add @a[scores={ready=1,dead=0,num=17}] votedC 1
    execute as @a[scores={ready=1,dead=0,vote=18}] if items entity @s container.28 minecraft:popped_chorus_fruit[item_model="plugin:hiro"] if items entity @s container.29 minecraft:popped_chorus_fruit[item_model="plugin:reia"] run scoreboard players add @a[scores={ready=1,dead=0,num=18}] votedC 1
    execute as @a[scores={ready=1,dead=0,vote=19}] if items entity @s container.28 minecraft:popped_chorus_fruit[item_model="plugin:hiro"] if items entity @s container.29 minecraft:popped_chorus_fruit[item_model="plugin:reia"] run scoreboard players add @a[scores={ready=1,dead=0,num=19}] votedC 1
    execute as @a[scores={ready=1,dead=0,vote=20}] if items entity @s container.28 minecraft:popped_chorus_fruit[item_model="plugin:hiro"] if items entity @s container.29 minecraft:popped_chorus_fruit[item_model="plugin:reia"] run scoreboard players add @a[scores={ready=1,dead=0,num=20}] votedC 1

#调用比较组件
function manosaba:framework/tribunal/vote/vote_compare



