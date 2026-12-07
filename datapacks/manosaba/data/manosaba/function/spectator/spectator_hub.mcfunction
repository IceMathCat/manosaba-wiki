#if team
execute if entity @s[team=tutorial1] run team leave @s
#value reset
scoreboard players set @s hub 0
scoreboard players set @s tutorialT 0
#sound stop
stopsound @s ambient manosaba:opening
#gmd
gamemode adventure @s
#pos
function manosaba:framework/reset/player_pos
#sound
playsound entity.player.teleport