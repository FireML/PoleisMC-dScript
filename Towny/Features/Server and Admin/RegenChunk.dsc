RegenCommand:
    type: command
    debug: false
    name: regenchunk
    description: Does something
    usage: /regenchunk
    permission: poleis.admin.regenchunk
    script:
    - if <player.has_flag[regenconfirm]>:
        - flag <player> regenconfirm:!
        - adjust <player.location.chunk> regenerate
        - narrate "<&color[#87CEEB]>Chunk Regenerated"
    - else:
        - flag <player> regenconfirm expire:5s
        - narrate "<&c>Type the command again within 5 seconds to confirm."