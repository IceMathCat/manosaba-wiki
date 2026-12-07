##接收参数 $(murderNum) $(day) $(taskC) $(taskT)

# #debug
# say dead_broadcast
# $say $(murderNum)

##检验处刑阶段
#return
execute if score manosaba:data isExecuting matches 1 run return fail
#初始化值
data modify storage player:dead msg set value [{text:"☠  ",bold:false,color:"#e90000"}]

#身份
execute if entity @s[scores={role=1}] run data modify storage player:dead msg append value [{text:"[ ",bold:false,color:gold},{text:"预备魔女",bold:false,color:"#65a5ff"},{text:" ] ",bold:false,color:gold}]
execute if entity @s[scores={role=2}] run data modify storage player:dead msg append value [{text:"[ ",bold:false,color:gold},{text:"共犯",bold:false,color:"#EE9650"},{text:" ] ",bold:false,color:gold}]
execute if entity @s[scores={role=3}] run data modify storage player:dead msg append value [{text:"[ ",bold:false,color:gold},{text:"魔女",bold:false,color:"#FFD2E9"},{text:" ] ",bold:false,color:gold}]
execute if entity @s[scores={role=4}] run data modify storage player:dead msg append value [{text:"[ ",bold:false,color:gold},{text:"杀意魔女",bold:false,color:dark_red},{text:" ] ",bold:false,color:gold}]

#玩家名
#get dead num
execute store result storage player:dead deadNum int 1.0 run scoreboard players get @s num
#get dead name
function manosaba:framework/dead/dead_broadcast/name_get/dead_name with storage player:dead

##检验是否凶杀
#获取最后伤害tick值
#true -> 
execute if score @s beHurtT matches 1.. run data modify storage player:dead msg append value {text:"  被  ",bold:false,color:yellow}

#身份
$execute if score @s beHurtT matches 1.. if entity @a[scores={num=$(murderNum),role=1}] run data modify storage player:dead msg append value [{text:"[ ",bold:false,color:gold},{text:"预备魔女",bold:false,color:"#65a5ff"},{text:" ] ",bold:false,color:gold}]
$execute if score @s beHurtT matches 1.. if entity @a[scores={num=$(murderNum),role=2}] run data modify storage player:dead msg append value [{text:"[ ",bold:false,color:gold},{text:"共犯",bold:false,color:"#EE9650"},{text:" ] ",bold:false,color:gold}]
$execute if score @s beHurtT matches 1.. if entity @a[scores={num=$(murderNum),role=3}] run data modify storage player:dead msg append value [{text:"[ ",bold:false,color:gold},{text:"魔女",bold:false,color:"#FFD2E9"},{text:" ] ",bold:false,color:gold}]
$execute if score @s beHurtT matches 1.. if entity @a[scores={num=$(murderNum),role=4}] run data modify storage player:dead msg append value [{text:"[ ",bold:false,color:gold},{text:"杀意魔女",bold:false,color:dark_red},{text:" ] ",bold:false,color:gold}]

#append凶手名字
execute if score @s beHurtT matches 1.. run function manosaba:framework/dead/dead_broadcast/name_get/murder_name with storage player:dead

##检测死亡原因
function manosaba:framework/dead/dead_broadcast/dead_reason

##玩家死前状态记录
#general msg
data modify storage player:dead msg append value {text:"\n   玩家异常状态:",bold:false,color:gray}

#异常状态映射
function manosaba:framework/dead/dead_broadcast/dead_statuscast

##时间记录
$data modify storage player:dead msg append value [{text:"\n    [ ",color:gold,italic:false},{text:"第 ",color:dark_purple,italic:true},{text:"$(day)",color:red,italic:true},{text:" 天",color:dark_purple,italic:true},{text:"  任务 ",color:light_purple,italic:true},{text:"$(taskC)",color:gold,italic:true},{text:" 余 ",color:dark_purple,italic:true},{text:"$(taskT)",color:yellow,italic:true},{text:" 秒",color:dark_purple,italic:true},{text:" ]",color:gold,italic:false}]

##调用存储模块
#modify set from
data modify storage game:logs msg set from storage player:dead msg
#func macro
function manosaba:game/logs/log_record with storage game:logs

##调用死亡播报
function manosaba:framework/dead/dead_broadcast/dead_message with storage player:dead

return 1

# $tellraw @a[gamemode=!adventure] [\
#     {text:"*  ",bold:false,color:white},\
#     {selector:"@s",bold:false},\
#     {text:"被杀害了，凶手是",bold:false,color:red},\
#     {selector:"@p[nbt={UUID:$(murder)}]",bold:false},\
#     {text:"  ",bold:false,color:red},\
# ]
# $tellraw @a[gamemode=adventure,scores={dead=1..}] [\
#     {text:"*  ",bold:false,color:white},\
#     {selector:"@s",bold:false},\
#     {text:"被杀害了，凶手是",bold:false,color:red},\
#     {selector:"@p[nbt={UUID:$(murder)}]",bold:false}\
# ]
# $tellraw @s [\
#     {text:"*  ",bold:false,color:white},\
#     {selector:"@s",bold:false},\
#     {text:"被杀害了，凶手是",bold:false,color:red},\
#     {selector:"@p[nbt={UUID:$(murder)}]",bold:false}\
# ]