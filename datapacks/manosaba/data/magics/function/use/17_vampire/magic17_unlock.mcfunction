advancement revoke @s only magics:17_vampire/magic17_unlock
execute unless score @s MagicSort matches 17 run return fail
#regive tag+
tag @s[scores={witchProg=0..50}] add regive_unlock17

#不满足regive
execute if entity @s[scores={witchProg=0..50}] run schedule function magics:magic_regive/17_vampire/magic17_unlock_regive 1t

#重置进度

#不满足截断
execute if entity @s[scores={witchProg=0..50}] run return 0

#magic2 0 -> 1
scoreboard players set @s[scores={witchProg=51..}] magic2 1

#解锁音效
execute as @s[scores={volume=3,magic2=1}] at @s run playsound manosaba:savedata ambient @s ~ ~ ~ 0.3
execute as @s[scores={volume=2,magic2=1}] at @s run playsound manosaba:savedata ambient @s ~ ~ ~ 0.2
execute as @s[scores={volume=1,magic2=1}] at @s run playsound manosaba:savedata ambient @s ~ ~ ~ 0.1

#tellraw
tellraw @s [{text:"* "},{text:"解放术已成功解锁!",color:light_purple}]

#cd init
scoreboard players set @s cd2 10

#魔法item

schedule function magics:magic_regive/17_vampire/magic17b_regive 1t

tag @s[scores={magic2=1}] add regive17b
