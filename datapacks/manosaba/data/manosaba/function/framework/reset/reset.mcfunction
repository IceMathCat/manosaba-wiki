#datakeeper
function manosaba:framework/reset/data_reset

#players
execute as @a[gamemode=!creative,scores={ready=1}] run function manosaba:framework/reset/player_reset
scoreboard players reset * Playing

#entities
function manosaba:framework/reset/entity_reset

#schedules
function manosaba:framework/reset/schedule_reset

#scene
function manosaba:framework/tribunal/execution/anim/default/frames/default_1

#daylight cycle
gamerule doDaylightCycle false
#time
time set noon