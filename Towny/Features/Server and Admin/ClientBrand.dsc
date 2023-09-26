ClientBrand_Command:
    type: command
    debug: false
    name: clientbrand
    description: Check's a player's client brand
    usage: /clientbrand [target]
    permission: poleis.staff.clientbrand
    script:
    ## Obtaining Target
    - if <context.args.is_empty> || <server.match_offline_player[<context.args.get[1]>].exists.not>:
        - define target <player> if:<player.exists>
    - else:
        - define target <server.match_offline_player[<context.args.get[1]>]>
    - stop if:<[target].exists.not>
    ## Messages
    - if <[target].is_online>:
        - narrate "<proc[servername]> <&color[#87ceeb]><[target].name>'s client brand is: <&6><[target].client_brand>"
    - else:
        - narrate "<proc[servername]> <&c>Target is not online."