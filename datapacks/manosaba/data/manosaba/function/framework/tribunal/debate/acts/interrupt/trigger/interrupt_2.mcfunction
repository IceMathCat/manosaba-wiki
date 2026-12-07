#stopsound
stopsound @a voice
#bossbar inv.
bossbar set judge2 visible false
bossbar set organize visible false
bossbar set infer visible false
#speech time to 1
scoreboard players set manosaba:data judge2T 1
scoreboard players set manosaba:data organizeT 1
scoreboard players set manosaba:data inferT 1
#effection
execute as @s run function manosaba:framework/tribunal/debate/acts/interrupt/derivate/derivate_start
#trigger reset @a(except @s)
execute as @a[scores={ready=1,dead=0}] unless entity @s[scores={interrupted=-2}] run trigger speeched set 0
#score reset
scoreboard players set @a interrupted 0