RarePet_Cache:
    type: item
    debug: false
    material: player_head
    display name: <&9>Rare Pet Cache
    lore:
    - <empty>
    - <&d>Right Click to Open
    flags:
      PreventPlace: true
      PreventEquip: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvY2M5YWJhZjg0ZDU2NjhmYjM1ZmM3NDc0YzkxYTgyZWIyOTBhNzY5ZTlkNmI3MWYzNWE0MGM1ZWNmNWFiZjc3NyJ9fX0=

RarePet_Cache_Handler:
    type: world
    debug: false
    events:
        on player right clicks block with:RarePet_Cache using:hand:
        - determine passively cancelled
        - take iteminhand quantity:1
        - define reward <script[RarePet_Cache_Items].data_key[items].random>
        - if <[reward].starts_with[command<&co>]>:
            - execute as_server "<[reward].after[command<&co>].after[<&dq>].before[<&dq>].replace[{player}].with[<player.name>]>"
        - else:
            - if <player.inventory.can_fit[<[reward]>]>:
                - give <[reward]>
            - else:
                - drop <[reward]> <player.location>

RarePet_Cache_Items:
    type: data
    debug: false
    items:
    - command:"ecopets giveegg {player} grizzly"
    - command:"ecopets giveegg {player} frisco"
    - command:"ecopets giveegg {player} xion"
    - command:"ecopets giveegg {player} meadow"
    - command:"ecopets giveegg {player} flippy"
    - command:"ecopets giveegg {player} rico"
    - command:"ecopets giveegg {player} zorro"
    - command:"ecopets giveegg {player} violet"
    - command:"ecopets giveegg {player} light"
    - command:"ecopets giveegg {player} smiley"
    - command:"ecopets giveegg {player} speedy"