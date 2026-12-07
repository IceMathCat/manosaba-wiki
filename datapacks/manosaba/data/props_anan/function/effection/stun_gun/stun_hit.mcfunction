# 对命中目标施加麻痹效果
function props_anan:effection/stun_gun/stun_paralyze with entity @e[distance=..0.5,type=!player,type=!arrow,sort=nearest,limit=1]
# 清除箭矢
kill @s
