CompressedCookedSalmon_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Compressed Cooked Salmon
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvOTUwZDEyNTVmNTk3MzZhZTBhNjk0ZWQ1YzkwMDljMWE3MTA3OTMzNTEwYmU0ZWZmYjJiMTUzMjk3ZjUzZjU5NyJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - Cooked_Salmon|Cooked_Salmon|Cooked_Salmon
            - Cooked_Salmon|Cooked_Salmon|Cooked_Salmon
            - Cooked_Salmon|Cooked_Salmon|Cooked_Salmon

CompressedCookedSalmon_Uncraft:
    type: item
    debug: false
    material: Cooked_Salmon
    no_id: true
    recipes:
        1:
            type: shapeless
            input: CompressedCookedSalmon_Item
            output_quantity: 9