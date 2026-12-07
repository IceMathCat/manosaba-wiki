execute as @s[scores={witchProg=0..99}] run title @s actionbar [{text:"通常术 ",color:gold,bold:true,italic:false},{text:"[",color:yellow,bold:true,italic:false},{text:"11",color:white,bold:true,italic:false,obfuscated:true},{text:"]",color:yellow,bold:true,italic:false},{text:"    "},{text:"解放术 ",color:red,bold:true,italic:false},{text:"[",color:yellow,bold:true,italic:false},{text:"11",color:white,bold:true,italic:false,obfuscated:true},{text:"]",color:yellow,bold:true,italic:false},{text:"    "},{text:"魔力值 ",color:aqua,bold:true,italic:false},{text:"< ",color:yellow,bold:true,italic:false},{text:"11",color:aqua,bold:true,italic:false,obfuscated:true},{text:" >",color:yellow,bold:true,italic:false},{text:"    "},{text:"意志力 ",color:"#B56DEC",bold:true,italic:false},{text:"< ",color:yellow,bold:true,italic:false},{text:"⬇ ",color:red,bold:false,italic:false},{text:" >",color:yellow,bold:true,italic:false}]

#talent
execute if score @s TalentSort matches 6 if score @s dwitchProg matches 1.. run return run function talent:effection/6_ability_insensitive/dwitchprog_set

#before case 1 limit
execute if score manosaba:data case matches 0 if entity @s[scores={witchProg=20..,dwitchProg=1..}] unless entity @s[scores={TalentSort=15}] run scoreboard players remove @s dwitchProg 1
execute if score manosaba:data case matches 0 if entity @s[scores={witchProg=20..,dwitchProg=1..}] unless entity @s[scores={TalentSort=15}] run return run title @s actionbar [{text:"通常术 ",color:gold,bold:true,italic:false},{text:"[",color:yellow,bold:true,italic:false},{text:"11",color:white,bold:true,italic:false,obfuscated:true},{text:"]",color:yellow,bold:true,italic:false},{text:"    "},{text:"解放术 ",color:red,bold:true,italic:false},{text:"[",color:yellow,bold:true,italic:false},{text:"11",color:white,bold:true,italic:false,obfuscated:true},{text:"]",color:yellow,bold:true,italic:false},{text:"    "},{text:"魔力值 ",color:aqua,bold:true,italic:false},{text:"< ",color:yellow,bold:true,italic:false},{text:"11",color:aqua,bold:true,italic:false,obfuscated:true},{text:" >",color:yellow,bold:true,italic:false},{text:"    "},{text:"意志力 ",color:"#B56DEC",bold:true,italic:false},{text:"< ",color:yellow,bold:true,italic:false},{text:"🔒 ",color:white,bold:false,italic:false},{text:" >",color:yellow,bold:true,italic:false}]

#before case 2 limit
execute if score manosaba:data case matches 1 if entity @s[scores={witchProg=60..,dwitchProg=1..}] unless entity @s[scores={TalentSort=15}] run scoreboard players remove @s dwitchProg 1
execute if score manosaba:data case matches 1 if entity @s[scores={witchProg=60..,dwitchProg=1..}] unless entity @s[scores={TalentSort=15}] run return run title @s actionbar [{text:"通常术 ",color:gold,bold:true,italic:false},{text:"[",color:yellow,bold:true,italic:false},{text:"11",color:white,bold:true,italic:false,obfuscated:true},{text:"]",color:yellow,bold:true,italic:false},{text:"    "},{text:"解放术 ",color:red,bold:true,italic:false},{text:"[",color:yellow,bold:true,italic:false},{text:"11",color:white,bold:true,italic:false,obfuscated:true},{text:"]",color:yellow,bold:true,italic:false},{text:"    "},{text:"魔力值 ",color:aqua,bold:true,italic:false},{text:"< ",color:yellow,bold:true,italic:false},{text:"11",color:aqua,bold:true,italic:false,obfuscated:true},{text:" >",color:yellow,bold:true,italic:false},{text:"    "},{text:"意志力 ",color:"#B56DEC",bold:true,italic:false},{text:"< ",color:yellow,bold:true,italic:false},{text:"🔒 ",color:white,bold:false,italic:false},{text:" >",color:yellow,bold:true,italic:false}]

##common --
scoreboard players remove @s dwitchProg 1

#calc
execute if score @s dwitchProgMulti matches 1 run scoreboard players add @s witchProg 1
execute if score @s dwitchProgMulti matches 2 run scoreboard players add @s witchProg 2
execute if score @s dwitchProgMulti matches 3 run scoreboard players add @s witchProg 3

#debuff
effect give @s nausea 6 0 true
#check
execute if entity @s[scores={witchProg=101..}] run scoreboard players set @s witchProg 100
execute if entity @s[scores={witchProg=100,dwitchProg=1..}] run scoreboard players set @s dwitchProg 0