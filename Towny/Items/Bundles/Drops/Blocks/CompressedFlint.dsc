CompressedFlint_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Compressed Flint
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvNmU3NjUzODczZDBhM2EyOWQ0YzZhMzI1NTJlZTdkYjBjMjM0MmExYjcwMDE3MWM0Y2QzMzdjOWU5YWZmNjhmMiJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - Flint|Flint|Flint
            - Flint|Flint|Flint
            - Flint|Flint|Flint

CompressedFlint_Uncraft:
    type: item
    debug: false
    material: Flint
    no_id: true
    recipes:
        1:
            type: shapeless
            input: CompressedFlint_Item
            output_quantity: 9