
advancement revoke @s only magic:ask/magic_a

data remove storage magic:data ask
execute store result storage magic:data ask.magicsort int 1.0 run scoreboard players get @s MagicSort

function magic:api/ask/magic_a/info_cast with storage magic:data ask