#guide kill
execute if score manosaba:data day matches 1 run kill @e[type=text_display,tag=firstDayGuide]

scoreboard players set manosaba:data nightT 12

function manosaba:game/daily/night_progress