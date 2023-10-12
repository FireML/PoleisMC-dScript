LegendaryPet_Cache:
    type: item
    debug: false
    material: player_head
    display name: <&b>Legendary Pet Cache
    lore:
    - <empty>
    - <&d>Right Click to Open
    flags:
      PreventPlace: true
      PreventEquip: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvMjQ0MzkzZWQ2ZTE1MmJjYzA2MGNjYWQxM2U4ZTljMDEzYTY1ZTQ0YzdiNzAyNjRiNWIyMjgyZWZkMjI0NmFlMyJ9fX0=

LegendaryPet_Cache_Handler:
    type: world
    debug: false
    events:
        on player right clicks block with:LegendaryPet_Cache using:hand:
        - determine passively cancelled
        - take iteminhand quantity:1
        - define reward <script[LegendaryPet_Cache_Items].data_key[items].random>
        - if <[reward].starts_with[command<&co>]>:
            - execute as_server "<[reward].after[command<&co>].after[<&dq>].before[<&dq>].replace[{player}].with[<player.name>]>"
        - else:
            - if <player.inventory.can_fit[<[reward]>]>:
                - give <[reward]>
            - else:
                - drop <[reward]> <player.location>

LegendaryPet_Cache_Items:
    type: data
    debug: false
    items:
    - command:"ecopets giveegg {player} tux"
    - command:"ecopets giveegg {player} gasby"
    - command:"ecopets giveegg {player} snek"
    - command:"ecopets giveegg {player} fluffy"
    - command:"ecopets giveegg {player} captianduckbeard"
    - command:"ecopets giveegg {player} butterscotch"
    - command:"ecopets giveegg {player} butterscotch"
    - command:"ecopets giveegg {player} lapis"
    - command:"ecopets giveegg {player} lapis"
    - command:"ecopets giveegg {player} turbo"
    - command:"ecopets giveegg {player} turbo"
    - command:"ecopets giveegg {player} vito"
    - command:"ecopets giveegg {player} vito"
    - command:"ecopets giveegg {player} tucker"
    - command:"ecopets giveegg {player} tucker"
    - command:"ecopets giveegg {player} bob"
    - command:"ecopets giveegg {player} bob"
    - command:"ecopets giveegg {player} bob"
    - command:"ecopets giveegg {player} watchman"
    - command:"ecopets giveegg {player} watchman"
    - command:"ecopets giveegg {player} watchman"
    - command:"ecopets giveegg {player} ancient"
    - command:"ecopets giveegg {player} ancient"
    - command:"ecopets giveegg {player} ancient"