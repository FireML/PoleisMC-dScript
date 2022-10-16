Boost_Handler:
    type: world
    debug: false
    events:
        on player joins:
        # Define Values for Later Use
        - define xptime <server.flag_expiration[xpboost].from_now.formatted.if_null[1s]>
        - define incometime <server.flag_expiration[incomeboost].from_now.formatted.if_null[1s]>
        - define xpboost <server.flag[xpboost].if_null[0]>
        - define incomeboost <server.flag[incomeboost].if_null[0]>

        # Check if the server has an active XP Boost and that the player has not recieved the boost already
        - if <server.has_flag[xpboost]> && <player.has_flag[xpredeemed].not>:
            # Flag the player with the boost and let the server know they have redeemed it
            - flag <player> xpboost:+:<[xpboost]> expire:<[xptime]>
            - flag <player> xpredeemed expire:<[xptime]>
            # Create a bossbar with the player's current boost percentage
            #- if <player.bossbar_ids.contains[XPBoost-<player.uuid>]>:
                #- bossbar update XPBoost-<player.uuid> "title:<&b>XPBoost - <player.flag[XPBoost]><&pc>"
            #- else:
                #- bossbar create XPBoost-<player.uuid> "title:<&b>XPBoost - <player.flag[XPBoost]><&pc>" players:<player>
        #- if <server.current_bossbars.contains[XPBoost-<player.uuid>]>:
            #- bossbar update XPBoost-<player.uuid> players:<player>

        # Check if the server has an active Income Boost and that the player has not recieved the boost already
        - if <server.has_flag[incomeboost]> && <player.has_flag[incomeredeemed].not>:
            # Flag the player with the boost and let the server know they have redeemed it
            - flag <player> incomeboost:+:<[incomeboost]> expire:<[incometime]>
            - flag <player> incomeredeemed expire:<[incometime]>

        on jobs player earns money for job priority:1:
        - if <player.has_flag[incomeboost]>:
            - if <player.flag[incomeboost]> >= 100:
                - determine MONEY:<context.money.mul[2]>
            - else:
                - determine MONEY:<context.money.mul[1.<player.flag[incomeboost]>]>

        on jobs player earns exp for job priority:1:
        - if <player.has_flag[xpboost]>:
            - if <player.flag[xpboost]> >= 100:
                - determine EXP:<context.experience.mul[2]>
            - else:
                - determine EXP:<context.experience.mul[1.<player.flag[xpboost]>]>