execute if entity @s[tag=ignited] run particle minecraft:explosion_emitter ~ ~1 ~ 0 0 0 0.1 1 force
execute if entity @s[tag=ignited] run particle minecraft:flame ~ ~ ~ 1 1 1 0.2 100 normal
execute if entity @s[tag=ignited] run summon minecraft:creeper ~ ~1 ~ {ExplosionRadius:2,Fuse:0,attributes:[{id:scale,base:0.0625f}]}
execute if entity @s[tag=ignited] as @a[distance=0..3,scores={dead=0,ready=1}] run damage @s 6 in_fire
execute if entity @s[tag=ignited] run kill @s