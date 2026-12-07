#2t延迟给物品
tag @s add InfiniteBookUsed
schedule function props_skadi:effection/common/infinite_book/infinite_book_used_2t 2t

execute store result score @s InfiniteBookRandom run random value 1..200
execute if score @s InfiniteBookRandom matches 2..100 run function props_skadi:effection/common/infinite_book/infinite_book_regular
execute if score @s InfiniteBookRandom matches 1 run function props_skadi:effection/common/infinite_book/infinite_book_special


advancement revoke @s only props_skadi:infinite_book
playsound minecraft:item.book.page_turn player @a ~ ~ ~ 1 1