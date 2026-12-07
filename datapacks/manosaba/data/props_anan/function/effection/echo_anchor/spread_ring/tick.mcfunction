# 如果标签已移除或锚点已不存在，则停止
execute unless entity @s[tag=radar_active] run return 0
execute unless entity @s[type=armor_stand,tag=anchor] run return 0

# 释放一圈粒子
function props_anan:effection/echo_anchor/spread_ring/spread_ring