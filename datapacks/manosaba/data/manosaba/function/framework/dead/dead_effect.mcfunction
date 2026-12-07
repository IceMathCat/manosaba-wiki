##接受参数 entity @s(玩家nbt)

#trigger reset
scoreboard players set @s deadtest 0

##return
#游戏进程未开始
execute if score manosaba:data Gaming matches 0 run return fail
#未处于游戏状态的玩家
execute unless entity @s[scores={ready=1,dead=0}] run return fail


#基本attribute重置
attribute @s movement_speed base set 0.1
attribute @s jump_strength base set 0.42
attribute @s camera_distance base set 4.0
attribute @s safe_fall_distance base set 3.0
attribute @s fall_damage_multiplier base set 1
attribute @s max_health modifier remove minecraft:health_set
attribute @s gravity base set 0.08
#钝伤attribute
attribute @s movement_speed modifier remove manosaba:blunt
attribute @s minecraft:jump_strength modifier remove manosaba:blunt
scoreboard players set @s blunt_minus 0
#attribute
attribute @s scale base set 1
attribute @s max_health base set 20

#延时调用结束判定
execute if score manosaba:data judging matches 0 run schedule function manosaba:game/game_end/game_end_detect 5s replace
execute if score manosaba:data judging matches 1 if score manosaba:data surveyT matches 1.. run schedule function manosaba:game/game_end/game_end_detect 5s replace

#sound stop
stopsound @s

# $give @s player_head[profile={id:$(UUID)}]
# $summon item ~ ~-2 ~ {Item:{id:"minecraft:player_head",components:{profile:{id:$(UUID)}}}}

#死亡音效
execute at @s run playsound manosaba:bodyhit voice @a ~ ~ ~ 0.75 0.8
execute at @s run playsound minecraft:block.honey_block.break voice @a ~ ~ ~ 0.75 0.3

#给周围预备魔女压力
execute at @s run scoreboard players add @a[distance=..5,scores={ready=1,dead=0,role=1}] dwitchProg 30

#降低共犯，杀意魔女压力
execute at @s run scoreboard players remove @a[distance=..5,scores={ready=1,dead=0,role=2}] dwitchProg 15
execute at @s run scoreboard players remove @a[distance=..5,scores={ready=1,dead=0,role=4}] dwitchProg 15

#血粒子
execute at @s positioned ~ ~0.5 ~ run particle block{block_state: "minecraft:nether_wart_block"} ~ ~ ~ 0.35 0.35 0.35 2 64
execute at @s positioned ~ ~1.5 ~ run particle block{block_state: "minecraft:nether_wart_block"} ~ ~ ~ 0.35 0.35 0.35 2 64
execute at @s positioned ~ ~2.5 ~ run particle block{block_state: "minecraft:nether_wart_block"} ~ ~ ~ 0.35 0.35 0.35 2 64

#尸体生成
$execute if score manosaba:data judging matches 0 at @s run summon mannequin ~ ~1 ~ {profile:{id:$(UUID)},Tags:["Corpse","summon"],Motion:[0.01,0.4,-0.01],Invulnerable:true,pose:"fall_flying",attributes:$(attributes),Rotation:$(Rotation),Silent:true,hide_description:true,CustomNameVisible:false,Passengers:[{"id":interaction,height:-0.9,Tags:[Corpse]},{"id":interaction,height:0.1,Tags:[Corpse]}]}
$execute if score manosaba:data judging matches 1 if score manosaba:data isExecuting matches 0 at @s run summon mannequin ~ ~1 ~ {profile:{id:$(UUID)},Tags:["Corpse","summon"],Motion:[0.01,0.4,-0.01],Invulnerable:true,pose:"fall_flying",attributes:$(attributes),Rotation:$(Rotation),Silent:true,hide_description:true,CustomNameVisible:false,Passengers:[{"id":interaction,height:-0.9,Tags:[Corpse]},{"id":interaction,height:0.1,Tags:[Corpse]}]}
$execute if score manosaba:data judging matches 1 if score manosaba:data isExecuting matches 1 at @s run summon mannequin ~ ~1 ~ {profile:{id:$(UUID)},Tags:["Execution","summon"],Motion:[0.01,0.4,-0.01],Invulnerable:true,pose:"fall_flying",attributes:$(attributes),Rotation:$(Rotation),Silent:true,hide_description:true,CustomNameVisible:false}
scoreboard players set @e[tag=summon,type=mannequin] discovered 0
#骨头效果
execute at @s run summon snowball ~ ~0.5 ~ {Item:{id:"minecraft:bone",components:{max_stack_size:1}},Motion:[0.08,0.4,-0.04],Tags:["Corpse"],Invulnerable:true}
execute at @s run summon snowball ~ ~0.5 ~ {Item:{id:"minecraft:bone",components:{max_stack_size:1}},Motion:[-0.06,0.45,0.05],Tags:["Corpse"],Invulnerable:true}
execute at @s run summon snowball ~ ~0.5 ~ {Item:{id:"minecraft:bone",components:{max_stack_size:1}},Motion:[-0.07,0.38,-0.06],Tags:["Corpse"],Invulnerable:true}
execute at @s run summon snowball ~ ~0.5 ~ {Item:{id:"minecraft:bone",components:{max_stack_size:1}},Motion:[-0.02,0.38,-0.03],Tags:["Corpse"],Invulnerable:true}
execute at @s run summon snowball ~ ~0.5 ~ {Item:{id:"minecraft:bone",components:{max_stack_size:1}},Motion:[0.04,0.34,0.06],Tags:["Corpse"],Invulnerable:true}
execute at @s run summon snowball ~ ~0.5 ~ {Item:{id:"minecraft:bone",components:{max_stack_size:1}},Motion:[0.06,0.34,0.05],Tags:["Corpse"],Invulnerable:true}

