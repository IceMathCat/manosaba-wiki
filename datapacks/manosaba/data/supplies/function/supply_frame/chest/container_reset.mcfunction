##覆盖
#牢房
setblock 438 -12 549 air
setblock 449 -12 549 air
setblock 460 -12 549 air
setblock 471 -12 549 air
setblock 482 -12 549 air
setblock 493 -12 549 air
setblock 504 -12 549 air
setblock 515 -12 549 air
setblock 526 -12 549 air
setblock 537 -12 549 air

#医务室
fill 533 5 556 534 5 556 air

#杂物间
setblock 495 7 511 air

#杂物间
fill 431 5 443 430 5 443 air

#娱乐室
setblock 509 18 467 air
setblock 507 18 467 air
setblock 505 18 467 air

#画室
setblock 473 18 426 air

#焚烧室
fill 507 -11 438 506 -10 438 air

##重置
#牢房
setblock 438 -12 549 barrel{CustomName:"公用容器"}
setblock 449 -12 549 barrel{CustomName:"公用容器"}
setblock 460 -12 549 barrel{CustomName:"公用容器"}
setblock 471 -12 549 barrel{CustomName:"公用容器"}
setblock 482 -12 549 barrel{CustomName:"公用容器"}
setblock 493 -12 549 barrel{CustomName:"公用容器"}
setblock 504 -12 549 barrel{CustomName:"公用容器"}
setblock 515 -12 549 barrel{CustomName:"公用容器"}
setblock 526 -12 549 barrel{CustomName:"公用容器"}
setblock 537 -12 549 barrel{CustomName:"公用容器"}

#医务室
setblock 533 5 556 barrel{CustomName:"公用容器"}
setblock 534 5 556 barrel{CustomName:"医务室私人储物箱",lock:{components:{custom_data:{infirmary:1}}}}

#杂物间
setblock 495 7 511 barrel{CustomName:"杂物间私人储物箱",lock:{components:{custom_data:{storage_room:1}}}}

#杂物间()
setblock 431 5 443 barrel{CustomName:"楼梯隔间私人储物箱",lock:{components:{custom_data:{stair_storage_room:1}}}}
setblock 430 5 443 barrel{CustomName:"公用容器"}

#娱乐室
setblock 509 18 467 barrel{CustomName:"娱乐室私人储物箱-1",lock:{components:{custom_data:{playroom:1}}}}
setblock 507 18 467 barrel{CustomName:"公用容器"}
setblock 505 18 467 barrel{CustomName:"娱乐室私人储物箱-2",lock:{components:{custom_data:{playroom:2}}}}

#画室
setblock 473 18 426 barrel{CustomName:"画室私人储物箱",lock:{components:{custom_data:{nova_studio:1}}}}

#焚烧室
fill 507 -11 438 507 -10 438 barrel{CustomName:"公用容器"}
setblock 506 -11 438 barrel{CustomName:"焚烧室私人储物箱-1",lock:{components:{custom_data:{burnroom:1}}}}
setblock 506 -10 438 barrel{CustomName:"焚烧室私人储物箱-2",lock:{components:{custom_data:{burnroom:2}}}}

item modify block ~ ~-1 ~ container.0 {"function":"set_components",components:{"unbreakable":{}}}