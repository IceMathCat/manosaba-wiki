advancement revoke @s only magics:3_hallucinate/magic3_unlock
execute unless score @s MagicSort matches 3 run return fail
#重置进度

#不满足regive
tag @s[scores={witchProg=0..80}] add regive_unlock3
execute if entity @s[scores={witchProg=0..80}] run return run schedule function magics:magic_regive/3_hallucinate/magic3_unlock_regive 1t

#magic2 0 -> 1
scoreboard players set @s[scores={witchProg=81..}] magic2 1

#解锁音效
execute as @s[scores={volume=3,magic2=1}] at @s run playsound manosaba:savedata ambient @s ~ ~ ~ 0.3
execute as @s[scores={volume=2,magic2=1}] at @s run playsound manosaba:savedata ambient @s ~ ~ ~ 0.2
execute as @s[scores={volume=1,magic2=1}] at @s run playsound manosaba:savedata ambient @s ~ ~ ~ 0.1

#tellraw
tellraw @s [{text:"* "},{text:"解放术已成功解锁!",color:red}]

#cd init
scoreboard players set @s cd2 60

#魔法item
tag @s add regive3b
schedule function magics:magic_regive/3_hallucinate/magic3b_regive 1t