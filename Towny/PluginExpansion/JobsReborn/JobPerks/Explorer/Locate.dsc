# The warmup and cooldown is handled with CMI.

Locate_Command:
    type: command
    debug: false
    name: locate
    description: Allows players to locate unexplored structures.
    usage: /locate [structure]
    tab completions:
      1: <server.structure_types>
    permission: poleis.jobperk.explorer.1
    permission message: <&c>Sorry, you can't use this command until you are <&e>Explorer Level 50.
    script:
    - define structure <context.args.get[1].if_null[null]>
    - if <server.structure_types.contains[<[structure]>].not>:
        - narrate "<proc[ServerName]> <&c>Invalid structure specified."
        - stop
    - define loc <player.location.find.unexplored_structure[<[structure]>].within[3000].if_null[null]>
    - if <[loc].equals[null]> || <proc[insideworldborder].context[<[loc].world>|<[loc]>].not>:
        - narrate "<proc[ServerName]> <&c>Could not find an unexplored <[structure]> within 3000 blocks."
        - stop
    - chunkload <[loc].chunk> duration:5s
    - teleport <player> <[loc].highest.above>