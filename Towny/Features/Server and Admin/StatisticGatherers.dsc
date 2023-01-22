## All commands inside this file should only be executed by PoleisEventListener.
FishAdd_Command:
    type: command
    debug: false
    name: fishadd
    description: Counts EMF Fish Caught
    usage: /fishadd [player]
    permission: poleis.console.fishadd
    script:
    - if <context.source_type> != server:
        - stop
    - define target <server.match_offline_player[<context.args.first>].if_null[null]>
    - if <[target]> != null:
        - flag <[target]> FishCaught:++