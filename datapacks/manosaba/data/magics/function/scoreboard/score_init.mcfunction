##data
#射线计数
scoreboard objectives add raycast_distance dummy

scoreboard objectives add UUID0 dummy
scoreboard objectives add UUID1 dummy
scoreboard objectives add UUID2 dummy
scoreboard objectives add UUID3 dummy
#伤害计数
scoreboard objectives add damage_dealt minecraft.custom:minecraft.damage_dealt
scoreboard objectives add damage_dealt_absorbed minecraft.custom:minecraft.damage_dealt_absorbed
scoreboard objectives add damage_dealt_resisted minecraft.custom:minecraft.damage_dealt_resisted
#魔法计时器
scoreboard objectives add magic6_PT playerKillCount
scoreboard objectives add magic6a_times dummy
scoreboard players set @a magic6a_times 0

scoreboard objectives add MP_B_conut dummy

scoreboard objectives add power13a_timer dummy
scoreboard objectives add power13b_timer dummy
scoreboard objectives add speed14a_timer dummy
#诅咒系统
scoreboard objectives add curse_mark dummy
scoreboard objectives add curse_roll dummy
scoreboard objectives add vampire_rank dummy
scoreboard objectives add vampire_Sacrifice dummy

scoreboard objectives add curse_temp dummy
scoreboard objectives add curse_damage dummy
#浮空系统
scoreboard objectives add fly_state dummy
#幽灵系统
scoreboard objectives add ghost_state dummy
#眼睛系统
scoreboard objectives add eye_insight_num dummy
scoreboard objectives add eye_curse_count dummy
#药水系统 
scoreboard objectives add potion_random dummy
#火花系统
scoreboard objectives add spark18b_timer dummy
#灯笼系统
scoreboard objectives add lantern_total dummy
scoreboard objectives add lantern_alive dummy
#因子系统
scoreboard objectives add red22a_timer dummy
#触及系统
scoreboard objectives add reach23a_timer dummy
scoreboard objectives add reach23b_timer dummy
#传送门系统
scoreboard objectives add portal24_count dummy
scoreboard objectives add portal24_color dummy
scoreboard objectives add portal24b_count dummy
scoreboard objectives add portal24b_color dummy
scoreboard objectives add portal24b_tp_cd dummy
scoreboard objectives add portal24_owner dummy
scoreboard objectives add portal24_point_color dummy
scoreboard objectives add portal24_tp_cd dummy
scoreboard objectives add temp_nearest_color dummy
#反射
scoreboard objectives add reflect5_time dummy
#常量
scoreboard players set #20 raycast_distance 20
scoreboard players set #0 raycast_distance 0
scoreboard players set #8 raycast_distance 8
scoreboard players set #30 raycast_distance 30
##players
scoreboard players set @a portal24_tp_cd 0
#others

#通用技能时间
scoreboard objectives add general_magic_duration dummy