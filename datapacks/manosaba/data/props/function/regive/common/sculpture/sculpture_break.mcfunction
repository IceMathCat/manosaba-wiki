playsound minecraft:block.anvil.land master @s
scoreboard players add @s dwitchProg 30
execute if entity @a[scores={ready=1,dead=1},tag=newdead] run return run tellraw @s [\
    {selector:"@r[scores={ready=1,dead=1},tag=newdead]",color:gray,bold:true,italic:true},\
    {text:" 死了……",color:dark_red,italic:true,bold:true}\
]
tellraw @s {text:"还没有人死亡，暂时……",color:dark_red,italic:true,bold:true}
