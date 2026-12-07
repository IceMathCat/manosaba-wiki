#传入 {col,num}
$execute if score @s ScrollNote$(num) matches $(col) run return run playsound minecraft:block.note_block.bit

tellraw @s {text:"\n竟然记错了呢，再来一次吧",color:"#7DE5FC",italic:true,bold:true}
playsound minecraft:block.note_block.bit master @s ~ ~ ~ 1 0.5
function props:effection/common/scroll/round_init
