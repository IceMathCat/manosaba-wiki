execute as @s[scores={witchProg=1..100}] run title @s actionbar [{text:"通常术 ",color:gold,bold:true,italic:false},{text:"[",color:yellow,bold:true,italic:false},{text:"11",color:white,bold:true,italic:false,obfuscated:true},{text:"]",color:yellow,bold:true,italic:false},{text:"    "},{text:"解放术 ",color:red,bold:true,italic:false},{text:"[",color:yellow,bold:true,italic:false},{text:"11",color:white,bold:true,italic:false,obfuscated:true},{text:"]",color:yellow,bold:true,italic:false},{text:"    "},{text:"魔力值 ",color:aqua,bold:true,italic:false},{text:"< ",color:yellow,bold:true,italic:false},{text:"11",color:aqua,bold:true,italic:false,obfuscated:true},{text:" >",color:yellow,bold:true,italic:false},{text:"    "},{text:"意志力 ",color:"#B56DEC",bold:true,italic:false},{text:"< ",color:yellow,bold:true,italic:false},{text:"⬆ ",color:green,bold:false,italic:false},{text:" >",color:yellow,bold:true,italic:false}]

#calc
scoreboard players remove @s witchProg 1
scoreboard players add @s dwitchProg 1
#check
execute if entity @s[scores={witchProg=..-1}] run scoreboard players set @s witchProg 0
execute if entity @s[scores={witchProg=0,dwitchProg=..-1}] run scoreboard players set @s dwitchProg 0