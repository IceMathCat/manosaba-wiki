advancement revoke @s only props_tiroaw:fire
effect give @s minecraft:resistance 1 6 true
execute unless block ~ ~3 ~ air run summon small_fireball ~ ~-0.2 ~ {LeftOwner:true,Motion:[0.0,1,0.0]}
execute unless block ~ ~3 ~ air run summon small_fireball ~ ~2.7 ~ {LeftOwner:true,Motion:[0.0,-1,0.0]}
execute if block ~ ~3 ~ air run summon small_fireball ~ ~3.7 ~ {LeftOwner:true,Motion:[0.0,-3,0.0]}