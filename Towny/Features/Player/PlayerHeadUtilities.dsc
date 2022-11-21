PlayerHeadCommand:
    type: command
    debug: false
    name: playerhead
    description: Allows you to handle player heads
    usage: /playerhead [lock/update]
    tab completions:
      1: lock|update
    permission: poleis.user.playerhead
    script:
    - if <context.args.size> == 0:
        - narrate "<server.flag[ServerName]> <&7>» <&b>Usage<&co> <&e>/playerhead lock/update"
        - stop
    - if <player.item_in_hand.material.name> != player_head:
        - narrate "<server.flag[ServerName]> <&7>» <&c>You must hold a player head to use this command"
        - stop
    - choose <context.args.first>:
        - case lock:
            - define skinuser <server.match_offline_player[<player.item_in_hand.skull_skin.after_last[|]>].if_null[null]>
            - if <[skinuser]> == null:
                - narrate "<server.flag[ServerName]> <&7>» <&c>This head doesn't belong to a player."
                - stop
            - if <player.item_in_hand.has_flag[LockedHead]>:
                - inventory flag slot:hand LockedHead:!
                - narrate "<server.flag[ServerName]> <&7>» <&a>This head is no longer locked."
            - else:
                - inventory flag slot:hand LockedHead
                - narrate "<server.flag[ServerName]> <&7>» <&a>This head is now locked."
        - case update:
            - if <player.item_in_hand.has_flag[LockedHead]>:
                - narrate "<server.flag[ServerName]> <&7>» <&c>This head is locked. You cannot update it."
                - stop
            - define skinuser <server.match_offline_player[<player.item_in_hand.skull_skin.after_last[|]>].if_null[null]>
            - if <[skinuser]> == null:
                - narrate "<server.flag[ServerName]> <&7>» <&c>This head doesn't belong to a player."
                - stop
            - inventory adjust slot:hand skull_skin:<[skinuser].name>
            - narrate "<server.flag[ServerName]> <&7>» <&a>Successfully updated this head's skin"
        - default:
            - narrate "<server.flag[ServerName]> <&7>» <&b>Usage<&co> <&e>/playerhead lock/update"