#删除成就
advancement revoke @s only props:rope
#找到前方一个内的玩家
execute positioned ^ ^ ^0.76 as @p[distance=..0.74,scores={ready=1,dead=0}] run tag @s add rope
execute unless entity @p[tag=rope,scores={ready=1,dead=0}] run return fail
#判断饱食度是否>=3
execute store result score @s FoodLevel run data get entity @s foodLevel
execute unless score @s FoodLevel matches 3.. run return run execute as @p[tag=rope,scores={ready=1,dead=0}] run tag @s remove rope
#判断前方玩家是否背对着自己
execute store result score @s rotation run data get entity @s Rotation[0]
execute store result score @p[tag=rope,scores={ready=1,dead=0}] rotation run data get entity @p[tag=rope,scores={ready=1,dead=0}] Rotation[0]
scoreboard players operation @s rotation -= @p[tag=rope,scores={ready=1,dead=0}] rotation
execute unless score @s rotation matches -90..90 run return run execute as @p[tag=rope,scores={ready=1,dead=0}] run tag @s remove rope
#将前方玩家绑住
tp @p[tag=rope,scores={ready=1,dead=0}] ^ ^0.4 ^0.6 ~ ~
execute as @p[tag=rope,scores={ready=1,dead=0}] at @s unless block ~ ~ ~ air if block ~ ~0.4 ~ air run tp @s ~ ~0.4 ~
execute as @p[tag=rope,scores={ready=1,dead=0}] at @s unless block ~ ~ ~ air if block ~ ~0.2 ~ air run tp @s ~ ~0.2 ~
execute as @p[tag=rope,scores={ready=1,dead=0}] at @s unless block ~ ~ ~ air if block ~ ~0.1 ~ air run tp @s ~ ~0.1 ~
effect give @p[tag=rope,scores={ready=1,dead=0}] weakness 10 5 true

#播放音效
execute as @s run function props:asks/common/rope_sound
execute as @p[tag=rope,scores={ready=1,dead=0}] run function props:asks/common/rope_sound
#判断该玩家上次被绑的时间
execute store result score @p[tag=rope,scores={ready=1,dead=0}] RopeUser run time query gametime
execute as @p[tag=rope,scores={ready=1,dead=0}] run scoreboard players operation @s RopeUser -= @s LastRopeUser
execute if score @p[tag=rope,scores={ready=1,dead=0}] RopeUser matches 100.. run return run function props:asks/common/last_rope
execute unless score @s RopeUser matches 40..100 run return run execute as @p[tag=rope] run tag @s remove rope
#施加伤害，减饱食度
damage @p[tag=rope,scores={ready=1,dead=0}] 6 minecraft:in_wall
#execute run effect give @p[tag=rope] instant_damage 1 0 true
effect give @s hunger 1 160 true
execute store result score @p[tag=rope,scores={ready=1,dead=0}] LastRopeUser run time query gametime
# execute as @p[tag=rope] run tag @s remove rope
#降低耐久
execute if items entity @s weapon.mainhand minecraft:cactus_flower run return run function props:regive/common/rope/main_rope
execute if items entity @s weapon.offhand minecraft:cactus_flower run return run function props:regive/common/rope/off_rope
