kill @e[tag=settings]

##共犯数量
data modify storage manosaba:data accomplice_per_player set value 9

summon minecraft:text_display -13 -8 -161 {\
    alignment: "center", \
    background: 0, \
    default_background: 0b, \
    line_width: 200, \
    see_through: 1b, \
    shadow: 0b, \
    text: {text:"▶",color:gray}, \
    text_opacity: 255, \
    transformation: {\
        left_rotation: [0.0f, 1.0f, 0.0f, 0.0f], \
        right_rotation: [0.0f, 0.0f, 0.0f, 1.0f], \
        scale: [2.0f, 2.0f, 2.0f], \
        translation: [0.0f, 0.2f, 0.3f]\
    },\
    Tags:["settings","add_acommplice"]\
}

summon interaction -13 -7.7 -161 {\
    height:0.5,\
    width:0.5,\
    response:true,\
    Tags:["settings","add_acommplice"]\
}

tp @n[type=interaction,tag=add_acommplice] -13 -7.75 -160.0

summon minecraft:text_display -11 -8 -161 {\
    alignment: "center", \
    background: 0, \
    default_background: 0b, \
    line_width: 200, \
    see_through: 1b, \
    shadow: 0b, \
    text: "◀", \
    text_opacity: 255, \
    transformation: {\
        left_rotation: [0.0f, 1.0f, 0.0f, 0.0f], \
        right_rotation: [0.0f, 0.0f, 0.0f, 1.0f], \
        scale: [2.0f, 2.0f, 2.0f], \
        translation: [0.0f, 0.2f, 0.3f]\
    },\
    Tags:["settings","remove_acommplice"]\
}

summon interaction -11 -7.7 -161 {\
    height:0.5,\
    width:0.5,\
    response:true,\
    Tags:["settings","remove_acommplice"]\
}

tp @n[type=interaction,tag=remove_acommplice] -11 -7.75 -160.0

summon minecraft:text_display -12 -8 -160.5 {\
    alignment: "center", \
    background: 0, \
    default_background: 0b, \
    line_width: 200, \
    see_through: 1b, \
    shadow: 0b, \
    text: "每9人", \
    text_opacity: 255, \
    transformation: {\
        left_rotation: [0.0f, 1.0f, 0.0f, 0.0f], \
        right_rotation: [0.0f, 0.0f, 0.0f, 1.0f], \
        scale: [2.0f, 2.0f, 2.0f], \
        translation: [0.0f, 0.2f, 0.3f]\
    },\
    Tags:["settings","show_acommplice_num"]\
}

summon minecraft:text_display -12 -9 -160.5 {\
    alignment: "center", \
    background: 0, \
    default_background: 0b, \
    line_width: 200, \
    see_through: 1b, \
    shadow: 0b, \
    text: "🔒", \
    text_opacity: 255, \
    transformation: {\
        left_rotation: [0.0f, 1.0f, 0.0f, 0.0f], \
        right_rotation: [0.0f, 0.0f, 0.0f, 1.0f], \
        scale: [2.0f, 2.0f, 2.0f], \
        translation: [0.0f, 0.2f, 0.3f]\
    },\
    Tags:["settings","acommplice_num_lock_mod"]\
}

summon interaction -12 -9 -161 {\
    height:0.5,\
    width:0.5,\
    response:true,\
    Tags:["settings","acommplice_num_lock"]\
}

tp @n[type=interaction,tag=acommplice_num_lock] -12 -8.75 -160.0

summon minecraft:text_display -12 -7 -160.5 {\
    alignment: "center", \
    background: 0, \
    default_background: 0b, \
    line_width: 200, \
    see_through: 1b, \
    shadow: 0b, \
    text: {"text":"共犯数量",color:yellow}, \
    text_opacity: 255, \
    transformation: {\
        left_rotation: [0.0f, 1.0f, 0.0f, 0.0f], \
        right_rotation: [0.0f, 0.0f, 0.0f, 1.0f], \
        scale: [2.0f, 2.0f, 2.0f], \
        translation: [0.0f, 0.0f, 0.3f]\
    },\
    Tags:["settings","show_acommplice_text"]\
}

##重置游戏
summon minecraft:text_display -9 -7 -160.5 {\
    alignment: "center", \
    background: 0, \
    default_background: 0b, \
    line_width: 200, \
    see_through: 1b, \
    shadow: 0b, \
    text: [{"text":"重置游戏",color:yellow}], \
    text_opacity: 255, \
    transformation: {\
        left_rotation: [0.0f, 1.0f, 0.0f, 0.0f], \
        right_rotation: [0.0f, 0.0f, 0.0f, 1.0f], \
        scale: [2.0f, 2.0f, 2.0f], \
        translation: [0.0f, 0.0f, 0.3f]\
    },\
    Tags:["settings","reset_text"]\
}

summon minecraft:text_display -9 -8 -160.5 {\
    alignment: "center", \
    background: 0, \
    default_background: 0b, \
    line_width: 200, \
    see_through: 1b, \
    shadow: 0b, \
    text: "▣", \
    text_opacity: 255, \
    transformation: {\
        left_rotation: [0.0f, 1.0f, 0.0f, 0.0f], \
        right_rotation: [0.0f, 0.0f, 0.0f, 1.0f], \
        scale: [4.0f, 4.0f, 4.0f], \
        translation: [0.07f, 0.0f, 0.3f]\
    },\
    Tags:["settings","reset_text"]\
}

summon interaction -9 -7.7 -161 {\
    height:0.5,\
    width:0.5,\
    response:true,\
    Tags:["settings","reset_button"]\
}

