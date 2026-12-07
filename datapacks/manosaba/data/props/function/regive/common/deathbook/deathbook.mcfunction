execute store result storage manosaba:deathbook num int 1 run scoreboard players get @s Book
scoreboard players set @s Book 0
execute unless function props:regive/common/deathbook/clear_deathbook run return fail
function props:regive/common/deathbook/book_kill with storage manosaba:deathbook