#尸体装备同步
item replace entity @e[type=mannequin,tag=Corpse,tag=summon] armor.head from entity @s armor.head
item replace entity @e[type=mannequin,tag=Corpse,tag=summon] armor.chest from entity @s armor.chest
item replace entity @e[type=mannequin,tag=Corpse,tag=summon] armor.legs from entity @s armor.legs
item replace entity @e[type=mannequin,tag=Corpse,tag=summon] armor.feet from entity @s armor.feet
item replace entity @e[type=mannequin,tag=Corpse,tag=summon] weapon.mainhand from entity @s weapon.mainhand
item replace entity @e[type=mannequin,tag=Corpse,tag=summon] weapon.offhand from entity @s weapon.offhand

#死亡时间记录
execute at @s as @n[type=mannequin,tag=summon,tag=Corpse] store result score @s dead_time run time query gametime

#team join
team join Corpse @e[tag=summon,type=mannequin]

#num operation
execute at @s run scoreboard players operation @n[tag=summon,type=mannequin] num = @s num

#CustomName = num
execute as @e[tag=summon,type=mannequin] run function manosaba:framework/dead/corpse_numget

#EDC init
scoreboard players set @e[tag=summon,type=mannequin] EditCorpse 0

#杀死玩家骑乘实体
#function manosaba:chair/player_rider/get_num
#function manosaba:chair/player_rider/kill_player_ride with storage chair:num

#title
title @s subtitle [{text:"在下一次开庭之前，请先随意逛逛吧~",color:gray}]
title @s title [{text:"-",color:white},{text:"☠",color:red},{text:"-",color:white}]

#music
execute if entity @s[scores={volume=1}] at @s run playsound manosaba:bloom_piano ambient @s ~ ~ ~ 0.1
execute if entity @s[scores={volume=2}] at @s run playsound manosaba:bloom_piano ambient @s ~ ~ ~ 0.2
execute if entity @s[scores={volume=3}] at @s run playsound manosaba:bloom_piano ambient @s ~ ~ ~ 0.3

#月代雪饰品触发
execute as @a[scores={ready=1,dead=0}] if items entity @s container.27 minecraft:popped_chorus_fruit[item_model="plugin:yuki"] \
run function plugins:effect/yuki/yuki_add_witch

##broadcast模块
#凶杀状态记录
execute store result score @s beHurtT run data get entity @s last_hurt_by_player_memory_time
#存储凶手UUID
data modify storage player:dead murder set from entity @s last_hurt_by_player
#死亡时间
execute store result storage player:dead day int 1 run scoreboard players get manosaba:data day
execute store result storage player:dead taskC int 1 run scoreboard players get manosaba:data taskC
execute store result storage player:dead taskT int 1 run scoreboard players get manosaba:data taskT
#将UUID转化为玩家积分值
function manosaba:framework/dead/dead_broadcast/change_uuidtscore with storage player:dead
#死亡数据临时标签
tag @s add data_synchronize
#死亡数据延迟同步
schedule function manosaba:framework/dead/synchronize_delay 5t replace

##组件尾

#tag (-)
tag @e[type=mannequin] remove summon
#scores
execute if score manosaba:data Gaming matches 1 run scoreboard players set @s dead 1

# #team join
# team join DeadUnkown @s

#teleport
tp @s -7 0 -198
#spawnpoint
spawnpoint @s -7 0 -198

#clear
clear @s[gamemode=!creative]