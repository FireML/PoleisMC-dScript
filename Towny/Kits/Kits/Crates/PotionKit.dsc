Potion_Kit:
    type: item
    debug: false
    material: player_head
    display name: <&c><&l>Potion Kit
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvYjJjNmI1N2IyZDBlNzc4YjEzOWViY2Q1MTg4MTZlNGJkMGFlYWVjZGFhMDk0NGJiM2ZlZjZmZjdlMWYzZDJmMSJ9fX0=

    contents:
    - glass_bottle[quantity=6]
    - gunpowder[quantity=2]
    - redstone[quantity=2]
    - glowstone_dust[quantity=2]
    - nether_wart[quantity=2]
    - blaze_powder[quantity=2]
    - brewing_stand
    lore:
    - <&d>Left Click to Preview
    - <&d>Right Click to Claim
    flags:
        Contents: <script.data_key[contents]>
