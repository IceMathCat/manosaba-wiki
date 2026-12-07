
tellraw @s {text:"\n<-仪礼剑已解锁->\n",color:dark_red,bold:true}
scoreboard players set @s cereUnlock 1
function props_myc:regive/unique/ceremonial/ceremonial_regive
effect clear @a resistance