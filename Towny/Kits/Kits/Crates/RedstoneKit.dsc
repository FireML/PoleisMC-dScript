Redstone_Kit:
    type: item
    debug: false
    material: player_head
    display name: <&c><&l>Redstone Kit
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvNWFjMTVkZWMyODYyYzUyN2E1NTVmODQxZjRiM2U0ZDhhNjdiOWJlZDI5Y2I3MzQzN2M2ZTQwZjcyMDNmMGE4OSJ9fX0=

    contents:
    - sculk_sensor
    - cobblestone[quantity=24]
    - redstone[quantity=16]
    - quartz[quantity=4]
    - iron_ingot[quantity=2]
    - slime_ball
    lore:
    - <&d>Left Click to Preview
    - <&d>Right Click to Claim
    flags:
        Contents: <script.data_key[contents]>
