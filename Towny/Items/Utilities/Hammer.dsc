# Created by Icecapade of the Denizen Helper Team
# Modified for PoleisMC by FireML

Hammer_Handler:
    type: world
    debug: false
    events:
        # Hammer
        on player breaks block with:Hammer_Item:
        - ratelimit <player> 1t
        - define location <context.location>
        - define vector <player.flag[hammer.vector]>
        - if <[vector]> == 1,0,0 || <[vector]> == -1,0,0:
            - define cuboid <[location].add[0,-1,-1].to_cuboid[<[location].add[0,1,1]>]>
        - else if <[vector]> == 0,1,0 || <[vector]> == 0,-1,0:
            - define cuboid <[location].add[-1,0,-1].to_cuboid[<[location].add[1,0,1]>]>
        - else if <[vector]> == 0,0,1 || <[vector]> == 0,0,-1:
            - define cuboid <[location].add[-1,-1,0].to_cuboid[<[location].add[1,1,0]>]>
        - if <context.material> == <material[obsidian]>:
            - define blocks <[cuboid].blocks[<server.vanilla_tagged_materials[MINEABLE/PICKAXE].parse[name].separated_by[|]>].exclude[<[location]>]>
        - else:
            - define blocks <[cuboid].blocks[<server.vanilla_tagged_materials[MINEABLE/PICKAXE].parse[name].exclude[obsidian].separated_by[|]>].exclude[<[location]>]>
        - flag <[blocks]> noJobsPayment:true expire:5t
        - modifyblock <[blocks]> air naturally:<player.item_in_hand> source:<player>
        on player left clicks !*air with:Hammer_Item:
        - flag <player> hammer.vector:<context.location.sub[<context.relative>].xyz>

Hammer_Item:
    type: item
    debug: false
    material: netherite_pickaxe
    display name: <&7>Netherite Hammer
    lore:
        - <empty>
        - <&color[#87ceeb]>A hammer that can mine in a 3x3 area
        - <empty>
        - <&8><&l>Hammer
        - <empty>
        - <&7><&translate[item.modifiers.mainhand]>
        - <&2> 8 <&translate[attribute.name.generic.attack_damage]>
        - <&2> 0.75 <&translate[attribute.name.generic.attack_speed]>
    mechanisms:
        custom_model_data: 201
        hides: ATTRIBUTES
        attribute_modifiers:
            generic_attack_damage:
                1:
                    operation: ADD_NUMBER
                    amount: 7
                    slot: hand
            generic_attack_speed:
                1:
                    operation: add_number
                    amount: -3
                    slot: hand
                2:
                    operation: add_scalar
                    amount: -0.25
                    slot: hand
    recipes:
        1:
            type: shaped
            input:
            - netherite_block|diamond_pickaxe|netherite_block
            - air|echo_shard|air
            - air|echo_shard|air