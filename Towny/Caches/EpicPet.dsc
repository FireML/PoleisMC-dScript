EpicPet_Cache:
    type: item
    debug: false
    material: player_head
    display name: <&d>Epic Pet Cache
    lore:
    - <empty>
    - <&d>Right Click to Open
    flags:
      PreventPlace: true
      PreventEquip: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvNjNiYmFmZmJkOTgxNWQwYzRmZDAxMTMyNjM0ZTYxZmEyYjgyMWI0MDdjNGY1MWI0NGE1MGRhOWYxZWMyMDA4NCJ9fX0=

EpicPet_Cache_Handler:
    type: world
    debug: false
    events:
        on player right clicks block with:EpicPet_Cache using:hand:
        - determine passively cancelled
        - take iteminhand quantity:1
        - define reward <script[EpicPet_Cache_Items].data_key[items].random>
        - if <[reward].starts_with[command<&co>]>:
            - execute as_server "<[reward].after[command<&co>].after[<&dq>].before[<&dq>].replace[{player}].with[<player.name>]>"
        - else:
            - if <player.inventory.can_fit[<[reward]>]>:
                - give <[reward]>
            - else:
                - drop <[reward]> <player.location>

EpicPet_Cache_Items:
    type: data
    debug: false
    items:
    - command:"ecopets giveegg {player} chiki"
    - command:"ecopets giveegg {player} bubbles"
    - command:"ecopets giveegg {player} grim"
    - command:"ecopets giveegg {player} spidey"
    - command:"ecopets giveegg {player} bandit"
    - command:"ecopets giveegg {player} benji"
    - command:"ecopets giveegg {player} benji"
    - command:"ecopets giveegg {player} valinto"
    - command:"ecopets giveegg {player} valinto"
    - command:"ecopets giveegg {player} charisma"
    - command:"ecopets giveegg {player} charisma"
    - command:"ecopets giveegg {player} thor"
    - command:"ecopets giveegg {player} thor"
    - command:"ecopets giveegg {player} cujo"
    - command:"ecopets giveegg {player} cujo"
    - command:"ecopets giveegg {player} spooks"
    - command:"ecopets giveegg {player} spooks"
    - command:"ecopets giveegg {player} spooks"
    - command:"ecopets giveegg {player} horns"
    - command:"ecopets giveegg {player} horns"
    - command:"ecopets giveegg {player} horns"
    - command:"ecopets giveegg {player} ghostly"
    - command:"ecopets giveegg {player} ghostly"
    - command:"ecopets giveegg {player} ghostly"