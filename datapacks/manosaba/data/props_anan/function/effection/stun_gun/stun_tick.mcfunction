# 电击弹追踪检测（每2tick执行一次）
# 检测命中实体（0.5格半径内）
execute as @e[type=arrow,tag=gun_projectile] at @s if entity @e[distance=..0.5,type=!player,type=!arrow,limit=1] run function props_anan:effection/stun_gun/stun_hit

# 清理着地箭矢
kill @e[type=arrow,tag=gun_projectile,nbt={inGround:1b}]

# 重置计时器
scoreboard players set #global gun.tick_timer 0
