# #debug
# say 1
#store num
execute store result storage affinity:data get.num int 1.0 run scoreboard players get @s num
#dislike check
execute unless function manosaba:framework/players/affinity/main/plus/companion/unlike_test run return fail
#func macro
function manosaba:framework/players/affinity/main/plus/companion/record_cast with storage affinity:data get
#clear storage
data remove storage affinity:data get