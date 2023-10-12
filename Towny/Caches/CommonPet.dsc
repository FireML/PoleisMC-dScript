CommonPet_Cache:
    type: item
    debug: false
    material: player_head
    display name: <&a>Common Pet Cache
    lore:
    - <empty>
    - <&d>Right Click to Open
    flags:
      PreventPlace: true
      PreventEquip: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvMTA3YzY5ODk5Y2Q5NjZhNmMxNGQyYTk3NGE0NTYxMmI2MzQ2YmI2NDc4YzVkZTI3MzE1MzZlZjE5MmZjMjcyMyJ9fX0=

CommonPet_Cache_Handler:
    type: world
    debug: false
    events:
        on player right clicks block with:CommonPet_Cache using:hand:
        - determine passively cancelled
        - take iteminhand quantity:1
        - define reward <script[CommonPet_Cache_Items].data_key[items].random>
        - if <[reward].starts_with[command<&co>]>:
            - execute as_server "<[reward].after[command<&co>].after[<&dq>].before[<&dq>].replace[{player}].with[<player.name>]>"
        - else:
            - if <player.inventory.can_fit[<[reward]>]>:
                - give <[reward]>
            - else:
                - drop <[reward]> <player.location>

CommonPet_Cache_Items:
    type: data
    debug: false
    items:
    - command:"ecopets giveegg {player} pandora"
    - command:"ecopets giveegg {player} hugo"
    - command:"ecopets giveegg {player} buttercup"
    - command:"ecopets giveegg {player} cozmo"
    - command:"ecopets giveegg {player} sunbeam"
    - command:"ecopets giveegg {player} chaos"
    - command:"ecopets giveegg {player} yaka"
    - command:"ecopets giveegg {player} bella"
    - command:"ecopets giveegg {player} twinkles"
    - command:"ecopets giveegg {player} tipper"
    - command:"ecopets giveegg {player} whispy"
    - command:"ecopets giveegg {player} buzzy"
    - command:"ecopets giveegg {player} sizzle"
    - command:"ecopets giveegg {player} flourescent"
    - command:"ecopets giveegg {player} squiggles"