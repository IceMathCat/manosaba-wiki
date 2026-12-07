##接收参数 (CustomName)--尸体号数



##title
#execute at @s run data modify storage clue:common lore append value [{text:"💡",color:yellow,bold:true},{text:"-->",color:dark_purple,bold:true},{text:">",color:gray,bold:true},{text:">",color:dark_purple,bold:true},{text:">",color:gray,bold:true},{text:">",color:dark_purple,bold:true},{text:"尸体状况",color:"#731717",bold:true},{text:"<",color:dark_purple,bold:true},{text:"<",color:gray,bold:true},{text:"<",color:dark_purple,bold:true},{text:"<",color:gray,bold:true},{text:"<--",color:dark_purple,bold:true},{text:"💡",color:yellow,bold:true}]

$data modify storage clue:common name set from storage game:player.$(CustomName) name

data modify storage clue:common lore set value []

#死亡时间
execute store result score @s general_compute run time query gametime
scoreboard players operation @s general_compute -= @s dead_time
execute if score @s general_compute matches 1..600 at @s run data modify storage clue:common lore append value [{text:"死亡时间",color:gray,bold:true},{text:"初步判断为",color:white},{text:"刚刚",color:dark_purple,bold:true}]
execute if score @s general_compute matches 601..3000 at @s run data modify storage clue:common lore append value [{text:"死亡时间",color:gray,bold:true},{text:"初步判断为",color:white},{text:"一个任务内",color:red,bold:true}]
execute if score @s general_compute matches 3001..13200 at @s run data modify storage clue:common lore append value [{text:"死亡时间",color:gray,bold:true},{text:"初步判断为",color:white},{text:"一天以内",color:gold,bold:true}]
execute if score @s general_compute matches 13201..26400 at @s run data modify storage clue:common lore append value [{text:"死亡时间",color:gray,bold:true},{text:"初步判断为",color:white},{text:"一天前",color:yellow,bold:true}]
execute if score @s general_compute matches 26401.. at @s run data modify storage clue:common lore append value [{text:"死亡时间",color:gray,bold:true},{text:"初步判断为",color:white},{text:"数天前",color:gray,bold:true}]

##伤害映射
#fall
execute if entity @s[scores={fall_damage=1..2}] at @s run data modify storage clue:common lore append value [{text:"难以辨认的微小损伤",color:gold}]
execute if entity @s[scores={fall_damage=3..7}] at @s run data modify storage clue:common lore append value [{text:"足部有轻度机械性损伤，踝关节轻微肿大...",color:gray}]
execute if entity @s[scores={fall_damage=8..12}] at @s run data modify storage clue:common lore append value [{text:"足部中度机械性损伤，肿大严重，有疑似骨折迹象...",color:red}]
execute if entity @s[scores={fall_damage=13..}] at @s run data modify storage clue:common lore append value [{text:"足部严重机械性损伤，开放性骨折...",color:dark_red}]
#explode
execute if entity @s[scores={explode_damage=1..3}] at @s run data modify storage clue:common lore append value [{text:"难以辨认的微小损伤",color:gold}]
execute if entity @s[scores={explode_damage=4..11}] at @s run data modify storage clue:common lore append value [{text:"无明显开放性创口，耳道出血，似乎存在鼓膜受损...",color:red}]
execute if entity @s[scores={explode_damage=12..}] at @s run data modify storage clue:common lore append value [{text:"无明显开放性创口，全身多处骨折，胸廓腹部按压感松浮...",color:dark_red}]
#shock
execute if entity @s[scores={shock_damage=1..3}] at @s run data modify storage clue:common lore append value [{text:"局部有轻微点状灼伤痕迹，可见疑似电流入口伤部...",color:gray}]
execute if entity @s[scores={shock_damage=4..11}] at @s run data modify storage clue:common lore append value [{text:"体表可见焦黄色坚硬电击入口、右足背焦黑样电击出口，周围伴轻度皮肤改变...",color:red}]
execute if entity @s[scores={shock_damage=12..}] at @s run data modify storage clue:common lore append value [{text:"于体表可见明确电击入口及出口创面，明显灼伤痕迹...",color:dark_red}]
#burn
execute if entity @s[scores={burn_damage=1..4}] at @s run data modify storage clue:common lore append value [{text:"难以辨认的微小损伤",color:gold}]
execute if entity @s[scores={burn_damage=5..8}] at @s run data modify storage clue:common lore append value [{text:"可见体表局部有灼伤痕迹，散在浅表小水疱，无皮肤破溃...",color:gray}]
execute if entity @s[scores={burn_damage=9..14}] at @s run data modify storage clue:common lore append value [{text:"散在大小不等水疱，部分水疱破裂伴少量渗液，创面边界较清晰...",color:red}]
execute if entity @s[scores={burn_damage=15..}] at @s run data modify storage clue:common lore append value [{text:"大面积重度灼伤，创面呈焦黑、皮革样改变，伴广泛皮肤破溃、焦痂形成，皮下组织坏死兼见水肿...",color:dark_red}]
#freeze
execute if entity @s[scores={freeze_damage=1..4}] at @s run data modify storage clue:common lore append value [{text:"难以辨认的微小损伤",color:gold}]
execute if entity @s[scores={freeze_damage=5..8}] at @s run data modify storage clue:common lore append value [{text:"可见体表皮肤出现局限性红斑，色泽呈淡红或紫红，无水疱、无组织坏死，表皮结构完整，初步怀疑冻伤...",color:gray}]
execute if entity @s[scores={freeze_damage=9..14}] at @s run data modify storage clue:common lore append value [{text:"可见体表皮肤有大小不等的水疱，疱液清亮透明，水疱周围皮肤红肿，基底呈暗红色，有中等程度的冻伤迹象...",color:red}]
execute if entity @s[scores={freeze_damage=15..}] at @s run data modify storage clue:common lore append value [{text:"可见皮肤全层及皮下组织坏死，颜色呈暗紫色、紫黑色或炭黑色，皮肤干燥皱缩，与周围健康组织界限清晰，存在严重冻伤的迹象...",color:dark_red}]
#drown
execute if entity @s[scores={drown_damage=1..2}] at @s run data modify storage clue:common lore append value [{text:"难以辨认的微小损伤",color:gold}]
execute if entity @s[scores={drown_damage=3..8}] at @s run data modify storage clue:common lore append value [{text:"口鼻可见白色细小泡沫，指趾端发绀，指甲床呈青紫色...",color:gray}]
execute if entity @s[scores={drown_damage=9..14}] at @s run data modify storage clue:common lore append value [{text:"皮肤苍白湿冷，起皱变软，眼结膜有点状或片状出血...",color:red}]
execute if entity @s[scores={drown_damage=15..}] at @s run data modify storage clue:common lore append value [{text:"皮肤呈浸渍发白、肿胀脱落，四肢关节僵硬，尸表湿润且发黏...",color:dark_red}]
#inwall
execute if entity @s[scores={inwall_damage=1..2}] at @s run data modify storage clue:common lore append value [{text:"难以辨认的微小损伤",color:gold}]
execute if entity @s[scores={inwall_damage=3..8}] at @s run data modify storage clue:common lore append value [{text:"面部皮肤轻度肿胀，肤色偏暗，眼结膜可见少量点状出血...",color:gray}]
execute if entity @s[scores={inwall_damage=9..14}] at @s run data modify storage clue:common lore append value [{text:"面部显著肿胀发绀，脸色黯沉，眼结膜见点状出血...",color:red}]
execute if entity @s[scores={inwall_damage=15..}] at @s run data modify storage clue:common lore append value [{text:"尸表遍布瘀点性出血，舌骨区皮肤青紫肿胀，体表可见窒息挣扎痕迹...",color:dark_red}]

