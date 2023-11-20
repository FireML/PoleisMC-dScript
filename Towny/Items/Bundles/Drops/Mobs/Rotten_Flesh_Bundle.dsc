CompressedRottenFlesh_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Compressed Rotten Flesh
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvZWRlMDZlYzAyNjlkYzk1ZjNiNWU5OTk3NmFkM2RkNmI4Y2Y3MGYxM2E0MTYzZTc1NDJiMjdmZDk5YzkzNTEwMCJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - Rotten_Flesh|Rotten_Flesh|Rotten_Flesh
            - Rotten_Flesh|Rotten_Flesh|Rotten_Flesh
            - Rotten_Flesh|Rotten_Flesh|Rotten_Flesh

CompressedRottenFlesh_Uncraft:
    type: item
    debug: false
    material: Rotten_Flesh
    no_id: true
    recipes:
        1:
            type: shapeless
            input: CompressedRottenFlesh_Item
            output_quantity: 9