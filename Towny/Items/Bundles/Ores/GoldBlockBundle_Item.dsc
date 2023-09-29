GoldBlockBundle_Item:
    type: item
    debug: false
    material: player_head
    display name: <&color[#fcee4b]>Gold Block Bundle
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvMzk2Y2UxM2ZmNjE1NWZkZjMyMzVkOGQyMjE3NGM1ZGU0YmY1NTEyZjFhZGVkYTFhZmEzZmMyODE4MGYzZjcifX19
    recipes:
        1:
            type: shaped
            input:
            - gold_block|gold_block|gold_block
            - gold_block|gold_block|gold_block
            - gold_block|gold_block|gold_block

GoldBlockBundle_Uncraft:
    type: item
    debug: false
    material: gold_block
    no_id: true
    recipes:
        1:
            type: shapeless
            input: GoldBlockBundle_Item
            output_quantity: 9
