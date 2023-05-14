PotionKit_Cache:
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
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvYjJjNmI1N2IyZDBlNzc4YjEzOWViY2Q1MTg4MTZlNGJkMGFlYWVjZGFhMDk0NGJiM2ZlZjZmZjdlMWYzZDJmMSJ9fX0=

PotionKit_Cache_Handler:
    type: world
    debug: false
    events:
        on player right clicks block with:PotionKit_Cache using:hand:
        - determine passively cancelled
        - take iteminhand quantity:1
        - define reward <script[PotionKit_Cache_Items].data_key[items].random>
        - if <[reward].starts_with[command<&co>]>:
            - execute as_server "<[reward].after[command<&co>].after[<&dq>].before[<&dq>].replace[{player}].with[<player.name>]>"
        - else:
            - give <[reward]>

PotionKit_Cache_Items:
    type: data
    debug: false
    items:
    - glass_bottle[quantity=6]
    - gunpowder[quantity=2]
    - redstone[quantity=2]
    - glowstone_dust[quantity=2]
    - nether_wart[quantity=2]
    - brewing_stand