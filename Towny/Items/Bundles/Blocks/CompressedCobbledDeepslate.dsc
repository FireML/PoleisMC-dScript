CompressedCobbledDeepslate_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Compressed Cobbled Deepslate
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvZWNjYjI5ODIyZDQ5NjExZjFhMWMyNjBiNGQ0YTc1ZGY1YjNlNTFjYzA2ZTA0OWZiOTQ2NmNiYjMwNmIxMTI5YiJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - cobbled_deepslate|cobbled_deepslate|cobbled_deepslate
            - cobbled_deepslate|cobbled_deepslate|cobbled_deepslate
            - cobbled_deepslate|cobbled_deepslate|cobbled_deepslate

CompressedCobbledDeepslate_Uncraft:
    type: item
    debug: false
    material: cobbled_deepslate
    no_id: true
    recipes:
        1:
            type: shapeless
            input: CompressedCobbledDeepslate_Item
            output_quantity: 9