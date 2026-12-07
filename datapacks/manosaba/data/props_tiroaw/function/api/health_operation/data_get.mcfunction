#绕过
execute if score @s incorporeityStatus matches 1.. run return fail
#数据处理
$scoreboard players set @s remove_health $(data)

execute store result score @s health run attribute @s max_health get
scoreboard players operation @s health += @s remove_health
execute if score @s health matches ..0 run function props_tiroaw:api/health_operation/karoshi
execute if score @s health matches ..0 run return 1

scoreboard players operation @s health_operation += @s remove_health
execute store result storage health:data health int 1 run scoreboard players get @s health_operation

#执行
function props_tiroaw:api/health_operation/health_operation with storage health:data

#范例
#function props_tiroaw:api/health_operation/data_get {"data":-2}
#data后负值表示扣除血量上限，正值表示增加，0表示更新
