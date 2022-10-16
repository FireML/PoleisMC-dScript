ContentCommand:
    type: command
    debug: false
    name: content
    description: Handles the content team
    usage: /content add|remove|list
    tab completions:
      1: add|remove|list
      2: <context.args.get[1].equals[add].if_true[<server.online_players.parse[name]>].if_false[<context.args.get[1].equals[remove].if_true[<server.players.filter[in_group[content]].parse[name]>].if_false[<empty>]>]>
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
            - narrate "<&b>Usage<&co> <&e>/content add/remove|list"

ContentModeCommand:
    type: command
    debug: false
    name: contentmode
    description: Gives you the content team permissions
    usage: /contentmode
    permission: poleis.staff.contentmode
    script:
    - if <player.world.name> !=  Events:
        - narrate "<&c>This can only be used in the Event World"
        - stop
    - if <player.has_flag[contentmode]>:
        - flag <player> contentmode:!
        - adjust <player> gamemode:survival
        - narrate "<&b>Left Content Mode"
    - else:
        - flag <player> contentmode
        - adjust <player> gamemode:creative
        - narrate "<&b>Entered Content Mode"

ContentModeHandler:
    type: world
    debug: false
    events:
        on player changes world from Events:
        - if <player.has_flag[contentmode]>:
            - group remove content
            - adjust <player> gamemode:survival
            - narrate "<&b>Left content mode"

EventWorldCommand:
    type: command
    debug: false
    name: eventworld
    description: Takes you to the event world
    usage: /eventworld
    permission: poleis.staff.eventworld
    script:
    - teleport <player> <location[-105,14,-116,Events]>
    - narrate <&b>Teleported to the Event World
