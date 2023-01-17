ScriptCounter:
    type: world
    debug: false
    events:
        after plugins|pl command permission:bukkit.command.plugins:
        - narrate "<&f>Denizen Scripts (<util.scripts.size>)<&co> <&a>This is a count only. Listing them all would fill your chat box"