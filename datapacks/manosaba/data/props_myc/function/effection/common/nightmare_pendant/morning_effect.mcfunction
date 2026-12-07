effect give @s slowness 36 3
effect give @s weakness 66 2
effect give @s blindness 10 0
effect give @s darkness 10 0

#witchProg
scoreboard players add @s dwitchProg 15

#sound
playsound entity.item.pickup ambient @s ~ ~ ~ 1 0.7

#text
tellraw @s [{text:"*  "},{text:"昨晚做了一个十分可怖的梦，你感到精神恍惚...",color:dark_purple,italic:true}]

#score reset
scoreboard players set @s nightmared 0