MapCommand:
    type: command
    name: map
    description: Does something
    usage: /map [id]
    permission: cmd.for.rin
    script:
    - give filled_map[map=<context.args.get[1].if_null[0]>]