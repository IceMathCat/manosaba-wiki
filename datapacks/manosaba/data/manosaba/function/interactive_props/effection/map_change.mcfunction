#advancement reset
advancement revoke @s only manosaba:map_use
#sound 
execute as @s at @s run playsound ui.button.click ambient @s ~ ~ ~ 0.5 1.5

#change value
execute if entity @s[scores={map_display=2}] run return run scoreboard players set @s map_display 0
scoreboard players add @s[scores={map_display=0..1}] map_display 1

