#advance
advancement revoke @s only props_myc:syringe_majo

#legal check
execute unless entity @s[scores={ready=1,dead=0}] run return fail

function props_myc:break_give/syringe_use

effect give @s night_vision 3 255
effect give @s weakness 3 255
effect give @s slowness 3 255
effect give @s darkness 5 255
effect give @s blindness 5 255
effect give @s regeneration 90 255 true

execute as @s at @s run playsound entity.warden.dig ambient @a ~ ~ ~ 1 1.25

scoreboard players set @s syringeMajoMinus 90

#condition func minus
execute unless score manosaba:data isMajoMinusing matches 1 run schedule function props_myc:effection/common/syringe_majo/syringe_majo_minus 1s