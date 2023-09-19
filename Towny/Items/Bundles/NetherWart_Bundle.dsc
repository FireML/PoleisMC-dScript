NetherWartBundle_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Nether Wart Bundle
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvZGQwMGJhOGMwM2ZjNmU0ZTY5YmU1MjQ4Y2MyYzA1OTIzOTBmMDUyZjY0ZDgyNWQzNTRkNTU5NmE1N2EyNzE2MCJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - nether_wart|nether_wart|nether_wart
            - nether_wart|nether_wart|nether_wart
            - nether_wart|nether_wart|nether_wart

NetherWartBundle_Uncraft:
    type: item
    debug: false
    material: nether_wart
    no_id: true
    recipes:
        1:
            type: shapeless
            input: NetherWartBundle_Item
            output_quantity: 9
