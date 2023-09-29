NetheriteBlockBundle_Item:
    type: item
    debug: false
    material: player_head
    display name: <&color[#96867b]>Netherite Block Bundle
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvODIyYTQ4YTU3NTllZGRlZjllMjkxOGZjODU5OTZmODQ5MWNjOTI1NzhkNTRkY2Q2MmUyYjZkOTEzYmZiNDIxZSJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - netherite_block|netherite_block|netherite_block
            - netherite_block|netherite_block|netherite_block
            - netherite_block|netherite_block|netherite_block

NetheriteBlockBundle_Uncraft:
    type: item
    debug: false
    material: netherite_block
    no_id: true
    recipes:
        1:
            type: shapeless
            input: NetheriteBlockBundle_Item
            output_quantity: 9
