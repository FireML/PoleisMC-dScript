CompressedMud_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Compressed Mud
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvZWVkMjFmNDYzNjIyMTBjNzc2Y2MxNWM0YTkxOWNhNjgxODM3NThjZDZmMDkyM2Y1NzQwMDIxYTkxZWJmOGViNCJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - Mud|Mud|Mud
            - Mud|Mud|Mud
            - Mud|Mud|Mud

CompressedMud_Uncraft:
    type: item
    debug: false
    material: Mud
    no_id: true
    recipes:
        1:
            type: shapeless
            input: CompressedMud_Item
            output_quantity: 9