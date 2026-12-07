# say LEAVE_CLEAR

#物品映射
#1
item replace entity @s container.18 with minecraft:barrier[custom_name=[{text:"遗体物品1",color:"#6E2678"}],custom_data={slotLimit:1b},!max_stack_size,item_model="black_stained_glass_pane"]
#2
item replace entity @s container.19 with minecraft:barrier[custom_name=[{text:"遗体物品2",color:"#6E2678"}],custom_data={slotLimit:1b},!max_stack_size,item_model="black_stained_glass_pane"]
#3
item replace entity @s container.20 with minecraft:barrier[custom_name=[{text:"遗体物品3",color:"#6E2678"}],custom_data={slotLimit:1b},!max_stack_size,item_model="black_stained_glass_pane"]
#4
item replace entity @s container.21 with minecraft:barrier[custom_name=[{text:"遗体物品4",color:"#6E2678"}],custom_data={slotLimit:1b},!max_stack_size,item_model="black_stained_glass_pane"]
#饰品映射
#1 green
item replace entity @s container.22 with minecraft:barrier[custom_name=[{text:"遗体饰品1",color:"#39593B"}],custom_data={slotLimit:1b},!max_stack_size,item_model="black_stained_glass_pane"]
#2 orange
item replace entity @s container.23 with minecraft:barrier[custom_name=[{text:"遗体饰品2",color:"#39593B"}],custom_data={slotLimit:1b},!max_stack_size,item_model="black_stained_glass_pane"]
#3 pink
item replace entity @s container.24 with minecraft:barrier[custom_name=[{text:"遗体饰品3",color:"#39593B"}],custom_data={slotLimit:1b},!max_stack_size,item_model="black_stained_glass_pane"]
#4 yellow
item replace entity @s container.25 with minecraft:barrier[custom_name=[{text:"遗体饰品4",color:"#39593B"}],custom_data={slotLimit:1b},!max_stack_size,item_model="black_stained_glass_pane"]
#btn
item replace entity @s container.26 with minecraft:barrier[custom_name=[{text:"搜索遗体",color:"#880D1D",bold:true}],custom_data={slotLimit:1b},!max_stack_size,item_model="slot:corpse_search",lore=[{text:"单击以搜索附近遗体物品",color:yellow,italic:false}]]
#编辑状态结束
scoreboard players set @s EditCorpse 0