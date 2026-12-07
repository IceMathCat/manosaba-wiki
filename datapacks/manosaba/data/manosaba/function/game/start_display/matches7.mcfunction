
#天赋检定
execute as @a[scores={ready=1}] run tellraw @s [{text:"*  "},{text:"你的特长是...",color:red,italic:true}]
execute as @a at @s run playsound entity.item.pickup ambient @s ~ ~ ~ 1 0.75