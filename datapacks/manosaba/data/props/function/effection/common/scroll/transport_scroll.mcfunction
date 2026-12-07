tp -1007.9999 1 -1007.9999
tellraw @s [\
    {text:"\n欢迎✨\n",color:"#7DE5FC",italic:true,bold:true},\
    {text:"又有新的客人了呢……\n",color:"#7DE5FC",italic:true,bold:true},\
    {text:"来陪我玩个游戏吧，嘻嘻✨\n\n",color:"#7DE5FC",italic:true,bold:true},\
    {text:"根据屏幕上的提示按顺序敲打对应颜色的音符\n",color:"gray",italic:true},\
    {text:"完成三轮游戏就可以提前离开\n",color:"gray",italic:true},\
]

scoreboard players set @s ScrollRound 0
function props:effection/common/scroll/round_init


