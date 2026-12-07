
#预备魔女伤害抑制
execute as @a[scores={ready=1,dead=0,role=1}] run attribute @s attack_damage modifier add manosaba:role1 -0.25 add_multiplied_total

#分配魔法种类 -MagicSort
execute run function manosaba:game/operation/magic/magic_assign
#魔女阵营内消息
execute run tellraw @a[scores={ready=1,dead=0,role=2..3}] [{text:"* ",color:white,italic:false},{text:" 你属于魔女阵营...\n",color:red,italic:true},{text:"[",color:white,italic:false},{text:"魔女",color:"#FFD2E9",italic:false},{text:"]  ",color:white,italic:false},{selector:"@a[scores={ready=1,dead=0,role=3}]",color:red,italic:false}]
execute run tellraw @a[scores={ready=1,dead=0,role=2..3}] [{text:"[",color:white,italic:false},{text:"共犯",color:"#EE9650",italic:false},{text:"]  ",color:white,italic:false},{selector:"@a[scores={ready=1,dead=0,role=2}]",color:red,italic:false}]
#魔女消息
execute run tellraw @a[scores={ready=1,dead=0,role=3}] [{text:"* ",color:white,italic:false},{text:"\n 你的仪礼剑将在第二个任务结束后解禁，届时激活道具会出现在你的第五快捷栏！\n\n",color:dark_red,italic:true}]