CompressedBone_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Compressed Bone
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvNWRjZjJjMTk4ZjYxZGY1YTZkMGJhOTdkYmY5MGMzMzc5OTU0MDVjMTczOTZjMDE2Yzg1ZjZmM2ZlYTUyYzkwNiJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - Bone|Bone|Bone
            - Bone|Bone|Bone
            - Bone|Bone|Bone

CompressedBone_Uncraft:
    type: item
    debug: false
    material: Bone
    no_id: true
    recipes:
        1:
            type: shapeless
            input: CompressedBone_Item
            output_quantity: 9
