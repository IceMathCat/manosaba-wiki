# 电击麻痹效果（对命中目标施放）
# 缓慢255 + 虚弱255 + 飘浮抑制跳跃 = 完全麻痹1秒
effect give @s minecraft:slowness 1 254 true
effect give @s minecraft:weakness 1 254 true
effect give @s minecraft:levitation 1 0 true

# 粒子特效（电击火花）
particle minecraft:electric_spark ~ ~1 ~ 0.3 0.5 0.3 0.1 8

# 播放音效
playsound minecraft:entity.lightning_bolt.thunder player @a[distance=..20] ~ ~ ~ 0.3 1.5

# 提示消息
tellraw @s {"text":"一股电流贯穿了你的身体……","color":"yellow"}
