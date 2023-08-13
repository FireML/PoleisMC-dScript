MapCommand:
    type: command
    debug: false
    name: map
    description: Does something
    usage: /map [id]
    permission: cmd.for.rin
    script:
    - give filled_map[map=<context.args.get[1].if_null[0]>]

FixFrameCommand:
    type: command
    debug: false
    name: fixframe
    description: Does something
    usage: /fixframe
    permission: cmd.for.rin
    script:
    - define entities <player.location.find_entities[item_frame].within[20]>
    - adjust <[entities]> fixed:true
    - adjust <[entities]> invulnerable:true
    - narrate "<&color[#87ceeb]>Fixed (Cannot be modified) all item frames in a 20 block radius"

UnFixFrameCommand:
    type: command
    debug: false
    name: unfixframe
    description: Does something
    usage: /unfixframe
    permission: cmd.for.rin
    script:
    - define entities <player.location.find_entities[item_frame].within[20]>
    - adjust <[entities]> fixed:false
    - adjust <[entities]> invulnerable:false
    - narrate "<&color[#87ceeb]>Unfixed (Can be modified) all item frames in a 20 block radius"