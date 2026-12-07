
#血粒子
execute as @a[scores={ready=1,dead=0}] at @s run particle block{block_state: "minecraft:nether_wart_block"} ~ ~0.5 ~ 0.2 1 0.2 1 64

execute as @a[scores={ready=1,dead=0}] unless score @s incorporeityStatus matches 1.. run function props_tiroaw:api/health_operation/data_get {"data":-6}
#end
schedule function manosaba:framework/tribunal/tribunal_end 6s