#say false

#modify
$execute as @p[scores={num=$(num)}] run function props_tiroaw:effection/prison_warden/player_modify

#ride
$ride @p[scores={num=$(num)}] mount @s

schedule function props_tiroaw:asks/unique/prison_warden/detect 2t