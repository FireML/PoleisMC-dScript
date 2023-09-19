BeetrootSeedsBundle_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Beetroot Seed Bundle
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvMThiMjJjZTZkOTY4ZTUzMWRhZWU2ODc2MDU5YzAwYTc3MjExNWZkMjkyMzQ2ZmNmNzM5YzU0YTE3MDZiMTNlZCJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - beetroot_seeds|beetroot_seeds|beetroot_seeds
            - beetroot_seeds|beetroot_seeds|beetroot_seeds
            - beetroot_seeds|beetroot_seeds|beetroot_seeds

BeetrootSeedsBundle_Uncraft:
    type: item
    debug: false
    material: beetroot_seeds
    no_id: true
    recipes:
        1:
            type: shapeless
            input: BeetrootSeedsBundle_Item
            output_quantity: 9
