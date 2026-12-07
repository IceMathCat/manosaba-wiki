
$execute as @a[tag=compass] run item modify entity @s weapon.mainhand \
{\
    function:"set_components",\
    components:{\
        lodestone_tracker:{\
            target:{\
                dimension:"overworld",\
                pos:$(xyz)\
            },\
            tracked:false\
        }\
    }\
}