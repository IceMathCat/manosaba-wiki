execute as @a[scores={ready=1,dead=0}] if score @s InfiniteBookSpecialEffect matches 30.. store result storage props_skadi:infinite_book_special_effect formula int 1 run random value 1..50
execute as @a[scores={ready=1,dead=0}] if score @s InfiniteBookSpecialEffect matches 30.. run function props_skadi:effection/common/infinite_book/overwhelm/formula_macro with storage props_skadi:infinite_book_special_effect
execute as @a[scores={ready=1,dead=0}] if score @s InfiniteBookSpecialEffect matches 30.. at @s run playsound minecraft:item.trident.thunder player @s ~ ~ ~ 1 1

execute as @a[scores={ready=1,dead=0}] if score @s InfiniteBookSpecialEffect matches 29 run title @s title "我已全知"
execute as @a[scores={ready=1,dead=0}] if score @s InfiniteBookSpecialEffect matches 29 run title @s subtitle "我已全知"
execute as @a[scores={ready=1,dead=0}] if score @s InfiniteBookSpecialEffect matches 29 run tellraw @s "我已全知"

execute as @a[scores={ready=1,dead=0}] if score @s InfiniteBookSpecialEffect matches 2..15 run title @s title "一切一切一切一切一切一切一切一切一切一切一切一切一切一切一切一切一切一切一切一切一切一切一切一切一切一切一切一切一切一切一切一切一切一切一切一切一切一切一切一切一切一切一切一切一切一切一切一切一切一切一切一切一切一切一切一切一切一切"
execute as @a[scores={ready=1,dead=0}] if score @s InfiniteBookSpecialEffect matches 2..15 run title @s subtitle "全知全知全知全知全知全知全知全知全知全知全知全知全知全知全知全知全知全知全知全知全知全知全知全知全知全知全知全知全知全知全知全知全知全知全知全知全知全知全知全知全知全知全知全知全知全知全知全知全知全知全知全知全知全知全知全知全知全知全知全知全知全知全知全知全知"
execute as @a[scores={ready=1,dead=0}] if score @s InfiniteBookSpecialEffect matches 2..15 run tellraw @s "知晓一切知晓一切知晓一切知晓一切知晓一切知晓一切知晓一切知晓一切知晓一切知晓一切知晓一切知晓一切知晓一切知晓一切知晓一切知晓一切知晓一切知晓一切知晓一切知晓一切知晓一切知晓一切知晓一切知晓一切知晓一切知晓一切知晓一切知晓一切知晓一切知晓一切知晓一切知晓一切知晓一切知晓一切知晓一切知晓一切知晓一切知晓一切知晓一切知晓一切知晓一切知晓一切知晓一切知晓一切知晓一切知晓一切知晓一切知晓一切知晓一切知晓一切知晓一切知晓一切知晓一切知晓一切知晓一切知晓一切知晓一切知晓一切知晓一切知晓一切知晓一切知晓一切知晓一切知晓一切知晓一切知晓一切知晓一切知晓一切知晓一切知晓一切知晓一切知晓一切知晓一切知晓一切知晓一切知晓一切知晓一切知晓一切知晓一切知晓一切知晓一切知晓一切知晓一切知晓一切知晓一切知晓一切知晓一切"


execute as @a[scores={ready=1,dead=0}] if score @s InfiniteBookSpecialEffect matches 1 run give @s netherite_sword[custom_name=[{"text":"S=k lnΩ","bold":true,"italic":false,"color":"black"}],lore=["",[{"text":"...","color":"white"}]],attribute_modifiers=[{type:attack_damage,amount:1.380649,slot:mainhand,operation:add_value,id:"1777726234941"},{type:attack_speed,amount:6.626070,slot:mainhand,operation:add_value,id:"1777726234942"},{type:entity_interaction_range,amount:2.997925,slot:mainhand,operation:add_value,id:"1777726234943"}],max_damage=12,item_model="manosaba:entropy"]

execute as @a[scores={ready=1,dead=0}] if score @s InfiniteBookSpecialEffect matches 1.. run scoreboard players remove @s InfiniteBookSpecialEffect 1