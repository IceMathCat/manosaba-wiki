advancement revoke @s only manosaba:interaction/reset_button
execute if entity @a[scores={dead=0,ready=1}] run return run tellraw @s {"text":"游戏正在进行中，无法重置",color:"red"}

function manosaba:debug/reload
function manosaba:debug/minigame_reload