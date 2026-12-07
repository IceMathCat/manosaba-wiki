execute at @s run playsound manosaba:notice ambient @s ~ ~ ~

tellraw @s [{text:"*  "},{text:"身上貌似溅上了血渍，或许可以去浴室",color:red,italic:true},{text:"冲个澡",color:yellow,italic:true},{text:"来洗去身上的血渍...",color:red,italic:true},]

scoreboard players set @s isTipBloody 1
