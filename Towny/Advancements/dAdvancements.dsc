dAdvancements_Command:
    type: command
    debug: false
    name: dadvancements
    description: Manages Denizen Advancements
    usage: /dadvancements
    permission: poleis.admin.dadvancements
    tab completions:
      1: delete|grant|revoke
      2: <proc[dAdvancements_Proc]>
      3: <server.online_players.parse[name]>
    script:
    - define option <context.args.first.if_null[null]>
    - if <[option]> == null:
        - narrate "<&c>Invalid Option Specified"
        - stop
    - define target <context.args.get[2].if_null[null]>
    - define advancement denizen<&co><[target]>
    - if <[target]> == null && <server.advancement_types.filter[starts_with[denizen<&co>]].contains[<[advancement]>].not>:
        - narrate "<&c>Invalid Advancement Specified"
        - stop
    - define player <server.match_offline_player[<context.args.get[3]>].if_null[null]>
    - choose <[option]>:
        - case delete:
            - advancement id:<[target]> revoke:<server.players.filter[has_advancement[<[advancement]>]]>
            - advancement id:<[target]> delete
            - narrate "<&a>Deleted the <&b><[target]> <&a>advancement"
        - case grant:
            - if <[player]> == null:
                - narrate "<&c>Target Player doesn't exist"
                - stop
            - if <[player].has_advancement[<[advancement]>]>:
                - narrate "<&c><[player].name> already has this advancement"
                - stop
            - advancement grant:<[player]> id:<[target]>
            - narrate "<&a>Granted the <&b><[target]> <&a>advancement for <&6><[player].name>"
        - case revoke:
            - if <[player]> == null:
                - narrate "<&c>Target Player doesn't exist"
                - stop
            - if <[player].has_advancement[<[advancement]>].not>:
                - narrate "<&c><[player].name> does not have this advancement"
                - stop
            - advancement revoke:<[player]> id:<[target]>
            - narrate "<&a>Revoked the <&b><[target]> <&a>advancement for <&6><[player].name>"


dAdvancements_Proc:
    type: procedure
    debug: false
    script:
    - foreach <server.advancement_types.filter[starts_with[denizen<&co>]]> as:advancement:
        - define list:->:<[advancement].after[denizen<&co>]>
    - determine <[list]>