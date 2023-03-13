## ShulkerDefense
## Written by FireML (13/03/2023)

VoidKhaos_ShulkerDefense_Command:
    type: command
    name: shulkerdefense
    description: Strips all logs inside your inventory
    usage: /shulkerdefense
    permission: poleis.jobperk.voidkhaos.2
    permission message: <&c>Sorry, you can't use this command until you are <&e>Tekton Level 75.
    script:
    - if <player.has_flag[shulkerdefense]>:
        - flag <player> shulkerdefense:!
        - narrate "<&color[#72017a]>VoidKhaos <&7>» <&c>Disabled Shulker Defense"
    - else:
        - flag <player> shulkerdefense
        - narrate "<&color[#72017a]>VoidKhaos <&7>» <&a>Enabled Shulker Defense"
    
VoidKhaos_ShulkerDefense_Handler:
    type: world
    events:
        on player potion effects added flagged:shulkerdefense effect:levitation cause:attack:
        - if <util.random.int[1].to[2]> == 1:
            - determine cancelled