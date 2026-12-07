scoreboard players set @s ActivatedScrollTimer 2

tellraw @s {"text":"\n尘封已久的画中世界再次面向了世人",bold:true,italic:true,color:"#3EA9C4"}
execute at @s run playsound minecraft:block.enchantment_table.use master @a ~ ~ ~
