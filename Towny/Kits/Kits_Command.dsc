KitUnpack_Command:
    type: command
    debug: false
    name: kitunpack
    description: Toggle unpacking of Kits
    usage: /kitunpack
    script:
    - if <player.has_flag[kits.unpack].not>:
        - flag <player> kits.unpack
        - narrate "<&a>Enabled Kit Unpacking"
    - else:
        - flag <player> kits.unpack:!
        - narrate "<&c>Disabled Kit Unpacking"