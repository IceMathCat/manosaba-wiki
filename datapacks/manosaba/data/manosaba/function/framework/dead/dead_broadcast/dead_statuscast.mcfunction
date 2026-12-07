#bleed
execute as @s[scores={bleed_damage=16..24}] run data modify storage player:dead msg append value {text:" 『休克 I』",color:dark_purple,italic:true,bold:true}
execute as @s[scores={bleed_damage=25..32}] run data modify storage player:dead msg append value {text:" 『休克 II』",color:dark_purple,italic:true,bold:true}
execute as @s[scores={bleed_damage=33..}] run data modify storage player:dead msg append value {text:" 『休克 III』",color:dark_purple,italic:true,bold:true}

#burn
execute as @s[scores={burn_damage=5..8}] run data modify storage player:dead msg append value {text:" 『灼伤 I』",color:gold,italic:true,bold:true}
execute as @s[scores={burn_damage=9..14}] run data modify storage player:dead msg append value {text:" 『灼伤 II』",color:gold,italic:true,bold:true}
execute as @s[scores={burn_damage=15..}] run data modify storage player:dead msg append value {text:" 『灼伤 III』",color:gold,italic:true,bold:true}

#freeze
execute as @s[scores={freeze_damage=5..8}] run data modify storage player:dead msg append value {text:" 『冻伤 I』",color:aqua,italic:true,bold:true}
execute as @s[scores={freeze_damage=9..14}] run data modify storage player:dead msg append value {text:" 『冻伤 II』",color:aqua,italic:true,bold:true}
execute as @s[scores={freeze_damage=15..}] run data modify storage player:dead msg append value {text:" 『冻伤 III』",color:aqua,italic:true,bold:true}

#drown
execute as @s[scores={drown_damage=3..8}] run data modify storage player:dead msg append value {text:" 『溺水 I』",color:blue,italic:true,bold:true}
execute as @s[scores={drown_damage=9..14}] run data modify storage player:dead msg append value {text:" 『溺水 II』",color:blue,italic:true,bold:true}
execute as @s[scores={drown_damage=15..}] run data modify storage player:dead msg append value {text:" 『溺水 III』",color:blue,italic:true,bold:true}

#inwall
execute as @s[scores={inwall_damage=3..8}] run data modify storage player:dead msg append value {text:" 『窒息 I』",color:"#9B000A",italic:true,bold:true}
execute as @s[scores={inwall_damage=9..14}] run data modify storage player:dead msg append value {text:" 『窒息 II』",color:"#9B000A",italic:true,bold:true}
execute as @s[scores={inwall_damage=15..}] run data modify storage player:dead msg append value {text:" 『窒息 III』",color:"#9B000A",italic:true,bold:true}

#fall
execute as @s[scores={fall_damage=3..7}] run data modify storage player:dead msg append value {text:" 『坠伤 I』",color:red,italic:true,bold:true}
execute as @s[scores={fall_damage=8..12}] run data modify storage player:dead msg append value {text:" 『坠伤 II』",color:red,italic:true,bold:true}
execute as @s[scores={fall_damage=13..}] run data modify storage player:dead msg append value {text:" 『坠伤 III』",color:red,italic:true,bold:true}

#explode
execute as @s[scores={explode_damage=1..3}] run data modify storage player:dead msg append value {text:" 『震荡 I』",color:gray,italic:true,bold:true}
execute as @s[scores={explode_damage=4..11}] run data modify storage player:dead msg append value {text:" 『震荡 II』",color:gray,italic:true,bold:true}
execute as @s[scores={explode_damage=12..}] run data modify storage player:dead msg append value {text:" 『震荡 III』",color:gray,italic:true,bold:true}

#shock
execute as @s[scores={shock_damage=1..3}] run data modify storage player:dead msg append value {text:" 『触电 I』",color:yellow,italic:true,bold:true}
execute as @s[scores={shock_damage=4..11}] run data modify storage player:dead msg append value {text:" 『触电 II』",color:yellow,italic:true,bold:true}
execute as @s[scores={shock_damage=12..}] run data modify storage player:dead msg append value {text:" 『触电 III』",color:yellow,italic:true,bold:true}

#player
execute as @s[scores={player_damage=1..}] run data modify storage player:dead msg append value {text:" 『玩家伤害』",color:red,italic:true,bold:true}

#projectile
execute as @s[scores={projectile_damage=1..}] run data modify storage player:dead msg append value {text:" 『弹射物伤害』",color:gold,italic:true,bold:true}
