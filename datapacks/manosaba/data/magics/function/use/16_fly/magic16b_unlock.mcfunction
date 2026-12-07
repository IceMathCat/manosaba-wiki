advancement revoke @s only magics:16_fly/magic16_unlock
execute unless score @s MagicSort matches 16 run return fail
#regive tag+
tag @s[scores={witchProg=0..50}] add regive_unlock16

#不满足regive
execute if entity @s[scores={witchProg=0..50}] run schedule function magics:magic_regive/16_fly/magic16_unlock_regive 1t

#重置进度

#不满足截断
execute if entity @s[scores={witchProg=0..50}] run return fail

#magic2 0 -> 1
scoreboard players set @s[scores={witchProg=51..}] magic2 1

#解锁音效
execute as @s[scores={volume=3,magic2=1}] at @s run playsound manosaba:savedata ambient @s ~ ~ ~ 0.3
execute as @s[scores={volume=2,magic2=1}] at @s run playsound manosaba:savedata ambient @s ~ ~ ~ 0.2
execute as @s[scores={volume=1,magic2=1}] at @s run playsound manosaba:savedata ambient @s ~ ~ ~ 0.1

#tellraw
tellraw @s [{text:"* "},{text:"浮空已成功解锁!",color:light_purple}]

#cd init
scoreboard players set @s cd2 10

#魔法item
schedule function magics:magic_regive/16_fly/magic16a_regive 1t
schedule function magics:magic_regive/16_fly/magic16b_regive 1t
tag @s[scores={magic2=1}] add regive16a
tag @s[scores={magic2=1}] add regive16b
