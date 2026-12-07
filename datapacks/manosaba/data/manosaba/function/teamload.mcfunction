
#断线玩家
    team remove Disconnect
    team add Disconnect
    team modify Disconnect prefix [{text:"[",color:gray},{text:"📶",color:dark_gray},{text:"]",color:gray}]
    team modify Disconnect color dark_red
    team modify Disconnect seeFriendlyInvisibles false
#教程中玩家
    team remove tutorial1
    team add tutorial1
    team modify tutorial1 prefix [{text:"[",color:gray},{text:"教程-1",color:gold},{text:"]",color:gray}]
    team modify tutorial1 color light_purple
#未确认死亡玩家
    team remove DeadUnkown
    team add DeadUnkown
    team modify DeadUnkown color yellow
#已死亡玩家
    team remove Dead
    team add Dead
    team modify Dead prefix [{text:"[",color:gray},{text:"☠",color:red},{text:"]",color:gray}]
    team modify Dead color dark_red
    team modify Dead seeFriendlyInvisibles false
#线索
    team remove Clue
    team add Clue
    team modify Clue nametagVisibility never
    team modify Clue color yellow
#未被发现尸体
    team remove Corpse
    team add Corpse
    team modify Corpse nametagVisibility never
    team modify Corpse color yellow
    team modify Corpse collisionRule never
#被发现尸体
    team remove Corpse_discovered
    team add Corpse_discovered
    team modify Corpse_discovered color red
    team modify Corpse_discovered nametagVisibility never
    team modify Corpse_discovered collisionRule never
#被发现过期尸体
    team remove Corpse_overdate
    team add Corpse_overdate
    team modify Corpse_overdate color dark_purple
    team modify Corpse_overdate nametagVisibility never
    team modify Corpse_overdate collisionRule never
#队伍删除
    team remove num1
    team remove num2
    team remove num3
    team remove num4
    team remove num5
    team remove num6
    team remove num7
    team remove num8
    team remove num9
    team remove num10
    team remove num11
    team remove num12
    team remove num13
    team remove num14
    team remove num15
    team remove num16
    team remove num17
    team remove num18
    team remove num19
    team remove num20
#玩家编号队伍创建
    team add num1
    team add num2
    team add num3
    team add num4
    team add num5
    team add num6
    team add num7
    team add num8
    team add num9
    team add num10
    team add num11
    team add num12
    team add num13
    team add num14
    team add num15
    team add num16
    team add num17
    team add num18
    team add num19
    team add num20
#属性设置
    team modify num1 nametagVisibility never
    team modify num1 friendlyFire true
    team modify num1 collisionRule pushOwnTeam
    team modify num2 nametagVisibility never
    team modify num2 friendlyFire true
    team modify num2 collisionRule pushOwnTeam
    team modify num3 nametagVisibility never
    team modify num3 friendlyFire true
    team modify num3 collisionRule pushOwnTeam
    team modify num4 nametagVisibility never
    team modify num4 friendlyFire true
    team modify num4 collisionRule pushOwnTeam
    team modify num5 nametagVisibility never
    team modify num5 friendlyFire true
    team modify num5 collisionRule pushOwnTeam
    team modify num6 nametagVisibility never
    team modify num6 friendlyFire true
    team modify num6 collisionRule pushOwnTeam
    team modify num7 nametagVisibility never
    team modify num7 friendlyFire true
    team modify num7 collisionRule pushOwnTeam
    team modify num8 nametagVisibility never
    team modify num8 friendlyFire true
    team modify num8 collisionRule pushOwnTeam
    team modify num9 nametagVisibility never
    team modify num9 friendlyFire true
    team modify num9 collisionRule pushOwnTeam
    team modify num10 nametagVisibility never
    team modify num10 friendlyFire true
    team modify num10 collisionRule pushOwnTeam
    team modify num11 nametagVisibility never
    team modify num11 friendlyFire true
    team modify num11 collisionRule pushOwnTeam
    team modify num12 nametagVisibility never
    team modify num12 friendlyFire true
    team modify num12 collisionRule pushOwnTeam
    team modify num13 nametagVisibility never
    team modify num13 friendlyFire true
    team modify num13 collisionRule pushOwnTeam
    team modify num14 nametagVisibility never
    team modify num14 friendlyFire true
    team modify num14 collisionRule pushOwnTeam
    team modify num15 nametagVisibility never
    team modify num15 friendlyFire true
    team modify num15 collisionRule pushOwnTeam
    team modify num16 nametagVisibility never
    team modify num16 friendlyFire true
    team modify num16 collisionRule pushOwnTeam
    team modify num17 nametagVisibility never
    team modify num17 friendlyFire true
    team modify num17 collisionRule pushOwnTeam
    team modify num18 nametagVisibility never
    team modify num18 friendlyFire true
    team modify num18 collisionRule pushOwnTeam
    team modify num19 nametagVisibility never
    team modify num19 friendlyFire true
    team modify num19 collisionRule pushOwnTeam
    team modify num20 nametagVisibility never
    team modify num20 friendlyFire true
    team modify num20 collisionRule pushOwnTeam
