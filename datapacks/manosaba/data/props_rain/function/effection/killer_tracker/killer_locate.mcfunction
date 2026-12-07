execute if data storage props_rain:killer_tracker {killer_num:0} run return run tellraw @a[tag=killer_tracker] {text:"摇动铃铛，并未传来回响……",color:red}
execute if data storage props_rain:killer_tracker {killer_num:0} run return run tellraw @a[tag=killer_tracker] {text:"(附近没有尸体或导致尸体死亡的直接伤害来源不为玩家)",color:gray}
$execute if entity @n[scores={num=$(killer_num),dead=0},distance=..30,type=player] run tellraw @a[tag=killer_tracker] {text:"血腥的气息萦绕在附近……",color:red}
$execute if entity @n[scores={num=$(killer_num),dead=0},distance=..30,type=player] run tellraw @a[tag=killer_tracker] {text:"(凶手距你30格以内)",color:gray}
$execute if entity @n[scores={num=$(killer_num),dead=0},distance=31..60,type=player] run tellraw @a[tag=killer_tracker] {text:"血腥的气息若即若离……",color:red}
$execute if entity @n[scores={num=$(killer_num),dead=0},distance=31..60,type=player] run tellraw @a[tag=killer_tracker] {text:"(凶手距你30-60格)",color:gray}
$execute if entity @n[scores={num=$(killer_num),dead=0},distance=61..,type=player] run tellraw @a[tag=killer_tracker] {text:"血腥的气息微弱难寻……",color:red}
$execute if entity @n[scores={num=$(killer_num),dead=0},distance=61..,type=player] run tellraw @a[tag=killer_tracker] {text:"(凶手距你60格以上)",color:gray}
$execute if entity @n[scores={num=$(killer_num),dead=1},type=player] run tellraw @a[tag=killer_tracker] {text:"血腥的气息已消散殆尽……",color:red}
$execute if entity @n[scores={num=$(killer_num),dead=1},type=player] run tellraw @a[tag=killer_tracker] {text:"(凶手的位置无法确定)",color:gray}
