#stopsound
stopsound @a voice
#effection
execute as @s run function manosaba:framework/tribunal/debate/acts/speech/organize/organize_start
#trigger reset @a(except @s)
execute as @a[scores={ready=1,dead=0}] unless entity @s[scores={speeched=-2}] run trigger speeched set 0
#score reset
scoreboard players set @a speeched 0