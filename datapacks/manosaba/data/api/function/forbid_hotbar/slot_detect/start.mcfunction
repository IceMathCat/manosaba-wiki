execute if predicate api:forbid_hotbar/cursor run item replace entity @s player.cursor with air

execute unless predicate api:forbid_hotbar/0 run \
item replace entity @s container.0 with barrier[\
    item_name=[{"text":"allow_in_hotbar","color":"red"}],\
    custom_name=[{text:"物品栏已禁用",color:red}]\
]

execute unless predicate api:forbid_hotbar/1 run \
item replace entity @s container.1 with barrier[\
    item_name=[{"text":"allow_in_hotbar","color":"red"}],\
    custom_name=[{text:"物品栏已禁用",color:red}],\
    max_stack_size=1,\
]

execute unless predicate api:forbid_hotbar/2 run \
item replace entity @s container.2 with barrier[\
    item_name=[{"text":"allow_in_hotbar","color":"red"}],\
    custom_name=[{text:"物品栏已禁用",color:red}],\
    max_stack_size=1,\
]

execute unless predicate api:forbid_hotbar/3 run \
item replace entity @s container.3 with barrier[\
    item_name=[{"text":"allow_in_hotbar","color":"red"}],\
    custom_name=[{text:"物品栏已禁用",color:red}],\
    max_stack_size=1,\
]

execute unless predicate api:forbid_hotbar/4 run \
item replace entity @s container.4 with barrier[\
    item_name=[{"text":"allow_in_hotbar","color":"red"}],\
    custom_name=[{text:"物品栏已禁用",color:red}],\
    max_stack_size=1,\
]

execute unless predicate api:forbid_hotbar/5 run \
item replace entity @s container.5 with barrier[\
    item_name=[{"text":"allow_in_hotbar","color":"red"}],\
    custom_name=[{text:"物品栏已禁用",color:red}],\
    max_stack_size=1,\
]

execute unless predicate api:forbid_hotbar/6 run \
item replace entity @s container.6 with barrier[\
    item_name=[{"text":"allow_in_hotbar","color":"red"}],\
    custom_name=[{text:"物品栏已禁用",color:red}],\
    max_stack_size=1,\
]

execute unless predicate api:forbid_hotbar/7 run \
item replace entity @s container.7 with barrier[\
    item_name=[{"text":"allow_in_hotbar","color":"red"}],\
    custom_name=[{text:"物品栏已禁用",color:red}],\
    max_stack_size=1,\
]

execute unless predicate api:forbid_hotbar/8 run \
item replace entity @s container.8 with barrier[\
    item_name=[{"text":"allow_in_hotbar","color":"red"}],\
    custom_name=[{text:"物品栏已禁用",color:red}],\
    max_stack_size=1,\
]

kill @e[type=item,nbt={Item:{id:"minecraft:barrier"}},distance=..15]

advancement revoke @s only api:forbid_hotbar