Blacksmith_VoidHandler:
    type: world
    events:
        on player damaged by void permission:poleis.jobperk.voidprotect:
        - teleport <player> <server.flag[ResourceEvacuation]>
        - narrate "<&color[#FFC0CB]>Voidborn <&7>» <&a>Protected you from the void"