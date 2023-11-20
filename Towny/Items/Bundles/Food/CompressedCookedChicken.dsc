CompressedCookedChicken_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Compressed Cooked Chicken
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvZDNlMjBhMjZjYmI1NzQwYTE1OGRhOTkxZWY5NGRjZDMyZDQ0N2U5YWMwM2FhMGU4ZjgyOWE0OTgzMDYxOWExMCJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - Cooked_Chicken|Cooked_Chicken|Cooked_Chicken
            - Cooked_Chicken|Cooked_Chicken|Cooked_Chicken
            - Cooked_Chicken|Cooked_Chicken|Cooked_Chicken

CompressedCookedChicken_Uncraft:
    type: item
    debug: false
    material: Cooked_Chicken
    no_id: true
    recipes:
        1:
            type: shapeless
            input: CompressedCookedChicken_Item
            output_quantity: 9