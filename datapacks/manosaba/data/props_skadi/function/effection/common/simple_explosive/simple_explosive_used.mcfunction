playsound minecraft:block.grass.place player @a ~ ~ ~ 1 0
summon minecraft:item_display ~ ~ ~ {Tags:["ignitable","simple_explosive","tempEntity"],billboard: "vertical", brightness: {block: 15, sky: 15}, item: {count: 1, id: "minecraft:tnt_minecart", components:{item_model:"manosaba:simple_explosive"}}}

advancement revoke @s only props_skadi:simple_explosive