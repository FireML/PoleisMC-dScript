##########################################
## dElevators                      v1.1 ##
## Created by MiniMuleNZ                ##
## Made available under the MIT License ##
## Copyright 2022 MiniMuleNZ            ##
##########################################

## Made functional and improved by FireML

dElevators_world:
    type: world
    debug: false
    data:
        MaxDistance: -1
        MaxPerChunk: -1
    events:
        ## Bossbar display - player steps on an elevator
        on player steps on block location_flagged:dElevator:
        # Get the elevator stack in this location
        - define elevators <context.location.chunk.flag[dElevators.<context.location.block.x>-<context.location.block.z>].alphanumeric>
        # Determine which elevator the player is standing on
        - define index <[elevators].find[<context.location.block.y>]>
        # If a bossbar is already shown to the player, update the existing one
        - if <player.bossbar_ids.contains[dElevator-<player.uuid>]>:
            - bossbar update dElevator-<player.uuid> "title:<&e>Floor <[index]> of <[elevators].size>" color:RED progress:<[index].div[<[elevators].size>]>
        - else:
            - bossbar create dElevator-<player.uuid> "title:<&e>Floor <[index]> of <[elevators].size>" color:RED progress:<[index].div[<[elevators].size>]>
        # Track the player to get their bossbar removed if they step off the elevator
        - flag <player> dElevator
        on player steps on *_carpet:
        - if <context.location.below.has_flag[dElevator].not>:
            - stop
        # Get the elevator stack in this location
        - define elevators <context.location.chunk.flag[dElevators.<context.location.block.x>-<context.location.block.z>].alphanumeric>
        # Determine which elevator the player is standing on
        - define index <[elevators].find[<context.location.below.block.y>]>
        # If a bossbar is already shown to the player, update the existing one
        - if <player.bossbar_ids.contains[dElevator-<player.uuid>]>:
            - bossbar update dElevator-<player.uuid> "title:<&e>Floor <[index]> of <[elevators].size>" color:RED progress:<[index].div[<[elevators].size>]>
        - else:
            - bossbar create dElevator-<player.uuid> "title:<&e>Floor <[index]> of <[elevators].size>" color:RED progress:<[index].div[<[elevators].size>]>
        # Track the player to get their bossbar removed if they step off the elevator
        - flag <player> dElevator
        on player steps on snow:
        - if <context.location.below.has_flag[dElevator].not>:
            - stop
        # Get the elevator stack in this location
        - define elevators <context.location.chunk.flag[dElevators.<context.location.block.x>-<context.location.block.z>].alphanumeric>
        # Determine which elevator the player is standing on
        - define index <[elevators].find[<context.location.below.block.y>]>
        # If a bossbar is already shown to the player, update the existing one
        - if <player.bossbar_ids.contains[dElevator-<player.uuid>]>:
            - bossbar update dElevator-<player.uuid> "title:<&e>Floor <[index]> of <[elevators].size>" color:RED progress:<[index].div[<[elevators].size>]>
        - else:
            - bossbar create dElevator-<player.uuid> "title:<&e>Floor <[index]> of <[elevators].size>" color:RED progress:<[index].div[<[elevators].size>]>
        # Track the player to get their bossbar removed if they step off the elevator
        - flag <player> dElevator

        ## Bossbar removal - player moves off the elevator
        on player steps on block flagged:dElevator:
        # If the player isn't standing on an elevator, remove the bossbar
        - if <context.location.below.has_flag[dElevator]> && <context.location.advanced_matches[vanilla_tagged:wool_carpets]>:
            - stop
        - if <context.location.below.has_flag[dElevator]> && <context.location.material.name> == moss_carpet:
            - stop
        - if <context.location.below.has_flag[dElevator]> && <context.location.material.name> == snow:
            - stop
        - if <context.location.has_flag[dElevator].not>:
            - bossbar remove dElevator-<player.uuid>
            - flag <player> dElevator:!

        ## Bossbar removal - player disconnects while standing on an elevator
        after player quits:
        # When a player quits, if they still have a bossbar, remove it
        - if <server.current_bossbars.contains[dElevator-<player.uuid>]>:
            - bossbar remove dElevator-<player.uuid>

        ## Player attempts to ascend elevator
        on player jumps:
        # Don't do anything unless the player is standing on an elevator, or an elevator covered by carpet
        - if <player.is_flying>:
            - stop
        - if <player.standing_on.has_flag[dElevator].if_null[false]>:
            - define sourceElevator <player.standing_on>
        - else if <player.standing_on.material.advanced_matches[vanilla_tagged:wool_carpets].if_null[false]> || <player.standing_on.material.name> == moss_carpet || <player.standing_on.material.name> == snow && <player.standing_on.below[1].has_flag[dElevator].if_null[false]>:
            - define sourceElevator <player.standing_on.below[1]>
        - else:
            - stop
        # If there is only one elevator in the stack, don't do anything
        - stop if:<[sourceElevator].chunk.flag[dElevators.<[sourceElevator].x>-<[sourceElevator].z>].size.if_null[1].equals[1]>
        # Get the elevator stack in this location
        - define sorted <[sourceElevator].chunk.flag[dElevators.<[sourceElevator].x>-<[sourceElevator].z>].numerical>
        # Determine which elevator the player is standing on
        - define currentIndex <[sorted].find[<[sourceElevator].y>]>
        # If there are elevators above the current one, move to the next one
        - if <[currentIndex]> != <[sorted].size>:
            # Store the next location so we can check that it's clear
            - define targetLocation <player.location.with_y[<[sorted].get[<[currentIndex].add[1]>].add[1]>]>
            - define matchFlag false
            - if <[targetLocation].material.name> == air || <[targetLocation].material.advanced_matches[vanilla_tagged:wool_carpets]> || <[targetlocation].material.name> == moss_carpet || <[targetlocation].material.name> == snow:
                - teleport <player> <[targetLocation]>
            - else:
                - narrate "<&c>The next elevator destination is unsafe!"

        ## Player attempts to descend elevator
        on player starts sneaking:
        # Don't do anything unless the player is standing on an elevator, or an elevator covered by carpet
        - if <player.is_flying>:
            - stop
        - if <player.standing_on.has_flag[dElevator].if_null[false]>:
            - define sourceElevator <player.standing_on>
        - else if <player.standing_on.material.advanced_matches[vanilla_tagged:wool_carpets].if_null[false]> || <player.standing_on.material.name.if_null[false]> == moss_carpet || <player.standing_on.material.name.if_null[false]> == snow && <player.standing_on.below[1].has_flag[dElevator].if_null[false]>:
            - define sourceElevator <player.standing_on.below[1]>
        - else:
            - stop
        # If there is only one elevator in the stack, don't do anything
        - stop if:<[sourceElevator].chunk.flag[dElevators.<[sourceElevator].x>-<[sourceElevator].z>].size.if_null[1].equals[1]>
        # Get the elevator stack in this location
        - define sorted <player.location.chunk.flag[dElevators.<[sourceElevator].x>-<[sourceElevator].z>].numerical>
        # Determine which elevator the player is standing on
        - define currentIndex <[sorted].find[<[sourceElevator].y>]>
        # If there are elevators below this one, move to the previous one
        - if <[currentIndex]> != 1:
            # Store the previous location so we can check that it's clear
            - define targetLocation <player.location.with_y[<[sorted].get[<[currentIndex].sub[1]>].add[1]>]>
            - define matchFlag false
            - if <[targetLocation].material.name> == air || <[targetLocation].material.advanced_matches[vanilla_tagged:wool_carpets]> || <[targetlocation].material.name> == moss_carpet || <[targetlocation].material.name> == snow:
                - teleport <[targetLocation]>
            - else:
                - narrate "<&c>The previous elevator destination is unsafe!"

        ## Player creates an elevator
        on player places dElevators_item:
        # Test whether the elevator chunk cap has been reached/exceeded
        - if <script.data_key[data.MaxPerChunk].equals[-1].not> && <context.location.chunk.flag[dElevators.count].if_null[0].is_more_than_or_equal_to[<script.data_key[data.MaxPerChunk]>]>:
            - narrate "<&c>This chunk cannot contain any more elevators"
            - determine cancelled
        # Increment the chunk's elevator count
        - flag <context.location.chunk> dElevators.count:++
        # Mark this specific block as an elevator
        - flag <context.location> dElevator
        # Add this block to the elevator index
        - flag <context.location.chunk> dElevators.<context.location.x>-<context.location.z>:->:<context.location.y>
        # Make it face upwards
        - adjustblock <context.location> direction:Y

        ## Player destroys an elevator
        on player breaks block location_flagged:dElevator:
        # Unmark this block as an elevator
        - flag <context.location> dElevator:!
        # Remove this block from the elevator index
        - flag <context.location.chunk> dElevators.<context.location.x>-<context.location.z>:<-:<context.location.y>
        # Decrement the chunk elevator count
        - flag <context.location.chunk> dElevators.count:--
        # Check whether we can clean up any of this chunks data
        - if <context.location.chunk.flag[dElevators.<context.location.x>-<context.location.z>].size> == 0:
            - flag <context.location.chunk>  dElevators.<context.location.x>-<context.location.z>:!
        - if <context.location.chunk.flag[dElevators.count]> == 0:
            - flag <context.location.chunk> dElevators:!
        - if <player.gamemode> == CREATIVE:
            - determine NOTHING
        - else:
            - determine dElevators_item

        ## Prevent pushing elevators
        on piston extends:
        - if <context.blocks.filter[has_flag[dElevator]].size> != 0:
            - determine cancelled

        ## Prevent retracting elevators
        on piston retracts:
        - if <context.blocks.filter[has_flag[dElevator]].size> != 0:
            - determine cancelled

        ## Protect against layered snow
        on player places snow:
        - wait 1t
        - if <context.location.below.has_flag[dElevator]> && <context.location.material.level> > 1:
            - adjustblock <context.location> level:1

        ## Prevent blocks from falling when changed into a block affected by gravity
        on block falls location_flagged:dElevator:
        - determine cancelled

        ## Prevent interactable blocks from being interacted with
        on player right clicks block location_flagged:dElevator:
        - stop if:<player.item_in_hand.material.advanced_matches[vanilla_tagged:wool_carpets]>
        - stop if:<player.item_in_hand.material.name.equals[moss_carpet]>
        - stop if:<player.item_in_hand.material.name.equals[snow]>
        - determine cancelled

        ## Prevent Burnable Elevators from Burning
        on block burns location_flagged:dElevator:
        - determine cancelled

        ## Prevent Explodable Elevators from Exploding
        on block explodes location_flagged:dElevator:
        - determine cancelled

        ## Prevent Fadeable Elevators from Fading
        on block fades location_flagged:dElevator:
        - determine cancelled

        ## Prevent Growable Elevators from Growing
        on block grows location_flagged:dElevator:
        - determine cancelled

        ## Prevent Flammable Elevators from Igniting
        on block ignites location_flagged:dElevator:
        - determine cancelled

        ## Prevent Leaf Elevators from Decaying
        on leaves decay location_flagged:dElevator:
        - determine cancelled

        ## Prevent Elevators from being destroyed by explosion
        on block destroyed by explosion location_flagged:dElevator:
        - determine cancelled

        ## Prevent Elevators from priming
        on tnt primes location_flagged:dElevator:
        - determine cancelled

