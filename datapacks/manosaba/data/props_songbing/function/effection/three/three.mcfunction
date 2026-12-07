effect give @s minecraft:jump_boost 30 2 true
particle enchant ~ ~2 ~ 0.5 0.5 0.5 0.1 200 force
particle enchant ~ ~1 ~ 0.5 0.5 0.5 0.1 200 force
particle wax_on ~ ~2 ~ 0.5 0.5 0.5 0.1 50 force
tag @s add three
playsound item.book.page_turn player @a ~ ~ ~ 1 1.5
advancement revoke @s only props_songbing:three