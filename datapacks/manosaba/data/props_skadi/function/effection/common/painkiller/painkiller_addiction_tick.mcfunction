effect give @s nausea 10 0 true
effect give @s slowness 10 1 true
playsound manosaba:ear_ringing player @s ~ ~ ~ 0.03 1
execute if score @s PainkillerAddictionTimer matches 1 run scoreboard players add @s dwitchProg 40
execute if score @s PainkillerAddictionTimer matches 1 run scoreboard players set @s PainkillerAddictionBoolean 0