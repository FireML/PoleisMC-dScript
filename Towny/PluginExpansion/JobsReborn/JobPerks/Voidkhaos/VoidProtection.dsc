VoidKhaos_Void_Handler:
    type: world
    debug: false
    events:
        on player damaged permission:poleis.jobperk.voidkhaos.1:
        - if <context.cause> == void:
            - teleport <player> <server.flag[ResourceEvacuation]>
            - narrate "<&color[#72017a]>VoidKhaos <&7>» <&color[#87CEEB]>Protected you from the void"