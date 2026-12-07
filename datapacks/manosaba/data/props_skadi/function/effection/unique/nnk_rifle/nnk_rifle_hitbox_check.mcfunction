execute if score @s player_scale matches 1150..1250 positioned ~-0.5 ~-0.5 ~-0.5 if entity @e[type=armor_stand,tag=nnk_rifle_bullet,dx=0,dy=1.8,dz=0] run function props_skadi:effection/unique/nnk_rifle/nnk_rifle_bullet_damage
execute if score @s player_scale matches 1251..1350 positioned ~-0.5 ~-0.5 ~-0.5 if entity @e[type=armor_stand,tag=nnk_rifle_bullet,dx=0,dy=2.0,dz=0] run function props_skadi:effection/unique/nnk_rifle/nnk_rifle_bullet_damage
execute if score @s player_scale matches 1351..1450 positioned ~-0.5 ~-0.5 ~-0.5 if entity @e[type=armor_stand,tag=nnk_rifle_bullet,dx=0,dy=2.2,dz=0] run function props_skadi:effection/unique/nnk_rifle/nnk_rifle_bullet_damage
execute if score @s player_scale matches 1451..1500 positioned ~-0.5 ~-0.5 ~-0.5 if entity @e[type=armor_stand,tag=nnk_rifle_bullet,dx=0,dy=2.4,dz=0] run function props_skadi:effection/unique/nnk_rifle/nnk_rifle_bullet_damage

#execute if score @s player_scale matches 1150..1250 anchored eyes positioned ^ ^ ^ positioned ~-0.5 ~-0.2 ~-0.5 if entity @e[type=armor_stand,tag=nnk_rifle_bullet,dx=0,dy=0.0,dz=0] run say 2
#execute store result score @s general_probability run function api:hitbox/start {x1:1,x2:1,y1:1,y2:1,z1:1,z2:1,distance:1}
