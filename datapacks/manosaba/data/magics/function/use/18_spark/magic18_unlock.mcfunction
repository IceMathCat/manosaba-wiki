advancement revoke @s only magics:18_spark/magic18_unlock
execute unless score @s MagicSort matches 18 run return fail
#regive tag+
tag @s add regive_unlock18

#不满足regive
execute if entity @s[scores={witchProg=0..60}] run schedule function magics:magic_regive/17_potion/magic17_unlock_regive 1t

#schedule regive
execute run schedule function magics:magic_regive/18_spark/magic18_unlock_regive 1t

#不满足截断
execute if entity @s[scores={witchProg=0..60}] run return 0

#重置进度

#解锁音效
execute as @s[scores={volume=3}] at @s run playsound manosaba:savedata ambient @s ~ ~ ~ 0.3
execute as @s[scores={volume=2}] at @s run playsound manosaba:savedata ambient @s ~ ~ ~ 0.2
execute as @s[scores={volume=1}] at @s run playsound manosaba:savedata ambient @s ~ ~ ~ 0.1
scoreboard players set @s[scores={witchProg=61..}] magic2 1

#tellraw
tellraw @s [{text:"* "},{text:"解放技已成功解锁!",color:gold}]

#cd init
scoreboard players set @s cd2 10

#魔法item
schedule function magics:magic_regive/18_spark/magic18b_regive 1t
tag @s add regive18b
