
#txt
tellraw @s [{text:"*  "},{text:"你的求生的意志最终还是战胜了内心中泉涌的负面情绪，你决定更加努力的逃出这里！",color:green,italic:true}]

#sound
playsound manosaba:notice

#str regen
scoreboard players remove @s dwitchProg 30

##stat reset
scoreboard players set @s isUltraTesting 0
scoreboard players set @s singleT 0