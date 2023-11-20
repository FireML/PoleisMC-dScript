CompressedInkSack_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Compressed Ink Sack
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvOTAyOGQ0NzRjNGEzMzJkY2Y4ZTM0Mzk1N2NlMGNhNGVlYmFjZTI1OGMzN2Y2ZDkwNGNmMjI4ZDM0NTY3ZjU1MSJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - ink_sac|ink_sac|ink_sac
            - ink_sac|ink_sac|ink_sac
            - ink_sac|ink_sac|ink_sac

CompressedInkSack_Uncraft:
    type: item
    debug: false
    material: ink_sac
    no_id: true
    recipes:
        1:
            type: shapeless
            input: CompressedInkSack_Item
            output_quantity: 9