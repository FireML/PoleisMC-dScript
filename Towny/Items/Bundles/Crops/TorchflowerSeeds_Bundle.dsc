CompressedTorchflowerSeeds_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Compressed Torchflower Seeds
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvMTllYjdkZjE4ZDNjYjcyODAwMTNhYjM2NDY1ZjQ2NGUyZjA5M2RhZmQ5ZTI3YzMxODVhYjJmN2NiZjVhMTNmZiJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - Torchflower_Seeds|Torchflower_Seeds|Torchflower_Seeds
            - Torchflower_Seeds|Torchflower_Seeds|Torchflower_Seeds
            - Torchflower_Seeds|Torchflower_Seeds|Torchflower_Seeds

CompressedTorchflowerSeeds_Uncraft:
    type: item
    debug: false
    material: Torchflower_Seeds
    no_id: true
    recipes:
        1:
            type: shapeless
            input: CompressedTorchflowerSeeds_Item
            output_quantity: 9