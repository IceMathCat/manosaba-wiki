$item modify entity @s weapon.mainhand {\
    "function":set_components,\
    "components":{\
        "damage":$(damage)\
    }\
}
item modify entity @s weapon.mainhand {\
    "function":set_count,\
    "count":1\
}