#颜色

    team modify num1 color yellow
    team modify num2 color yellow
    team modify num3 color yellow
    team modify num4 color yellow
    team modify num5 color yellow
    team modify num6 color yellow
    team modify num7 color yellow
    team modify num8 color yellow
    team modify num9 color yellow
    team modify num10 color yellow
    team modify num11 color yellow
    team modify num12 color yellow
    team modify num13 color yellow
    team modify num14 color yellow
    team modify num15 color yellow
    team modify num16 color yellow
    team modify num17 color yellow
    team modify num18 color yellow
    team modify num19 color yellow
    team modify num20 color yellow

#序号标志
    team modify num1 prefix [{text:" ① ",color:gold,italic:false,bold:false}]
    team modify num2 prefix [{text:" ② ",color:gold,italic:false,bold:false}]
    team modify num3 prefix [{text:" ③ ",color:gold,italic:false,bold:false}]
    team modify num4 prefix [{text:" ④ ",color:gold,italic:false,bold:false}]
    team modify num5 prefix [{text:" ⑤ ",color:gold,italic:false,bold:false}]
    team modify num6 prefix [{text:" ⑥ ",color:gold,italic:false,bold:false}]
    team modify num7 prefix [{text:" ⑦ ",color:gold,italic:false,bold:false}]
    team modify num8 prefix [{text:" ⑧ ",color:gold,italic:false,bold:false}]
    team modify num9 prefix [{text:" ⑨ ",color:gold,italic:false,bold:false}]
    team modify num10 prefix [{text:" ⑩ ",color:gold,italic:false,bold:false}]
    team modify num11 prefix [{text:" ⑪ ",color:gold,italic:false,bold:false}]
    team modify num12 prefix [{text:" ⑫ ",color:gold,italic:false,bold:false}]
    team modify num13 prefix [{text:" ⑬ ",color:gold,italic:false,bold:false}]
    team modify num14 prefix [{text:" ⑭ ",color:gold,italic:false,bold:false}]
    team modify num15 prefix [{text:" ⑮ ",color:gold,italic:false,bold:false}]
    team modify num16 prefix [{text:" ⑯ ",color:gold,italic:false,bold:false}]
    team modify num17 prefix [{text:" ⑰ ",color:gold,italic:false,bold:false}]
    team modify num18 prefix [{text:" ⑱ ",color:gold,italic:false,bold:false}]
    team modify num19 prefix [{text:" ⑲ ",color:gold,italic:false,bold:false}]
    team modify num20 prefix [{text:" ⑳ ",color:gold,italic:false,bold:false}]

#noclib
team add noclib
team modify noclib collisionRule never
team modify noclib color gold
team modify noclib prefix [{text:"[ ",color:white,bold:true},{text:"调试中",color:red,bold:true},{text:"]",color:white,bold:true},]

# tellraw @s [{text:"想要支持一下我们吗？",color:white,bold:true,italic:false},{text:"\n您的赞助将会用于覆盖地图开发所使用的软硬件成本",color:red,bold:true,italic:false},{text:"\n并且在将来地图正式发布后将会在赞助者名单上注明所有赞助者",color:white,bold:false,italic:false},{text:"\n以及之后会为赞助者设计专属的各类功能（例如专属外观）",color:green,bold:false,italic:false},{text:"\n有意向可以加入社群联系群主咨询！！",color:yellow,bold:false,italic:false},{text:"\n祝游玩愉快！",color:light_purple,bold:true,italic:false},{text:"\n社群ID : 866346020",color:gray,bold:true,italic:false}]
