CCEM_Command:
    type: command
    debug: false
    name: ccem
    description: Handles the ccem team
    usage: /ccem [add/remove/list]
    tab completions:
      1: add|remove|list
      2: <proc[ccem_tabcomplete].context[<context.args>|<player.if_null[null]>]>
    permission: poleis.admin.content
    script:
    - if <context.args.size> == 0:
        - narrate "<&b>Usage<&co> <&e>/content add/remove"
        - stop
    - if <context.args.get[1].if_null[null]> == list:
        - narrate "<&b>Content Team<&co>"
        - narrate <&e><server.players.filter[in_group[content]].parse[name].separated_by[<&nl>]>
        - stop
    - define target <server.match_player[<context.args.get[2]>].if_null[null]>
    - if <[target]> == null:
        - narrate "<&c>The player you specified doesn't exist or isn't online"
        - stop
    - choose <context.args.first>:
        - case add:
            - if <[target].in_group[content]>:
                - narrate "<&c>This player is already part of the content team"
                - stop
            - execute as_player "lp user <[target].name> group add content"
        - case remove:
            - if <[target].in_group[content].not>:
                - narrate "<&c>This player is not part of the content team"
                - stop
            - execute as_player "lp user <[target].name> group remove content"
        - default:
            - narrate "/content add/remove|list" format:usage_format

CCEM_TabComplete:
    type: procedure
    debug: false
    definitions: args|player
    script:
    - determine <empty> if:<[player].exists.not>
    - determine <empty> if:<[player].equals[null]>
    - determine <empty> if:<[args].exists.not>
    - if <[args].get[1]> == add:
        - determine <server.online_players.parse[name]>
    - else if <[args].get[1]> == remove:
        - determine <server.players.filter[in_group[ccem]].parse[name]>
    - else:
        - determine <empty>

EventWorld_Command:
    type: command
    debug: false
    name: eventworld
    description: Takes you to the event world
    usage: /eventworld
    permission: poleis.staff.eventworld
    script:
    - teleport <player> <location[-105,14,-116,Events]>
    - narrate "<&b>Teleported to the Event World"