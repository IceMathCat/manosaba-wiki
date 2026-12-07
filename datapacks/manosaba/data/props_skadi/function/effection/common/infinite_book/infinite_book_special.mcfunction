tellraw @s [{"text":"*  你翻开书本...","color":"#FFFFFF"}]
effect give @s blindness 10 0 true
tag @s remove InfiniteBookUsed
tag @s add InfiniteBookSpecial
schedule function props_skadi:effection/common/infinite_book/infinite_book_special_20t 20t