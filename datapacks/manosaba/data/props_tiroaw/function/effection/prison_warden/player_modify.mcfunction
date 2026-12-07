execute if function api:oob/enter run return run tellraw @s {text:"当前状态无法进入监控",color:yellow}

function props_tiroaw:api/item_operation/switch_item
function props_tiroaw:api/item_operation/hotbar_clear

function api:forbid_hotbar/enter

effect give @s invisibility infinite 0 true
effect give @s resistance infinite 5 true
effect give @s weakness infinite 200 true

execute unless entity @s[tag=using_monitor] run tellraw @s [{"text":"按下shift键可退出监控","color":"yellow"}]

tag @s add using_monitor
