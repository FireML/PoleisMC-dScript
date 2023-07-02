ScriptCounter:
    type: world
    debug: false
    events:
        after plugins|pl command permission:bukkit.command.plugins:
        - if <context.command.equals_case_sensitive[pl]> || <context.command.equals_case_sensitive[plugins]>:
            - narrate "<&f>Denizen Scripts (<util.scripts.size>)<&co> <&a>This is a count only. Listing them all would fill your chat box"
        on reload scripts:
        - announce to_ops "<&7><&o><&lb>Server<&co> Denizen Scripts Reloaded<&rb>"    