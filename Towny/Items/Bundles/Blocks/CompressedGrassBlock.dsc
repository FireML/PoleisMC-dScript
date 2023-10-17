CompressedGrassBlock_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Compressed Grass Block
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvMzQ5YzYzYmM1MDg3MjMzMjhhMTllNTk3ZjQwODYyZDI3YWQ1YzFkNTQ1NjYzYWMyNDQ2NjU4MmY1NjhkOSJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - Grass_Block|Grass_Block|Grass_Block
            - Grass_Block|Grass_Block|Grass_Block
            - Grass_Block|Grass_Block|Grass_Block

CompressedGrassBlock_Uncraft:
    type: item
    debug: false
    material: Grass_Block
    no_id: true
    recipes:
        1:
            type: shapeless
            input: CompressedGrassBlock_Item
            output_quantity: 9