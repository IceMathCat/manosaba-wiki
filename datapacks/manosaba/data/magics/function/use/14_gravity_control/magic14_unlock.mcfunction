advancement revoke @s only magics:14_gravity_control/magic14_unlock
execute unless score @s MagicSort matches 14 run return fail
#不满足regive
tag @s[scores={witchProg=0..60}] add regive_unlock14
execute if entity @s[scores={witchProg=0..60}] run return run schedule function magics:magic_regive/14_gravity_control/magic14_unlock_regive 1t

#重置进度

#magic2 0 -> 1
scoreboard players set @s[scores={witchProg=61..}] magic2 1

#解锁音效
execute as @s[scores={volume=3,magic2=1}] at @s run playsound manosaba:savedata ambient @s ~ ~ ~ 0.3
execute as @s[scores={volume=2,magic2=1}] at @s run playsound manosaba:savedata ambient @s ~ ~ ~ 0.2
execute as @s[scores={volume=1,magic2=1}] at @s run playsound manosaba:savedata ambient @s ~ ~ ~ 0.1

#tellraw
tellraw @s [{text:"* "},{text:"解放技已成功解锁!",color:aqua}]

#cd init
scoreboard players set @s cd2 10

#魔法item

schedule function magics:magic_regive/14_gravity_control/magic14b_regive 1t
tag @s[scores={magic2=1}] add regive14b
