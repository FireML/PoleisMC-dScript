# Based on a script Created by Icecapade of the Denizen Helper Team
# Modified for PoleisMC by FireML

SuperShovel_Handler:
    type: world
    debug: false
    events:
        # SuperShovel
        on player breaks block with:SuperShovel_Item:
        - ratelimit <player> 1t
        - define location <context.location>
        - define vector <player.flag[supershovel.vector]>
        - if <[vector]> == 1,0,0 || <[vector]> == -1,0,0:
            - define cuboid <[location].add[0,-1,-1].to_cuboid[<[location].add[0,1,1]>]>
        - else if <[vector]> == 0,1,0 || <[vector]> == 0,-1,0:
            - define cuboid <[location].add[-1,0,-1].to_cuboid[<[location].add[1,0,1]>]>
        - else if <[vector]> == 0,0,1 || <[vector]> == 0,0,-1:
            - define cuboid <[location].add[-1,-1,0].to_cuboid[<[location].add[1,1,0]>]>
        - define blocks <[cuboid].blocks[<server.vanilla_tagged_materials[MINEABLE/SHOVEL].parse[name].separated_by[|]>].exclude[<[location]>]>
        - modifyblock <[blocks]> air naturally:<player.item_in_hand> source:<player>
        - run supershovel_durability_helper def.item:<player.item_in_hand> def.durability:<[blocks].size>
        on player left clicks !*air with:SuperShovel_Item:
        - flag <player> supershovel.vector:<context.location.sub[<context.relative>].xyz>
        
        # SuperShovel Core
        on player breaks block with:SuperShovelCore_Item:
        - narrate "<&c>This item is not strong enough to act as a super shovel!"
        - narrate "<&7><&o>Netherite will make it stronger!"
        - determine cancelled

SuperShovel_Durability_Helper:
    type: task
    debug: false
    definitions: item|durability
    script:
    - if <player.gamemode> == creative:
        - stop
    - if <[item].durability.add[<[durability]>]> >= <[item].max_durability>:
        - take iteminhand
        - playeffect effect:ITEM_CRACK at:<player.location.above[0.5].forward[0.4]> special_data:<[item].material.name> offset:0.2 quantity:15
        - playsound <player.location> sound:ENTITY_ITEM_BREAK
    - else:
        - inventory adjust slot:hand durability:<[item].durability.add[<[durability]>]>

SuperShovel_Item:
    type: item
    debug: false
    material: netherite_shovel
    display name: <&7>Netherite Super Shovel
    lore:
        - <empty>
        - <&color[#87ceeb]>A super shovel that can mine in a 3x3 area
        - <empty>
        - <&8><&l>Super Shovel
        - <empty>
        - <&7><&translate[item.modifiers.mainhand]>
        - <&2> 8 <&translate[attribute.name.generic.attack_damage]>
        - <&2> 0.75 <&translate[attribute.name.generic.attack_speed]>
    mechanisms:
        custom_model_data: 1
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
            type: smithing
            template: netherite_upgrade_smithing_template
            base: SuperShovelCore_Item
            retain: enchantments
            upgrade: netherite_ingot

SuperShovelCore_Item:
    type: item
    material: diamond_shovel
    display name: <&b>Diamond Super Shovel
    mechanisms:
        custom_model_data: 1
    lore:
    - <empty>
    - <&color[#87ceeb]>A super shovel that looks like
    - <&color[#87ceeb]>it could mine in a 3x3 area
    - <&7><&o>Needs to be upgraded with Netherite to work.
    - <empty>
    - <&8><&l>Super Shovel
    recipes:
        1:
            type: shaped
            input:
            - air|diamond|diamond
            - air|diamond|diamond
            - stick|air|air
        2:
            type: shaped
            input:
            - diamond|diamond|air
            - diamond|diamond|air
            - air|air|stick

SuperShovelCore_Handler:
    type: world
    debug: false
    events:
        on player breaks block with:SuperShovelCore_Item:
        - narrate "<&c>This item is not strong enough to act as a super shovel!"
        - narrate "<&7><&o>Maybe it can be made stronger?"
        - determine cancelled