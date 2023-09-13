TempFly_Handler:
    type: world
    debug: false
    events:
        on delta time secondly:
        - foreach <server.online_players> as:__player:
            - if <player.is_flying.not> || <player.gamemode.equals[survival].not> || <player.is_cmi_vanished>:
                - if <server.current_bossbars.contains[tempfly-<player.uuid>]>:
                    - bossbar remove tempfly-<player.uuid>
            - inject tempfly_removalcheck if:<player.is_flying>
        on player toggles flying:
        - inject tempfly_removalcheck
        on player damaged by fall flagged:tempfly.nodamage:
        - flag <player> tempfly.nodamage:!
        - determine cancelled
        on player death flagged:tempfly.nodamage:
        - flag <player> tempfly.nodamage:!
        after player join:
        - define oldTime <placeholder[cmi_user_flightcharge].player[<player>].round_down>
        - stop if:<[oldTime].equals[0]>
        - stop if:<[oldTime].equals[]>
        - execute as_server "cmi flightcharge set <player.name> 0"
        - flag <player> tempfly.time:<[oldTime]>
        on script reload:
        - foreach <server.online_players> as:__player:
            - define oldTime <placeholder[cmi_user_flightcharge].player[<player>].round_down>
            - stop if:<[oldTime].equals[0]>
            - stop if:<[oldTime].equals[]>
            - execute as_server "cmi flightcharge set <player.name> 0"
            - flag <player> tempfly.time:<[oldTime]>

## Check to remove time
## This needs to be injected or it will not work
TempFly_RemovalCheck:
    type: task
    debug: false
    script:
    - stop if:<player.exists.not>
    - stop if:<player.has_permission[poleis.user.tempfly.bypass]>
    - stop if:<player.gamemode.equals[survival].not>
    - stop if:<player.is_cmi_vanished>
    - flag <player> tempfly.time:--
    - if <player.flag[tempfly.time].if_null[0]> <= 0:
        - flag <player> tempfly.nodamage if:<player.is_flying>
        - adjust <player> can_fly:false
        - narrate "<proc[servername]> <&c>You have no more flight time!"
        - flag <player> tempfly.time:0
        - stop
    - define duration <duration[<player.flag[tempfly.time].if_null[0]>].formatted>
    - define progress <player.flag[tempfly.time].if_null[0].div[5000]>
    - bossbar tempfly-<player.uuid> "title:<&color[#87CEEB]>Flight Time Remaining<&co> <&6><duration[<player.flag[tempfly.time].if_null[0]>].formatted>" progress:<[progress]> color:red style:SEGMENTED_10

TempFly_CanFly:
    type: procedure
    debug: false
    definitions: __player
    script:
    - determine false if:<player.exists.not>
    - if <player.flag[tempfly.time].if_null[0]> <= 0 && <player.in_group[deity].not>:
        - determine false
    - determine false if:<player.flag[tempfly.time].if_null[0].is_less_than_or_equal_to[0]>
    - determine true