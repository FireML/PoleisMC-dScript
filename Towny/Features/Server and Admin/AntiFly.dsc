# AntiFly - Disables flight in certain worlds
# Written by FireML (05/10/2022)

## Config Start ##

AntiFlyData:
    type: data
    debug: false
    # Specify the worlds to disable flight in here.
    Disabled_Worlds:
    - Resource_nether
    - Resource_the_end
    - Kingdoms_nether
    - Events

## Config End ##

AntiFlyHandler:
    type: world
    debug: false
    events:
        on player changes world:
        - define world <context.destination_world.name>
        - if <script[AntiFlyData].data_key[Disabled_Worlds].contains[<[world]>]> && <player.has_permission[poleis.antifly.bypass.<context.destination_world.name>].not> && <player.can_fly>:
            - adjust <player> can_fly:false
            - narrate "<server.flag[ServerName]> <&7>» <&c>Your flight was disabled."
        on player starts flying:
        - if <script[AntiFlyData].data_key[Disabled_Worlds].contains[<player.world.name>]> && <player.has_permission[poleis.antifly.bypass.<player.world.name>].not>:
            - adjust <player> can_fly:false
            - narrate "<server.flag[ServerName]> <&7>» <&c>Flight is disabled in this world!"
        on fly command:
        - if <context.source_type> !=  PLAYER:
            - stop
        - if <script[AntiFlyData].data_key[Disabled_Worlds].contains[<player.world.name>]> && <player.has_permission[poleis.antifly.bypass.<player.world.name>].not>:
            - narrate "<server.flag[ServerName]> <&7>» <&c>Flight is disabled in this world!"
            - determine fulfilled
        on cmi command:
        - if <context.source_type> !=  PLAYER:
            - stop
        - if <script[AntiFlyData].data_key[Disabled_Worlds].contains[<player.world.name>]> && <player.has_permission[poleis.antifly.bypass.<player.world.name>].not> && <context.args.get[1]> == fly:
            - narrate "<server.flag[ServerName]> <&7>» <&c>Flight is disabled in this world!"
            - determine fulfilled
