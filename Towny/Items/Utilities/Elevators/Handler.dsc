Elevators_Handler:
    type: world
    debug: false
    events:
        ## Show Bossbar when the player steps on an elevator
        on player steps on *_carpet:
        - define loc <context.location.below>
        - stop if:<[loc].has_flag[elevator].not>
        # Gather Definitions
        - define allElevators <[loc].chunk.flag[Elevators.<[loc].center.x>-<[loc].center.z>].alphanumeric.if_null[<list>]>
        - define index <[allElevators].find[<[loc].center.y>]>
        - define standingMaterial <[loc].material.name>
        - define elevatorMaterial <[loc].flag[Elevator.Material].if_null[bone_block]>

        # Remove Elevator if it doesn't match the server data
        - if <[standingMaterial]> != <[elevatorMaterial]>:
            - define drop true
            - inject Elevator_Remove
            - stop

        # Handle Bossbar
        - if <player.bossbar_ids.contains[ElevatorBB-<player.uuid>]>:
            - bossbar update ElevatorBB-<player.uuid> "title:<&e>Floor <[index]> of <[allElevators].size>" color:RED progress:<[index].div[<[allElevators].size>].if_null[1]>
        - else:
            - bossbar create ElevatorBB-<player.uuid> "title:<&e>Floor <[index]> of <[allElevators].size>" color:RED progress:<[index].div[<[allElevators].size>].if_null[1]>

        # Track Player
        - flag <player> ElevatorUser

        on player steps on block location_flagged:Elevator:
        # Gather Definitions
        - define allElevators <context.location.chunk.flag[Elevators.<context.location.center.x>-<context.location.center.z>].alphanumeric.if_null[<list>]>
        - define index <[allElevators].find[<context.location.center.y>]>
        - define standingMaterial <context.location.material.name>
        - define elevatorMaterial <context.location.flag[Elevator.Material].if_null[bone_block]>

        # Remove Elevator if it doesn't match the server data
        - if <[standingMaterial]> != <[elevatorMaterial]>:
            - define loc <context.location>
            - define drop true
            - inject Elevator_Remove
            - stop

        # Handle Bossbar
        - if <player.bossbar_ids.contains[ElevatorBB-<player.uuid>]>:
            - bossbar update ElevatorBB-<player.uuid> "title:<&e>Floor <[index]> of <[allElevators].size>" color:RED progress:<[index].div[<[allElevators].size>].if_null[1]>
        - else:
            - bossbar create ElevatorBB-<player.uuid> "title:<&e>Floor <[index]> of <[allElevators].size>" color:RED progress:<[index].div[<[allElevators].size>].if_null[1]>

        # Track Player
        - flag <player> ElevatorUser

        ## Remove Bossbar when the player steps off of an elevator
        on player steps on block flagged:ElevatorUser location_flagged:!Elevator:
        - stop if:<context.location.material.advanced_matches[*_carpet]>
        - if <server.current_bossbars.contains[ElevatorBB-<player.uuid>]>:
            - bossbar remove ElevatorBB-<player.uuid>
        - flag <player> ElevatorUser:!

        ## Remove Bossbar when the player leaves the server
        after player quit:
        - if <server.current_bossbars.contains[ElevatorBB-<player.uuid>]>:
            - bossbar remove ElevatorBB-<player.uuid>

        ## Attempt to Ascend
        on player jumps flagged:ElevatorUser:
        # Gather Definitions
        - define standing <player.standing_on.if_null[null]>
        - stop if:<[standing].equals[null]>
        - if <[standing].has_flag[Elevator]>:
            - define sourceElevator <[standing].center>
        - else if (<[standing].is_spawnable> || <[standing].material.advanced_matches[vanilla_tagged:wool_carpets|moss_carpet]>) && <[standing].below.has_flag[Elevator]>:
            - define sourceElevator <[standing].below.center>
        - else:
            - stop

        # If there is only one elevator in the stack, don't do anything
        - stop if:<[sourceElevator].chunk.flag[Elevators.<[sourceElevator].x>-<[sourceElevator].z>].size.if_null[1].equals[1]>

        # Get the elevator stack in this location
        - define stack <player.location.chunk.flag[Elevators.<[sourceElevator].x>-<[sourceElevator].z>].numerical>

        # Determine which elevator the player is standing on
        - define currentIndex <[stack].find[<[sourceElevator].y>]>

        # If there are elevators below this one, move to the previous one
        - if <[currentIndex]> != <[stack].size>:
            # Store the previous location so we can check that it's clear
            - define targetLocation <player.location.center.with_y[<[stack].get[<[currentIndex].add[1]>]>].above[0.5]>
            - if <[targetLocation].is_spawnable> || <[targetLocation].material.advanced_matches[vanilla_tagged:wool_carpets|moss_carpet]>:
                - flag <player> Elevators.lastloc:<player.cmi_last_location.if_null[<player.location>]>
                - teleport <player> <[targetLocation].with_pose[<player>]>
            - else:
                - narrate "<&c>The next elevator destination is unsafe!"

        ## Attempt to Descend
        on player starts sneaking flagged:ElevatorUser:
        # Gather Definitions
        - define standing <player.standing_on.if_null[null]>
        - stop if:<[standing].equals[null]>
        - if <[standing].has_flag[Elevator]>:
            - define sourceElevator <[standing].center>
        - else if (<[standing].is_spawnable> || <[standing].material.advanced_matches[vanilla_tagged:wool_carpets|moss_carpet]>) && <[standing].below.has_flag[Elevator]>:
            - define sourceElevator <[standing].below.center>
        - else:
            - stop

        # If there is only one elevator in the stack, don't do anything
        - stop if:<[sourceElevator].chunk.flag[Elevators.<[sourceElevator].x>-<[sourceElevator].z>].size.if_null[1].equals[1]>

        # Get the elevator stack in this location
        - define stack <player.location.chunk.flag[Elevators.<[sourceElevator].x>-<[sourceElevator].z>].numerical>

        # Determine which elevator the player is standing on
        - define currentIndex <[stack].find[<[sourceElevator].y>]>

        # If there are elevators below this one, move to the previous one
        - if <[currentIndex]> != 1:
            # Store the previous location so we can check that it's clear
            - define targetLocation <player.location.center.with_y[<[stack].get[<[currentIndex].sub[1]>]>].above[0.5]>
            - if <[targetLocation].is_spawnable> || <[targetLocation].material.advanced_matches[vanilla_tagged:wool_carpets|moss_carpet]>:
                - flag <player> Elevators.lastloc:<player.cmi_last_location.if_null[<player.location>]>
                - teleport <player> <[targetLocation].with_pose[<player>]>
            - else:
                - narrate "<&c>The previous elevator destination is unsafe!"

        ## Place an Elevator
        on player places Elevator_Block:
        - define loc <context.location>
        - define material <context.material.name>
        - inject Elevator_Create

        ## Remove an Elevator
        on player breaks block location_flagged:Elevator:
        - determine passively cancelled
        - define loc <context.location>
        - define drop true
        - inject Elevator_Remove

        ## Prevent pushing elevators
        on piston extends:
        - if <context.blocks.filter[has_flag[Elevator]].size> > 0:
            - determine cancelled

        ## Prevent retracting elevators
        on piston retracts:
        - if <context.blocks.filter[has_flag[Elevator]].size> > 0:
            - determine cancelled

        ## Protect against layered snow
        on player places snow:
        - wait 1t
        - if <context.location.below.has_flag[Elevator]> && <context.location.material.level> > 1:
            - adjustblock <context.location> level:1

        ## Prevent blocks from falling when changed into a block affected by gravity
        on block falls location_flagged:Elevator:
        - determine cancelled

        ## Prevent interactable blocks from being interacted with
        on player right clicks block location_flagged:Elevator:
        - if <player.item_in_hand.material.advanced_matches[vanilla_tagged:wool_carpets|vanilla_tagged:signs|moss_carpet|snow|twisting_vines|weeping_vines|vine]>:
            - stop
        - determine cancelled

        ## Prevent Burnable Elevators from Burning
        on block burns location_flagged:Elevator:
        - determine cancelled

        ## Prevent Explodable Elevators from Exploding
        on block explodes location_flagged:Elevator:
        - determine cancelled

        ## Prevent Fadeable Elevators from Fading
        on block fades location_flagged:Elevator:
        - determine cancelled

        ## Prevent Growable Elevators from Growing
        on block grows location_flagged:Elevator:
        - determine cancelled

        ## Prevent Flammable Elevators from Igniting
        on block ignites location_flagged:Elevator:
        - determine cancelled

        ## Prevent Leaf Elevators from Decaying
        on leaves decay location_flagged:Elevator:
        - determine cancelled

        ## Prevent Elevators from being destroyed by explosion
        on block destroyed by explosion location_flagged:Elevator:
        - determine cancelled

        ## Prevent Elevators from priming
        on tnt primes location_flagged:Elevator:
        - determine cancelled

        ## Last Location Handler
        on player teleports flagged:Elevators.lastloc:
        - wait 1t
        - adjust <player> cmi_last_location:<player.flag[Elevators.lastloc]>
        - flag <player> Elevators.lastloc:!

        on server prestart:
        - flag <server.players_flagged[Elevators.lastloc]> Elevators.lastloc:!

