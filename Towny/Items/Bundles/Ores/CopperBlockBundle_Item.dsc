CopperBlockBundle_Item:
    type: item
    debug: false
    material: player_head
    display name: <&color[#e0734d]>Copper Block Bundle
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvOTVhOTI1MjFlZDc3OTA0ZWI0NTAwMDUwYjc1NmVkY2NlNmE2MjA3YmFjNGVhMWM2ZjhiMzViNWY4NmE5YWJhNSJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - copper_block|copper_block|copper_block
            - copper_block|copper_block|copper_block
            - copper_block|copper_block|copper_block

CopperBlockBundle_Uncraft:
    type: item
    debug: false
    material: copper_block
    no_id: true
    recipes:
        1:
            type: shapeless
            input: CopperBlockBundle_Item
            output_quantity: 9
