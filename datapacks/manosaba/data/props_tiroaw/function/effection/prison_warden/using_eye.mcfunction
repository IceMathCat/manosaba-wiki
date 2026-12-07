advancement revoke @s only props_tiroaw:using_monitor
execute store result storage manosaba:monitor num int 1 run scoreboard players get @s num
function props_tiroaw:asks/unique/prison_warden/using_eye with storage manosaba:monitor
execute if entity @s[tag=oob] run function props_tiroaw:regive/unique/prison_warden/eye_of_peison_warden