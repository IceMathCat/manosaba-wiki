##压力值主检测逻辑 -30s一次
#zdy
execute if score manosaba:data Gaming matches 1 if score manosaba:data judging matches 1 run return run schedule function manosaba:framework/players/witchprog/witchprog_check 30s

#reset
scoreboard players set @a stressProb 0
scoreboard players set @a ultraProb 0
#random
execute as @a[scores={ready=1,dead=0,witchProg=50..}] unless entity @s[scores={role=3}] store result score @s stressProb run random value 1..1000
execute as @a[scores={ready=1,dead=0,witchProg=50..}] unless entity @s[scores={role=3}] store result score @s ultraProb run random value 1..1000
##stress debuff check
#stress -role 1
execute as @a[scores={ready=1,dead=0,role=1,witchProg=50..60,stressProb=1..100}] run function manosaba:framework/players/witchprog/debuff/role1/mild_debuff
execute as @a[scores={ready=1,dead=0,role=1,witchProg=61..70,stressProb=1..140}] run function manosaba:framework/players/witchprog/debuff/role1/moderate_debuff
execute as @a[scores={ready=1,dead=0,role=1,witchProg=71..80,stressProb=1..200}] run function manosaba:framework/players/witchprog/debuff/role1/moderate_debuff
execute as @a[scores={ready=1,dead=0,role=1,witchProg=81..90,stressProb=1..240}] run function manosaba:framework/players/witchprog/debuff/role1/severe_debuff
execute as @a[scores={ready=1,dead=0,role=1,witchProg=91..100,stressProb=1..300}] run function manosaba:framework/players/witchprog/debuff/role1/severe_debuff

#stress -role 2
execute as @a[scores={ready=1,dead=0,role=2,witchProg=50..60,stressProb=1..50}] run function manosaba:framework/players/witchprog/debuff/role2/mild_debuff
execute as @a[scores={ready=1,dead=0,role=2,witchProg=61..70,stressProb=1..70}] run function manosaba:framework/players/witchprog/debuff/role2/moderate_debuff
execute as @a[scores={ready=1,dead=0,role=2,witchProg=71..80,stressProb=1..100}] run function manosaba:framework/players/witchprog/debuff/role2/moderate_debuff
execute as @a[scores={ready=1,dead=0,role=2,witchProg=81..90,stressProb=1..120}] run function manosaba:framework/players/witchprog/debuff/role2/severe_debuff
execute as @a[scores={ready=1,dead=0,role=2,witchProg=91..100,stressProb=1..150}] run function manosaba:framework/players/witchprog/debuff/role2/severe_debuff

#stress -role 4
execute as @a[scores={ready=1,dead=0,role=4,witchProg=50..60,stressProb=1..100}] run function manosaba:framework/players/witchprog/debuff/role4/mild_debuff
execute as @a[scores={ready=1,dead=0,role=4,witchProg=61..70,stressProb=1..140}] run function manosaba:framework/players/witchprog/debuff/role4/moderate_debuff
execute as @a[scores={ready=1,dead=0,role=4,witchProg=71..80,stressProb=1..200}] run function manosaba:framework/players/witchprog/debuff/role4/moderate_debuff
execute as @a[scores={ready=1,dead=0,role=4,witchProg=81..90,stressProb=1..240}] run function manosaba:framework/players/witchprog/debuff/role4/severe_debuff
execute as @a[scores={ready=1,dead=0,role=4,witchProg=91..100,stressProb=1..300}] run function manosaba:framework/players/witchprog/debuff/role4/severe_debuff

##ultra checks
#ultra check -role 1
execute as @a[scores={ready=1,dead=0,role=1,witchProg=50..60,ultraProb=1..15}] run function manosaba:framework/players/witchprog/ultra_check/goto_single_start
execute as @a[scores={ready=1,dead=0,role=1,witchProg=61..70,ultraProb=1..25}] run function manosaba:framework/players/witchprog/ultra_check/goto_single_start
execute as @a[scores={ready=1,dead=0,role=1,witchProg=71..80,ultraProb=1..45}] run function manosaba:framework/players/witchprog/ultra_check/goto_single_start
execute as @a[scores={ready=1,dead=0,role=1,witchProg=81..90,ultraProb=1..53}] run function manosaba:framework/players/witchprog/ultra_check/goto_single_start
execute as @a[scores={ready=1,dead=0,role=1,witchProg=91..100,ultraProb=1..83}] run function manosaba:framework/players/witchprog/ultra_check/goto_single_start

#ultra check -role 4


#zdy
execute if score manosaba:data Gaming matches 1 run schedule function manosaba:framework/players/witchprog/witchprog_check 30s