
#失明黑暗
execute run effect give @a[scores={ready=1,dead=0}] blindness 22 0 true
execute run effect give @a[scores={ready=1,dead=0}] darkness 22 0 true
#缓慢
execute run effect give @a[scores={ready=1,dead=0}] slowness 22 2 true
#无敌
execute run effect give @a[scores={ready=1,dead=0}] resistance 339 9 true
#text
execute run tellraw @a[scores={ready=1,dead=0}] [{text:"* ",color:white,italic:false},{text:" 你感到意识模糊...",color:red,italic:true}]
execute as @a at @s run playsound entity.item.pickup ambient @s ~ ~ ~ 1 0.75
#分配号数 -num
execute run function manosaba:game/operation/num_assign