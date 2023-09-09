# AntiFly - Disables flight in certain worlds
# Written by FireML (05/10/2022)

## Config Start ##

AntiFly_Data:
    type: data
    debug: false
    # Specify the worlds to disable flight in here.
    Disabled_Worlds:
    - Resource_nether
    - Resource_the_end
    - Kingdoms_nether
    - Events

## Config End ##

AntiFly_Handler:
    type: world
    debug: false
    events:
        after player changes world:
        - if <script[AntiFly_Data].data_key[Disabled_Worlds].contains[<context.destination_world.name>]>:
            - bossbar create flywarn-<player.uuid> players:<player> "title:<&c>Flight is disabled in this world!" color:red
            - title "title:<&d>AntiFly" "subtitle:<&c>Flight is disabled in this world!"
        - else:
            - if <server.current_bossbars.contains[flywarn-<player.uuid>]>:
                - bossbar remove flywarn-<player.uuid>
        - if <proc[AntiFly_DisabledLand_Proc].context[<player>]>:
            - adjust <player> can_fly:false
            - narrate "<proc[ServerName]> <&c>Your flight was disabled."
        on player toggles flying:
        - if <proc[AntiFly_DisabledLand_Proc].context[<player>]>:
            - narrate "<proc[ServerName]> <&c>Flight is disabled in this world!"
            - adjust <player> can_fly:false
            - determine cancelled
        after settlements land exit:
        - define __player <context.resident.player>
        - if <proc[AntiFly_DisabledLand_Proc].context[<player>]>:
            - bossbar create <player.uuid>FlightDisable color:RED progress:1 "title:<&c>Flight will be disabled in 5 Seconds"
            - playsound <player.location> sound:BLOCK_DISPENSER_DISPENSE
            - wait 1s
            - if <proc[AntiFly_DisabledLand_Proc].context[<player>].not>:
                - bossbar remove <player.uuid>FlightDisable
                - stop
            - bossbar update <player.uuid>FlightDisable color:RED progress:0.8 "title:<&c>Flight will be disabled in 4 Seconds"
            - playsound <player.location> sound:BLOCK_DISPENSER_DISPENSE
            - wait 1s
            - if <proc[AntiFly_DisabledLand_Proc].context[<player>].not>:
                - bossbar remove <player.uuid>FlightDisable
                - stop
            - bossbar update <player.uuid>FlightDisable color:RED progress:0.6 "title:<&c>Flight will be disabled in 3 Seconds"
            - playsound <player.location> sound:BLOCK_DISPENSER_DISPENSE
            - wait 1s
            - if <proc[AntiFly_DisabledLand_Proc].context[<player>].not>:
                - bossbar remove <player.uuid>FlightDisable
                - stop
            - bossbar update <player.uuid>FlightDisable color:RED progress:0.4 "title:<&c>Flight will be disabled in 2 Seconds"
            - playsound <player.location> sound:BLOCK_DISPENSER_DISPENSE
            - wait 1s
            - if <proc[AntiFly_DisabledLand_Proc].context[<player>].not>:
                - bossbar remove <player.uuid>FlightDisable
                - stop
            - bossbar update <player.uuid>FlightDisable color:RED progress:0.2 "title:<&c>Flight will be disabled in 1 Seconds"
            - playsound <player.location> sound:BLOCK_DISPENSER_DISPENSE
            - wait 1s
            - if <proc[AntiFly_DisabledLand_Proc].context[<player>].not>:
                - bossbar remove <player.uuid>FlightDisable
                - stop
            - adjust <player> can_fly:false
            - bossbar remove <player.uuid>FlightDisable

AntiFly_DisabledLand_Proc:
    type: procedure
    debug: false
    definitions: __player
    script:
    - define state <player.resident.land.settlement.state.if_null[null]>
    - define world <player.world.name>
    - if <player.is_cmi_vanished.not> && <player.gamemode> == survival && <script[AntiFly_Data].data_key[Disabled_Worlds].contains[<[world]>]> && <player.has_permission[poleis.antifly.bypass.<[world]>].not> && <player.can_fly> && <[state].equals[Kingdom].not>:
        - determine true
    - determine false