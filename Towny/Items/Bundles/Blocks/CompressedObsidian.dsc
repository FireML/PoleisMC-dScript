CompressedObsidian_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Compressed Obsidian
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvNzg0MGI4N2Q1MjI3MWQyYTc1NWRlZGM4Mjg3N2UwZWQzZGY2N2RjYzQyZWE0NzllYzE0NjE3NmIwMjc3OWE1In19fQ==
    recipes:
        1:
            type: shaped
            input:
            - Obsidian|Obsidian|Obsidian
            - Obsidian|Obsidian|Obsidian
            - Obsidian|Obsidian|Obsidian

CompressedObsidian_Uncraft:
    type: item
    debug: false
    material: Obsidian
    no_id: true
    recipes:
        1:
            type: shapeless
            input: CompressedObsidian_Item
            output_quantity: 9