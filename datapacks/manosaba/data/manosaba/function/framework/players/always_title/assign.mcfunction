##自调用
#dwitchProg = 0
execute as @a[scores={ready=1,dead=0,cd1=1..,cd2=1..,magic2=1,dwitchProg=-5..5}] run function manosaba:framework/players/always_title/assign1
execute as @a[scores={ready=1,dead=0,cd1=0,cd2=1..,magic2=1,dwitchProg=-5..5}] run function manosaba:framework/players/always_title/assign2
execute as @a[scores={ready=1,dead=0,cd1=1..,cd2=0,magic2=1,dwitchProg=-5..5}] run function manosaba:framework/players/always_title/assign3
execute as @a[scores={ready=1,dead=0,cd1=0,cd2=0,magic2=1,dwitchProg=-5..5}] run function manosaba:framework/players/always_title/assign4
execute as @a[scores={ready=1,dead=0,cd1=1..,magic2=0,dwitchProg=-5..5}] run function manosaba:framework/players/always_title/assign5
execute as @a[scores={ready=1,dead=0,cd1=0,magic2=0,dwitchProg=-5..5}] run function manosaba:framework/players/always_title/assign6
