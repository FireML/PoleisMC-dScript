#Kits_Command:
#    type: command
#    debug: false
#    name: kits
#    description: Allows the player to redeem kits
#    usage: /kits
#    tab completions:
#      1: unpack
#    aliases:
#    - kit
#    - kitopen
#    permission: poleis.user.kits
#    script:
#    - choose <context.args.first.if_null[null]>:
#        - case unpack:
#            - if <player.has_flag[kits.unpack].not>:
#                - flag <player> kits.unpack
#                - narrate "<&a>Enabled Kit Unpacking"
#            - else:
#                - flag <player> kits.unpack:!
#                - narrate "<&c>Disabled Kit Unpacking"
#        - default:
#            - inventory open destination:Kit_GUI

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