dElevators_item:
    type: item
    debug: false
    material: bone_block
    display name: <&b>Elevator Block
    recipes:
        1:
            type: shaped
            output_quantity: 1
            recipe_id: delevator
            input:
            - air|bone_block|air
            - bone_block|ender_pearl|bone_block
            - air|bone_block|air
    mechanisms:
      custom_model_data: 1

Elevator_Command:
    type: command
    debug: false
    name: elevator
    description: Does something
    usage: /elevator [fix/adjust/giveblock] [material]
    tab completions:
      1: fix|adjust|giveblock
      2: <context.args.get[1].if_null[false].equals[adjust].if_true[<server.material_types.filter[is_solid].parse[name].exclude[dragon_egg]>].if_false[<empty>]>
    permission: poleis.admin.dElevators
    script:
    - choose <context.args.first>:
        - default:
            - narrate "<&e>Usage<&co> <&a>/elevator fix/adjust/giveblock [material]"
            - stop
        - case adjust:
            - define possibleblocks <server.material_types.filter[is_solid].parse[name]>
            - if <context.args.size> <= 1:
                - narrate "<&c>You must specify a block to change to!"
                - stop
            - if <server.material_types.filter[is_solid].parse[name].exclude[dragon_egg].contains[<context.args.get[2]>].not>:
                - narrate "<&c><context.args.get[2]> is not valid!"
                - stop
            - else if:<server.material_types.filter[is_solid].parse[name].exclude[dragon_egg].contains[<context.args.get[2]>]>:
                - if <player.cursor_on_solid.has_flag[dElevator]>:
                    - modifyblock <player.cursor_on_solid> <context.args.get[2]>
                    - narrate "<&a>Successfully modified the Elevator Block"
                - else:
                    - narrate "<&c>This block is not an elevator!"
        - case fix:
            # Define the location for easy reference
            - define location <player.cursor_on>
            # Check if the block is an elevator
            - if <[location].has_flag[dElevator].not> && <[location].chunk.flag[dElevators.<[location].x>-<[location].z>].contains[<[location].y>].not>:
                - narrate "<&c>This block is not an elevator"
                - stop
            # Unmark this block as an elevator
            - flag <[location]> dElevator:!
            # Remove this block from the elevator index
            - flag <[location].chunk> dElevators.<[location].x>-<[location].z>:<-:<[location].y>
            # Decrement the chunk elevator count
            - flag <[location].chunk> dElevators.count:--
            # Check whether we can clean up any of this chunks data
            - if <[location].chunk.flag[dElevators.<[location].x>-<[location].z>].size> == 0:
                - flag <[location].chunk>  dElevators.<[location].x>-<[location].z>:!
            - if <[location].chunk.flag[dElevators.count]> == 0:
                - flag <[location].chunk> dElevators:!
            # Drop an elevator block at the location
            - modifyblock <[location]> air
            - drop dElevators_Item <[location]>
        - case giveblock:
            - give dElevators_Item to:<player.inventory>
            - narrate "<&a>You have been given an elevator block"