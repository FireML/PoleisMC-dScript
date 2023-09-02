# Created by Icecapade of the Denizen Helper Team
# Modified for PoleisMC by FireML

Hammer_Handler:
    type: world
    debug: false
    data:
        # Add a list of materials which will be broken by the hammer.
        materials:
        - stone
        - andesite
        - diorite
        - granite
        - deepslate
        - cobbled_deepslate
        - tuff
        - netherrack
        - amethyst_block
        - end_stone
        - calcite
        - dripstone_block
        - *basalt
        - *cobblestone
        - *sandstone
        - *terracotta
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
        - define blocks <[cuboid].blocks[<script.data_key[data.materials].separated_by[|]>].exclude[<[location]>]>
        - modifyblock <[blocks]> air naturally:<player.item_in_hand> source:<player>
        - run hammer_durability_helper def.item:<player.item_in_hand> def.durability:<[blocks].size>
        on player left clicks !*air with:Hammer_Item:
        - flag <player> hammer.vector:<context.location.sub[<context.relative>].xyz>
        
        # Hammer Core
        on player breaks block with:HammerCore_Item:
        - narrate "<&c>This item is not strong enough to act as a hammer!"
        - narrate "<&7><&o>Netherite will make it stronger!"
        - determine cancelled

Hammer_Durability_Helper:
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
            base: HammerCore_Item
            retain: enchantments
            upgrade: netherite_ingot

HammerCore_Item:
    type: item
    material: diamond_pickaxe
    display name: <&b>Diamond Hammer
    mechanisms:
        custom_model_data: 1
    lore:
    - <empty>
    - <&color[#87ceeb]>A hammer that looks like
    - <&color[#87ceeb]>it could mine in a 3x3 area
    - <&7><&o>Needs to be upgraded with Netherite to work.
    - <empty>
    - <&8><&l>Hammer
    recipes:
        1:
            type: shaped
            input:
            - diamond|diamond|diamond
            - diamond|diamond|diamond
            - air|stick|air

HammerCore_Handler:
    type: world
    debug: false
    events:
        on player breaks block with:HammerCore_Item:
        - narrate "<&c>This item is not strong enough to act as a hammer!"
        - narrate "<&7><&o>Maybe it can be made stronger?"
        - determine cancelled