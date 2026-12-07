#扣除惊恐计时
execute as @a if score @s scatter matches 1.. run scoreboard players remove @s scatter 1 
#惊恐效果
execute as @a if score @s scatter matches 1.. run function api:camera_shaking/camera_shaking_core {x_yaw:4000,y_yaw:4000}
#还原攻击力，移速
execute as @a if score @s scatter matches 1 run attribute @s attack_damage modifier remove scatter
execute as @a if score @s scatter matches 1 run attribute @s movement_speed base set 0.1
#幻听计时
execute as @a if score @s scatter matches 1.. if score @s hallucination matches 1.. run scoreboard players remove @s hallucination 1
execute as @a if score @s scatter matches 1.. if score @s hallucination matches 0 run function talent:effection/23_ability_narcolepsy/hallucination
#自调用
schedule function talent:effection/23_ability_narcolepsy/scatter 1t replace

