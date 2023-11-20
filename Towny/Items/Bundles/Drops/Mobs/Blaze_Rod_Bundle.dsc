CompressedBlazeRod_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Compressed Blaze Rod
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvNjRiMWI5Y2UyZTlhNmNlOGE5ODVkMzk3NzZlMjkwODA3N2I4MmU2YTMzM2QyYTgxYTQ0MTQzOGVhYjM5ZjhlMSJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - Blaze_Rod|Blaze_Rod|Blaze_Rod
            - Blaze_Rod|Blaze_Rod|Blaze_Rod
            - Blaze_Rod|Blaze_Rod|Blaze_Rod

CompressedBlazeRod_Uncraft:
    type: item
    debug: false
    material: Blaze_Rod
    no_id: true
    recipes:
        1:
            type: shapeless
            input: CompressedBlazeRod_Item
            output_quantity: 9