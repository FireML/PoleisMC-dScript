CompressedPitcherPod_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Compressed Pitcher Pod
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvMThiMjJjZTZkOTY4ZTUzMWRhZWU2ODc2MDU5YzAwYTc3MjExNWZkMjkyMzQ2ZmNmNzM5YzU0YTE3MDZiMTNlZCJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - Pitcher_Pod|Pitcher_Pod|Pitcher_Pod
            - Pitcher_Pod|Pitcher_Pod|Pitcher_Pod
            - Pitcher_Pod|Pitcher_Pod|Pitcher_Pod

CompressedPitcherPod_Uncraft:
    type: item
    debug: false
    material: Pitcher_Pod
    no_id: true
    recipes:
        1:
            type: shapeless
            input: CompressedPitcherPod_Item
            output_quantity: 9