tp @n[type=interaction,tag=reset_button] -9 -7.85 -160.0

##游戏模式
summon minecraft:text_display -6 -7 -160.5 {\
    alignment: "center", \
    background: 0, \
    default_background: 0b, \
    line_width: 200, \
    see_through: 1b, \
    shadow: 0b, \
    text: [{"text":"游戏模式",color:yellow}], \
    text_opacity: 255, \
    transformation: {\
        left_rotation: [0.0f, 1.0f, 0.0f, 0.0f], \
        right_rotation: [0.0f, 0.0f, 0.0f, 1.0f], \
        scale: [2.0f, 2.0f, 2.0f], \
        translation: [0.0f, 0.0f, 0.3f]\
    },\
    Tags:["settings","reset_text"]\
}

summon minecraft:text_display -6 -8 -160.5 {\
    alignment: "center", \
    background: 0, \
    default_background: 0b, \
    line_width: 200, \
    see_through: 1b, \
    shadow: 0b, \
    text: "『囚庭演定』", \
    text_opacity: 255, \
    transformation: {\
        left_rotation: [0.0f, 1.0f, 0.0f, 0.0f], \
        right_rotation: [0.0f, 0.0f, 0.0f, 1.0f], \
        scale: [2.0f, 2.0f, 2.0f], \
        translation: [0.0f, 0.2f, 0.3f]\
    },\
    Tags:["settings","reset_text"]\
}


##越狱进度加成
summon minecraft:text_display -3 -7 -160.5 {\
    alignment: "center", \
    background: 0, \
    default_background: 0b, \
    line_width: 200, \
    see_through: 1b, \
    shadow: 0b, \
    text: [{"text":"越狱进度加成",color:yellow}], \
    text_opacity: 255, \
    transformation: {\
        left_rotation: [0.0f, 1.0f, 0.0f, 0.0f], \
        right_rotation: [0.0f, 0.0f, 0.0f, 1.0f], \
        scale: [2.0f, 2.0f, 2.0f], \
        translation: [0.0f, 0.0f, 0.3f]\
    },\
    Tags:["settings","exit_text"]\
}

summon minecraft:text_display -3 -8 -160.5 {\
    alignment: "center", \
    background: 0, \
    default_background: 0b, \
    line_width: 200, \
    see_through: 1b, \
    shadow: 0b, \
    text: "+0%", \
    text_opacity: 255, \
    transformation: {\
        left_rotation: [0.0f, 1.0f, 0.0f, 0.0f], \
        right_rotation: [0.0f, 0.0f, 0.0f, 1.0f], \
        scale: [2.0f, 2.0f, 2.0f], \
        translation: [0.0f, 0.2f, 0.3f]\
    },\
    Tags:["settings","show_exitprog"]\
}

data modify storage manosaba:data exit_addition set value 0

summon minecraft:text_display -4 -8 -161 {\
    alignment: "center", \
    background: 0, \
    default_background: 0b, \
    line_width: 200, \
    see_through: 1b, \
    shadow: 0b, \
    text: "▶", \
    text_opacity: 255, \
    transformation: {\
        left_rotation: [0.0f, 1.0f, 0.0f, 0.0f], \
        right_rotation: [0.0f, 0.0f, 0.0f, 1.0f], \
        scale: [2.0f, 2.0f, 2.0f], \
        translation: [0.0f, 0.2f, 0.3f]\
    },\
    Tags:["settings","add_exitprog"]\
}

summon interaction -4 -7.7 -161 {\
    height:0.5,\
    width:0.5,\
    response:true,\
    Tags:["settings","add_exitprog"]\
}

tp @n[type=interaction,tag=add_exitprog] -4 -7.75 -160.0

summon minecraft:text_display -2 -8 -161 {\
    alignment: "center", \
    background: 0, \
    default_background: 0b, \
    line_width: 200, \
    see_through: 1b, \
    shadow: 0b, \
    text: {text:"◀",color:gray}, \
    text_opacity: 255, \
    transformation: {\
        left_rotation: [0.0f, 1.0f, 0.0f, 0.0f], \
        right_rotation: [0.0f, 0.0f, 0.0f, 1.0f], \
        scale: [2.0f, 2.0f, 2.0f], \
        translation: [0.0f, 0.2f, 0.3f]\
    },\
    Tags:["settings","remove_exitprog"]\
}

summon interaction -2 -7.7 -161 {\
    height:0.5,\
    width:0.5,\
    response:true,\
    Tags:["settings","remove_exitprog"]\
}

tp @n[type=interaction,tag=remove_exitprog] -2 -7.75 -160.0

summon minecraft:text_display -3 -9 -160.5 {\
    alignment: "center", \
    background: 0, \
    default_background: 0b, \
    line_width: 200, \
    see_through: 1b, \
    shadow: 0b, \
    text: "🔒", \
    text_opacity: 255, \
    transformation: {\
        left_rotation: [0.0f, 1.0f, 0.0f, 0.0f], \
        right_rotation: [0.0f, 0.0f, 0.0f, 1.0f], \
        scale: [2.0f, 2.0f, 2.0f], \
        translation: [0.0f, 0.2f, 0.3f]\
    },\
    Tags:["settings","exitprog_lock_mod"]\
}

summon interaction -3 -9 -161 {\
    height:0.5,\
    width:0.5,\
    response:true,\
    Tags:["settings","exitprog_lock"]\
}

tp @n[type=interaction,tag=exitprog_lock] -3 -8.75 -160.0
