$execute as @a[tag=compass] run item modify entity @s weapon.offhand \
{\
    function:"set_components",\
    components:{\
        lodestone_tracker:{\
            target:{\
                pos:$(xyz)\
            },\
            tracked:false\
        }\
    }\
}