##player
#base
execute if entity @s[scores={player_damage=1..4}] at @s run data modify storage clue:common lore append value [{text:"体表有轻微的人为伤害痕迹，伤处少、分布集中，损伤程度较轻:",color:gray}]
execute if entity @s[scores={player_damage=5..10}] at @s run data modify storage clue:common lore append value [{text:"体表有中程度的人为伤害痕迹，伤处较少、分布较为集中，损伤程度中等:",color:red}]
execute if entity @s[scores={player_damage=11..}] at @s run data modify storage clue:common lore append value [{text:"体表有十分明显的严重人为伤害痕迹:",color:dark_red}]
#detail-sharp
execute if entity @s[scores={sharpC=1}] at @s run data modify storage clue:common lore append value [{text:"◆》体表有一处明显的利器伤害痕迹...",color:yellow}]
execute if entity @s[scores={sharpC=2..3}] at @s run data modify storage clue:common lore append value [{text:"◆》体表有三两处明显的利器伤害痕迹...",color:gold}]
execute if entity @s[scores={sharpC=4..}] at @s run data modify storage clue:common lore append value [{text:"◆》体表有多处的明显利器伤害痕迹...",color:red}]
#detail-blunt
execute if entity @s[scores={bluntC=1}] at @s run data modify storage clue:common lore append value [{text:"◆》体表有一处明显的钝器伤害痕迹...",color:yellow}]
execute if entity @s[scores={bluntC=2..3}] at @s run data modify storage clue:common lore append value [{text:"◆》体表有三两处明显的钝器伤害痕迹...",color:gold}]
execute if entity @s[scores={bluntC=4..}] at @s run data modify storage clue:common lore append value [{text:"◆》体表有多处的明显钝器伤害痕迹...",color:red}]

#projectile
execute if entity @s[scores={projectile_damage=1..4}] at @s run data modify storage clue:common lore append value [{text:"体表有轻微的弹射物伤害痕迹，受击伤处深度浅，损伤程度较轻...",color:gray}]
execute if entity @s[scores={projectile_damage=5..10}] at @s run data modify storage clue:common lore append value [{text:"体表有中程度的弹射物伤害痕迹，受击伤处深度中等，损伤程度中等...",color:red}]
execute if entity @s[scores={projectile_damage=11..}] at @s run data modify storage clue:common lore append value [{text:"体表有十分明显的严重弹射物伤害痕迹，伤处深度深/贯穿...",color:dark_red}]
#bleed
execute if entity @s[scores={bleed_damage=1..15}] at @s run data modify storage clue:common lore append value [{text:"难以辨认的微小损伤",color:gold}]
execute if entity @s[scores={bleed_damage=16..24}] at @s run data modify storage clue:common lore append value [{text:"皮肤黏膜苍白，口唇、指甲床轻度发淡，体表无明显塌陷...",color:gray}]
execute if entity @s[scores={bleed_damage=25..32}] at @s run data modify storage clue:common lore append value [{text:"皮肤显著苍白，眼结膜苍白，面部及肢体皮肤干瘪...",color:red}]
execute if entity @s[scores={bleed_damage=33..}] at @s run data modify storage clue:common lore append value [{text:"全身皮肤极度苍白、干燥皱缩，眼球塌陷...",color:dark_red}]
#other
execute if entity @s[scores={other_damage=1..}] at @s run data modify storage clue:common lore append value [{text:"貌似存在无法直接确认的受伤因素...",color:dark_purple}]

##调用外部特殊尸检

execute at @s run function clues:api/common/lore_append with storage clue:common
execute at @s run function clues:api/autopsy_report with storage clue:common