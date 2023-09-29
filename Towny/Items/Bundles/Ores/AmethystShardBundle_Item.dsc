AmethystShardBundle_Item:
    type: item
    debug: false
    material: player_head
    display name: <&color[#b38ef3]>Amethyst Shard Bundle
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvMmFmNDZjYjhjZDY0YWRjM2MwMzU1YzYyNjEyNmVkNTlmOTE0NjE1ZDcyZmJhNzkwNTQwMTZmZGE5MTlhYzVhYSJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - amethyst_shard|amethyst_shard|amethyst_shard
            - amethyst_shard|amethyst_shard|amethyst_shard
            - amethyst_shard|amethyst_shard|amethyst_shard

AmethystShardBundle_Uncraft:
    type: item
    debug: false
    material: amethyst_shard
    no_id: true
    recipes:
        1:
            type: shapeless
            input: AmethystShardBundle_Item
            output_quantity: 9
