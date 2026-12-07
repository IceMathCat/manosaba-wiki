##传入{num}
$bossbar remove koko$(num)
$bossbar add koko$(num) [\
    {text:"附近的",color:"#DC7F61",bold:true},\
    {text:"人数",color:"#404049",bold:true}\
]
$bossbar set koko$(num) players @a[scores={num=$(num)}]
$bossbar set minecraft:koko$(num) max 20
$bossbar set minecraft:koko$(num) style notched_20
$bossbar set minecraft:koko$(num) visible false
