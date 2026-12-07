##接收参数 $(murderNum)

#dead name get
$data modify storage player:dead murder_name set from block 1000 45 999 Items[$(murderNum)].components."minecraft:item_name".hover_event.name

#func macro
function manosaba:framework/dead/dead_broadcast/name_get/murder_name_append with storage player:dead