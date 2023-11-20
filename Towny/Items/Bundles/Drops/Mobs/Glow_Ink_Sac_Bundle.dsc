CompressedGlowInkSack_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Compressed Glow Ink Sack
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvN2I0MjRkZDgyZDgyNDlhZjY2Njg0NDdiOTIwYjZjYmM5NGFlMTRhYjk0MTBkZDlkMGFlM2YwNDJmNTBlMjcwZCJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - Glow_ink_sac|Glow_ink_sac|Glow_ink_sac
            - Glow_ink_sac|Glow_ink_sac|Glow_ink_sac
            - Glow_ink_sac|Glow_ink_sac|Glow_ink_sac

CompressedGlowInkSack_Uncraft:
    type: item
    debug: false
    material: Glow_ink_sac
    no_id: true
    recipes:
        1:
            type: shapeless
            input: CompressedGlowInkSack_Item
            output_quantity: 9