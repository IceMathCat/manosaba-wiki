
#xp --
execute as @a[scores={cereT=1..}] run xp add @s -1 levels
#score --
execute as @a[scores={cereT=1..}] run scoreboard players remove @s cereT 1

#minus sound
execute as @a[scores={cereT=1..}] at @s run playsound ui.button.click ambient @s ~ ~ ~ 0.5 0.65

#timeout replace
execute as @a[scores={cereT=1}] run function props_myc:regive/unique/ceremonial/ceremonial_regive

#recycle
execute if entity @a[scores={cereT=1..}] run schedule function props_myc:effection/unique/ceremonial/ceremonial_minus 1s
