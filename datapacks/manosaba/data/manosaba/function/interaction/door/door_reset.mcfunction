kill @e[type=interaction,nbt={data:{"manosaba:door_num":1}}]
kill @e[type=interaction,nbt={data:{"manosaba:door_num":2}}]

summon minecraft:interaction 481 18 429 {height:2,width:1.1,data:{"manosaba:door_num":1},response:true,CustomNameVisible:false}
summon minecraft:interaction 481 18 428 {height:2,width:1.1,data:{"manosaba:door_num":1},response:true,CustomNameVisible:false}

summon minecraft:interaction 539 6 462 {height:3,width:1.1,data:{"manosaba:door_num":2},response:true,CustomNameVisible:false}
summon minecraft:interaction 539 6 461 {height:3,width:1.1,data:{"manosaba:door_num":2},response:true,CustomNameVisible:false}
summon minecraft:interaction 539 6 460 {height:3,width:1.1,data:{"manosaba:door_num":2},response:true,CustomNameVisible:false}

function manosaba:interaction/door/noah_studio/close
function manosaba:interaction/door/bathroom/close