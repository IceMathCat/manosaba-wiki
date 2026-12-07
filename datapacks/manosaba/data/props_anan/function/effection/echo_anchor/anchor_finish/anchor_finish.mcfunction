# 确定压力等级（纯文本）
execute if score @s witchProg matches ..20 run data modify storage props:echo level set value {text:"安全",color:"#1BED1E"}
execute if score @s witchProg matches 21..40 run data modify storage props:echo level set value {text:"低危",color:"#ABED1B"}
execute if score @s witchProg matches 41..60 run data modify storage props:echo level set value {text:"中危",color:"#F1DC20"}
execute if score @s witchProg matches 61..80 run data modify storage props:echo level set value {text:"危险",color:"#F29020"}
execute if score @s witchProg matches 81.. run data modify storage props:echo level set value {text:"高危",color:"#F23920"}

# 清空列表
data modify storage props:echo raw_names set value []
scoreboard players set #props_anan:echo general_compute 1
$execute as @p[tag=anchor_$(anchor_id)] run function props_anan:effection/echo_anchor/anchor_finish/num_get

# 调用证物生成
execute at @s run function props_anan:effection/echo_anchor/anchor_finish/anchor_evidence with storage props:echo

#execute as @e[type=armor_stand,tag=anchor,limit=1] run function props_anan:effection/echo_anchor/spread_ring/stop
# 移除锚点
kill @s