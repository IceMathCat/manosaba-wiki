
#bossbar inv.
bossbar set judge2 visible false
bossbar set organize visible false
bossbar set infer visible false
bossbar set refute visible false
bossbar set derivate visible false

#acts time reset
scoreboard players set manosaba:data judge2T 1
scoreboard players set manosaba:data organizeT 1
scoreboard players set manosaba:data inferT 1
scoreboard players set manosaba:data refuteT 1
scoreboard players set manosaba:data derivateT 1

#musicstop
stopsound @a voice

#finalvote -> 1
scoreboard players set manosaba:data finalvote 1
#调用投票进程
function manosaba:framework/tribunal/vote/vote_start