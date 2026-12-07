##特殊死亡


##窒息死
#inwall
execute unless score @s beHurtT matches 1.. if score @s inwall_stat matches 1.. run return run data modify storage player:dead msg append value {text:"  讲了个冷笑话致使空气凝固，无法呼吸，真可惜...",color:yellow,color:yellow}
#drown
execute unless score @s beHurtT matches 1.. if score @s drown_stat matches 1.. run return run data modify storage player:dead msg append value {text:"  试图挑战无氧潜水的吉尼斯世界纪录，但失败了，真可惜...",color:yellow}
##常规死
#burn
execute unless score @s beHurtT matches 1.. if score @s burn_stat matches 1.. run return run data modify storage player:dead msg append value {text:"  猛然意识到了自己是可燃物，真可惜...",color:yellow}
#explode
execute unless score @s beHurtT matches 1.. if score @s explode_stat matches 1.. run return run data modify storage player:dead msg append value {text:"  不幸在爆破中变得青一块紫一块的，真可惜...",color:yellow}
#fall
execute unless score @s beHurtT matches 1.. if score @s fall_stat matches 1.. run return run data modify storage player:dead msg append value {text:"  为了证明自由落体而献身科学，真可惜...",color:yellow}
#freeze
execute unless score @s beHurtT matches 1.. if score @s freeze_stat matches 1.. run return run data modify storage player:dead msg append value {text:"  因全身气候变冷被迫进行了永久冬眠，真可惜...",color:yellow}
#projectile
execute unless score @s beHurtT matches 1.. if score @s projectile_stat matches 1.. run return run data modify storage player:dead msg append value {text:"  与弹射物进行了失败的动量交换，真可惜...",color:yellow}
#shock
execute unless score @s beHurtT matches 1.. if score @s shock_stat matches 1.. run return run data modify storage player:dead msg append value {text:"  不幸成为了阻值为2.5kΩ的移动接地电阻，真可惜...",color:yellow}
#player
execute unless score @s beHurtT matches 100 run return run data modify storage player:dead msg append value {text:"  不幸成为了新一次案件的被害什么的，真可惜...",color:yellow}
#bleed
execute unless score @s beHurtT matches 1.. if score @s bleed_stat matches 1.. run return run data modify storage player:dead msg append value {text:"  显然并不是盛装血液的莫比乌斯带管，真可惜...",color:yellow}
#other
execute unless score @s beHurtT matches 1.. run data modify storage player:dead msg append value {text:"  因未知原因长辞于世，真可惜...",color:yellow}