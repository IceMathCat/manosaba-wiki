#蠕变箭
execute at @s run particle item{item:{id:creeper_spawn_egg}} ~ ~ ~ 0.1 0.1 0.1 0.1 4 normal
execute if entity @s[nbt={inGround:1b}] at @s run summon creeper ~ ~ ~ {Tags:["g3_creeper"],Fuse:600,ExplosionRadius:5,ignited:1b,Invulnerable:1b,PersistenceRequired:1b,powered:0b,NoGravity:1b}
execute if entity @s[nbt={inGround:1b}] at @s run playsound minecraft:entity.creeper.hurt block @a ~ ~ ~ 4 0
execute if entity @s[nbt={inGround:1b}] run kill @s