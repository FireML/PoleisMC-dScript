Voidkhaos_Void_Handler:
    type: world
    debug: false
    events:
        on player damaged permission:poleis.jobperk.voidkhaos.1:
        - if <context.cause> == void:
            - teleport <player> <server.flag[ResourceEvacuation]>
            - narrate "<&color[#FFC0CB]>Voidkhaos <&7>» <&a>Protected you from the void"