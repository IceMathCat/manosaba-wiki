
#未成为魔女玩家 majoProb +1 -最高20
execute as @a[scores={ready=1,majoProb=1..19}] unless entity @s[scores={role=3}] run scoreboard players add @s majoProb 1

#Prob非法值初始化
execute as @a unless entity @s[scores={majoProb=1..20}] run scoreboard players set @s majoProb 1

#成为魔女玩家回归判定
execute as @a[scores={ready=1,role=3}] run function manosaba:framework/players/role/majo/majo_fallback

#魔女阵营解放技解禁
scoreboard players set @a[scores={ready=1,role=2..3}] magic2 1
#魔女witchProg -> 100
scoreboard players set @a[scores={ready=1,role=3}] witchProg 100
#狼刀
tellraw @a[scores={ready=1,role=3}] {text:"\n仪礼剑将在稍后解锁\n\n",color:"red",bold:true}