Elevator_Create:
    type: task
    debug: false
    script:
    # Just to be safe
    - stop if:<[loc].exists.not>
    - stop if:<[material].exists.not>
    - stop if:<material[<[material]>].exists.not>
    # Increment the chunk's elevator count
    - flag <[loc].chunk> Elevators.count:++
    # Mark this specific block as an elevator
    - flag <[loc]> Elevator
    - flag <[loc]> Elevator.Material:<[material]>
    # Add this block to the elevator index
    - flag <[loc].chunk> Elevators.<[loc].center.x>-<[loc].center.z>:->:<[loc].center.y>
    # Make it face upwards
    - adjustblock <[loc]> direction:Y

Elevator_Remove:
    type: task
    debug: false
    script:
    # Just to be safe
    - stop if:<[loc].exists.not>
    - stop if:<[drop].exists.not>
    - stop if:<[drop].is_boolean.not>
    # Unmark this block as an elevator
    - flag <[loc]> Elevator:!
    # Remove this block from the elevator index
    - flag <[loc].chunk> Elevators.<[loc].center.x>-<[loc].center.z>:<-:<[loc].center.y>
    # Decrement the chunk elevator count
    - flag <[loc].chunk> Elevators.count:--
    # Remove the block
    - modifyblock <[loc]> air
    # Drop if we have to
    - drop Elevator_Block <[loc]> if:<[drop]>