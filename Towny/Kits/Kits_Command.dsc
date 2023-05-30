Kits_Command:
    type: command
    debug: false
    name: kits
    description: Allows the player to redeem kits
    usage: /kits
    tab completions:
      1: unpack
      2: unpack|unpackconfirm
    aliases:
    - kit
    - kitopen
    permission: poleis.user.kits
    script:
    - if <context.args.is_empty>:
        - inventory open destination:Kit_GUI
    - choose <context.args.first>:
        - case unpack:
            - if <player.has_flag[kits.unpack].not>:
                - flag <player> kits.unpack
                - narrate "<&a>Enabled Kit Unpacking"
            - else:
                - flag <player> kits.unpack:!
                - narrate "<&c>Disabled Kit Unpacking"
        - default:
            - narrate "<&a>Usage<&co> <&b>/<context.alias> unpack"