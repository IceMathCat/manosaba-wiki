##接收参数 $(num)
$execute as @a[scores={num=$(num),ready=1,dead=0}] run function manosaba:framework/players/inventory/inv_hotbar/inv$(num)
