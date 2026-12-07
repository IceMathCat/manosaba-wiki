scoreboard players add @s ScrollRound 1

execute if score @s ScrollRound matches 3.. run return run function props:effection/common/scroll/scroll_escape

playsound minecraft:entity.player.levelup
tellraw @s {text:"\n竟然答对了，再来一次吧~",color:"#7DE5FC",italic:true,bold:true}
function props:effection/common/scroll/round_init
