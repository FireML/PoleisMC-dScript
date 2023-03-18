Aristos_Florist_Dandelion:
    type: item
    debug: false
    material: dandelion
    no_id: true 
    recipes:
        1:
            type: shapeless
            output_quantity: 2
            input: dandelion|bone_meal

Aristos_Florist_Poppy:
    type: item
    debug: false
    material: poppy
    no_id: true 
    recipes:
        1:
            type: shapeless
            output_quantity: 2
            input: poppy|bone_meal

Aristos_Florist_Blue_Orchid:
    type: item
    debug: false
    material: blue_orchid
    no_id: true 
    recipes:
        1:
            type: shapeless
            output_quantity: 2
            input: blue_orchid|bone_meal

Aristos_Florist_Allium:
    type: item
    debug: false
    material: allium
    no_id: true 
    recipes:
        1:
            type: shapeless
            output_quantity: 2
            input: allium|bone_meal

Aristos_Florist_Azure_Bluet:
    type: item
    debug: false
    material: azure_bluet
    no_id: true 
    recipes:
        1:
            type: shapeless
            output_quantity: 2
            input: azure_bluet|bone_meal

Aristos_Florist_Red_Tulip:
    type: item
    debug: false
    material: red_tulip
    no_id: true 
    recipes:
        1:
            type: shapeless
            output_quantity: 2
            input: red_tulip|bone_meal

Aristos_Florist_Orange_Tulip:
    type: item
    debug: false
    material: orange_tulip
    no_id: true 
    recipes:
        1:
            type: shapeless
            output_quantity: 2
            input: orange_tulip|bone_meal

Aristos_Florist_White_Tulip:
    type: item
    debug: false
    material: white_tulip
    no_id: true 
    recipes:
        1:
            type: shapeless
            output_quantity: 2
            input: white_tulip|bone_meal

Aristos_Florist_Pink_Tulip:
    type: item
    debug: false
    material: pink_tulip
    no_id: true 
    recipes:
        1:
            type: shapeless
            output_quantity: 2
            input: pink_tulip|bone_meal

Aristos_Florist_Oxeye_Daisy:
    type: item
    debug: false
    material: oxeye_daisy
    no_id: true 
    recipes:
        1:
            type: shapeless
            output_quantity: 2
            input: oxeye_daisy|bone_meal

Aristos_Florist_Cornflower:
    type: item
    debug: false
    material: cornflower
    no_id: true 
    recipes:
        1:
            type: shapeless
            output_quantity: 2
            input: cornflower|bone_meal

Aristos_Florist_Lily_of_the_Valley:
    type: item
    debug: false
    material: lily_of_the_valley
    no_id: true 
    recipes:
        1:
            type: shapeless
            output_quantity: 2
            input: lily_of_the_valley|bone_meal

Aristos_Florist_Sunflower:
    type: item
    debug: false
    material: sunflower
    no_id: true 
    recipes:
        1:
            type: shapeless
            output_quantity: 2
            input: sunflower|bone_meal

Aristos_Florist_Lilac:
    type: item
    debug: false
    material: lilac
    no_id: true 
    recipes:
        1:
            type: shapeless
            output_quantity: 2
            input: lilac|bone_meal

Aristos_Florist_Rose_Bush:
    type: item
    debug: false
    material: rose_bush
    no_id: true 
    recipes:
        1:
            type: shapeless
            output_quantity: 2
            input: rose_bush|bone_meal

Aristos_Florist_Peony:
    type: item
    debug: false
    material: peony
    no_id: true 
    recipes:
        1:
            type: shapeless
            output_quantity: 2
            input: peony|bone_meal

Aristos_Florist_Handler:
    type: world
    debug: false
    events:
        on player crafts vanilla_tagged:flowers:
        - if <player.has_permission[poleis.jobperk.aristos.3].not>:
            - determine passively cancelled
            - narrate "<&color[#eba937]>Aristos <&7>» <&c>Sorry, you can't use this recipe until you are <&e>Aristos Level 75."
            - inventory close