
advancement revoke @s only props_anan:echo

execute store result storage props:echo anchor_id int 1 run random value 1..1000
function props_anan:effection/echo_anchor/summon/summon with storage props:echo
#execute as @e[type=armor_stand,tag=anchor,limit=1] run function props_anan:effection/echo_anchor/spread_ring/spread_ring
##需要建立storage

