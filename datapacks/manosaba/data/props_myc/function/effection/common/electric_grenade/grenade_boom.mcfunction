
#particle
particle electric_spark ~ ~0.5 ~ 2.5 2.5 2.5 0.01 628 force
particle flash{color:[1.0,1.0,1.0,0]} ~ ~0.5 ~ 0.1 0.1 0.1 1 1 force
particle dust{color:[0.75,0.87,1.0],scale:4} ~ ~0.5 ~ 2 2 2 1 256 force
particle cloud ~ ~0.5 ~ 0.3 0.3 0.3 0.5 512 force
particle end_rod ~ ~0.5 ~ 0.3 0.3 0.3 0.2 256 force
function props_myc:effection/common/electric_grenade/grenade_boom_cycle

#effect
summon creeper ~ ~ ~ {Invulnerable:true,Fuse:0,ExplosionRadius:4,ignited:true}
execute positioned ~ ~ ~ as @a[distance=4.01..7,scores={ready=1,dead=0}] run function damage:damages/shock_damage/shock_mild
execute positioned ~ ~ ~ as @a[distance=..4,scores={ready=1,dead=0}] run function damage:damages/shock_damage/shock_moderate

#sound
playsound entity.dragon_fireball.explode ambient @a ~ ~ ~ 8 0.8
playsound entity.lightning_bolt.thunder ambient @a ~ ~ ~ 8 2
playsound entity.lightning_bolt.thunder ambient @a ~ ~ ~ 8 0.4
#kill item
kill @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{electric_grenade:1b}}}}]
execute unless entity @s[type=player] run kill @s