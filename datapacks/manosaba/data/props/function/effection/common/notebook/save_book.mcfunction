data modify entity @s PickupDelay set value 32767
data modify entity @s Age set value -32768
data modify entity @s NoGravity set value true
data modify entity @s Glowing set value true
execute store result storage props:bookmotion size double 0.001 run random value 75..125
execute store result storage props:bookmotion pitch double 0.01 run random value 50..150
function props:effection/common/notebook/give_motion with storage props:bookmotion

tag @s add notebook
scoreboard players set #manosaba:data BookCount 0
execute as @e[type=item,tag=savingbook] run scoreboard players add #manosaba:data BookCount 1
execute if score #manosaba:data BookCount matches 25 as @n[type=item,tag=savingbook,sort=random] at @s \
run function props:effection/common/notebook/delete_book
tag @s remove notebook
playsound minecraft:block.beacon.activate master @a ~ ~ ~ 2

scoreboard players add #manosaba:data BookSaveCount 1
execute store result storage manoasba:bookcount num int 1 run scoreboard players get #manosaba:data BookSaveCount
function props:effection/common/notebook/booksaving with storage manoasba:bookcount

tag @s add savingbook