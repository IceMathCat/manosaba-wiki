##接收参数 $(ready)--准备人数

#random value
$execute store result score role:data.num majoFinalize run random value 1..$(ready)
#storage
execute store result storage role:data num int 1.0 run scoreboard players get role:data.num majoFinalize
#func
function manosaba:framework/players/role/majo/majo_check with storage role:data

#clear Presupposition
tag @a[tag=majo] remove majo
