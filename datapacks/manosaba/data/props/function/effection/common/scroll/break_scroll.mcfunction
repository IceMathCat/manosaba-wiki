#生成线索

forceload remove ~ ~

function clues:api/broken_item/broken_summon {\
    color:"#3EA9C4",\
    name:"损毁的绘卷",\
    item_model:"manosaba:broken_scroll",\
    desc:[{text:"一幅残破的卷轴，已经失去了魔力",color:"#7DE5FC",italic:true,bold:true}]\
}


#从画中世界把玩家和尸体吐出来
tellraw @a[scores={ready=1,dead=0},x=-1024,y=0,z=-1024,dx=31,dz=31,dy=100] [\
    {text:"愉快的时光总是很短暂呢✨",color:"#7DE5FC",italic:true,bold:true}\
]
tp @a[scores={ready=1,dead=0},x=-1024,y=0,z=-1024,dx=31,dz=31,dy=100] ~ ~ ~
tp @e[type=mannequin,x=-1024,y=0,z=-1024,dx=31,dz=31,dy=100] ~ ~ ~

particle minecraft:explosion_emitter ~ ~ ~ 0 0 0 0 0 force @a
playsound minecraft:block.beacon.deactivate master @a ~ ~ ~
kill @s
