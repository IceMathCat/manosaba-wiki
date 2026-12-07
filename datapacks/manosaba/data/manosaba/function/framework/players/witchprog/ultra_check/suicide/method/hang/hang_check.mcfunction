##检验是否符合上吊条件

#arrow summon
execute as @s at @s run summon arrow ~ ~ ~ {NoGravity:1b,Motion:[0.0,1.0,0.0],Tags:["summon","hang_check"],Silent:1b,LeftOwner:0b,Invulnerable:1b}

#arrow num assign
execute as @s at @s run scoreboard players operation @n[type=arrow,tag=summon,tag=hang_check] num = @s num

#arrow time init
execute as @s at @s run scoreboard players set @n[type=arrow,tag=summon,tag=hang_check] hangArrowCheckT 0

#summon tag(-)
tag @e[type=arrow,tag=summon,tag=hang_check] remove summon

#func check progress
function manosaba:framework/players/witchprog/ultra_check/suicide/method/hang/hang_check_progress