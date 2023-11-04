CompressedCookie_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Compressed Cookie
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvNzI5ZTNhMTFiYmRjNzhjNjZkNzkwNmVlOWNhNGE5Y2Y3ZDIyMDVhNDE3Y2FhM2M4ZWZmNzRmNTNiZDQzMDZiNyJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - Cookie|Cookie|Cookie
            - Cookie|Cookie|Cookie
            - Cookie|Cookie|Cookie

CompressedCookie_Uncraft:
    type: item
    debug: false
    material: Cookie
    no_id: true
    recipes:
        1:
            type: shapeless
            input: CompressedCookie_Item
            output_quantity: 9
