AmethystClusterBundle_Item:
    type: item
    debug: false
    material: player_head
    display name: <&color[#fecbe6]>Amethyst Cluster Bundle
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvZjc1ZDk5ZDEyODM1NDlmNTYyMGMyOWQwNDk0ODlhMTA5NDY3ODc1YTFhNGEyOTQ2OTUyZTRhNTk0ZDQ3NzNjMSJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - amethyst_cluster|amethyst_cluster|amethyst_cluster
            - amethyst_cluster|amethyst_cluster|amethyst_cluster
            - amethyst_cluster|amethyst_cluster|amethyst_cluster

AmethystClusterBundle_Uncraft:
    type: item
    debug: false
    material: amethyst_cluster
    no_id: true
    recipes:
        1:
            type: shapeless
            input: AmethystClusterBundle_Item
            output_quantity: 9
