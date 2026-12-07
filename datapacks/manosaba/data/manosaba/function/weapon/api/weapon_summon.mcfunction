##接收参数 $(UUID) -获取者UUID $(num) -获取者号数 $(item) -实体物品组件 

#summon item
$summon item ~ ~0.25 ~ {Owner:$(UUID),Item:$(item),PickupDelay:1}

#storage name
$data modify storage weapon:data get.name set from storage game:player.$(num) name

#func log
function manosaba:weapon/api/weapon_log with storage weapon:data get