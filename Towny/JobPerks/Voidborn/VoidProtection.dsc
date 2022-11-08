Voidborn_VoidHandler:
    type: world
    debug: false
    events:
        on player damaged permission:poleis.jobperk.voidborn.voidprotect:
        - if <context.cause> == void:
            - teleport <player> <server.flag[ResourceEvacuation]>
            - narrate "<&color[#FFC0CB]>Voidborn <&7>» <&a>Protected you from the void"