#text
tellraw @a[scores={ready=1,dead=0,num=1..2}] [{text:"* ",color:white,italic:false},{text:" 你住在 ",color:red,italic:true},{text:" 1 ",color:yellow,italic:true},{text:" 号牢房，记牢了。如果回错牢房的话...",color:red,italic:true}]

tellraw @a[scores={ready=1,dead=0,num=3..4}] [{text:"* ",color:white,italic:false},{text:" 你住在 ",color:red,italic:true},{text:" 2 ",color:yellow,italic:true},{text:" 号牢房，记牢了。如果回错牢房的话...",color:red,italic:true}]

tellraw @a[scores={ready=1,dead=0,num=5..6}] [{text:"* ",color:white,italic:false},{text:" 你住在 ",color:red,italic:true},{text:" 3 ",color:yellow,italic:true},{text:" 号牢房，记牢了。如果回错牢房的话...",color:red,italic:true}]

tellraw @a[scores={ready=1,dead=0,num=7..8}] [{text:"* ",color:white,italic:false},{text:" 你住在 ",color:red,italic:true},{text:" 4 ",color:yellow,italic:true},{text:" 号牢房，记牢了。如果回错牢房的话...",color:red,italic:true}]

tellraw @a[scores={ready=1,dead=0,num=9..10}] [{text:"* ",color:white,italic:false},{text:" 你住在 ",color:red,italic:true},{text:" 5 ",color:yellow,italic:true},{text:" 号牢房，记牢了。如果回错牢房的话...",color:red,italic:true}]

tellraw @a[scores={ready=1,dead=0,num=11..12}] [{text:"* ",color:white,italic:false},{text:" 你住在 ",color:red,italic:true},{text:" 6 ",color:yellow,italic:true},{text:" 号牢房，记牢了。如果回错牢房的话...",color:red,italic:true}]

tellraw @a[scores={ready=1,dead=0,num=13..14}] [{text:"* ",color:white,italic:false},{text:" 你住在 ",color:red,italic:true},{text:" 7 ",color:yellow,italic:true},{text:" 号牢房，记牢了。如果回错牢房的话...",color:red,italic:true}]

tellraw @a[scores={ready=1,dead=0,num=15..16}] [{text:"* ",color:white,italic:false},{text:" 你住在 ",color:red,italic:true},{text:" 8 ",color:yellow,italic:true},{text:" 号牢房，记牢了。如果回错牢房的话...",color:red,italic:true}]

tellraw @a[scores={ready=1,dead=0,num=17..18}] [{text:"* ",color:white,italic:false},{text:" 你住在 ",color:red,italic:true},{text:" 9 ",color:yellow,italic:true},{text:" 号牢房，记牢了。如果回错牢房的话...",color:red,italic:true}]

tellraw @a[scores={ready=1,dead=0,num=19..20}] [{text:"* ",color:white,italic:false},{text:" 你住在 ",color:red,italic:true},{text:" 10 ",color:yellow,italic:true},{text:" 号牢房，记牢了。如果回错牢房的话...",color:red,italic:true}]

#sound
execute as @a at @s run playsound entity.item.pickup ambient @s ~ ~ ~ 1 0.75
