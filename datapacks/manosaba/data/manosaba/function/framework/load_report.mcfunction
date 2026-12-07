gamerule commandBlockOutput false
gamerule spawnRadius 1
gamerule doImmediateRespawn true

# #重置注册状态
# scoreboard players reset * isRegis

tellraw @a [{text:"[",color:gold},{text:" manosaba ",color:light_purple},{text:"] ",color:gold},{text:"datapack has been loading successfully!",color:green}]
execute as @a at @s run playsound minecraft:entity.experience_orb.pickup ambient @s ~ ~ ~ 0.5 1.1