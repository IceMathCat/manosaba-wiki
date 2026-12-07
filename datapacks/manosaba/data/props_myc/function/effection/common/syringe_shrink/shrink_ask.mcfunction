#advancement
advancement revoke @s only props_myc:syringe_shrink

#legal check
execute unless entity @s[scores={ready=1,dead=0}] run return fail

function props_myc:break_give/syringe_use

#score
scoreboard players set @s syringeShrinkMinus 30

#sound
execute as @s at @s run playsound entity.warden.dig ambient @a ~ ~ ~ 1 1.8

#particle
execute as @s at @s run particle minecraft:firework ~ ~1.5 ~ 0.2 0.2 0.2 0.1 64 force
execute as @s at @s run particle minecraft:raid_omen ~ ~1 ~ 0.5 0.5 0.5 0.5 16

#attribute scale
attribute @s scale base set 0.4

#condition func minus
execute unless score manosaba:data isShrinkMinusing matches 1 run schedule function props_myc:effection/common/syringe_shrink/shrink_minus 1s