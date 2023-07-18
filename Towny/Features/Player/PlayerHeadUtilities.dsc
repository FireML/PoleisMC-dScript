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
        - narrate "/playerhead lock/update" format:usage_format
        - stop
    - if <player.item_in_hand.material.name> != player_head:
        - narrate "<server.flag[ServerName]> <&7>» <&c>You must hold a player head to use this command"
        - stop
    - define skinuser <server.match_offline_player[<player.item_in_hand.skull_skin.after_last[|]>].if_null[null]>
    - if <[skinuser]> == null:
       - narrate "<server.flag[ServerName]> <&7>» <&c>This head doesn't belong to a player."
       - stop
    - choose <context.args.first>:
        - case lock:
            - if <player.item_in_hand.has_flag[LockedHead]>:
                - inventory flag slot:hand LockedHead:!
                - narrate "<server.flag[ServerName]> <&7>» <&color[#87CEEB]>This head is no longer locked."
            - else:
                - inventory flag slot:hand LockedHead
                - narrate "<server.flag[ServerName]> <&7>» <&color[#87CEEB]>This head is now locked."
        - case update:
            - if <player.item_in_hand.has_flag[LockedHead]>:
                - narrate "<server.flag[ServerName]> <&7>» <&c>This head is locked. You cannot update it."
                - stop
            - inventory adjust slot:hand skull_skin:<[skinuser].name>
            - narrate "<server.flag[ServerName]> <&7>» <&color[#87CEEB]>Successfully updated this head's skin"
        - default:
            - narrate "/playerhead lock/update" format:usage_format