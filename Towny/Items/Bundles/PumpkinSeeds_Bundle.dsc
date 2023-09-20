PumpkinSeedsBundle_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Pumpkin Seed Bundle
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvYzc0NzhmNDU2ZjVkYjRlYWJiNWNkZTVjYWU5OTY5ZGIyYjM0MmRmMTY4N2YwNzUzZTJlZjFiYzgwYWY4YWI5MiJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - pumpkin_seeds|pumpkin_seeds|pumpkin_seeds
            - pumpkin_seeds|pumpkin_seeds|pumpkin_seeds
            - pumpkin_seeds|pumpkin_seeds|pumpkin_seeds

PumpkinSeedsBundle_Uncraft:
    type: item
    debug: false
    material: pumpkin_seeds
    no_id: true
    recipes:
        1:
            type: shapeless
            input: PumpkinSeedsBundle_Item
            output_quantity: 9
