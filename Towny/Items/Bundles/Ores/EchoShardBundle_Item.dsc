EchoShardBundle_Item:
    type: item
    debug: false
    material: player_head
    display name: <&color[#29dfeb]>Echo Shard Bundle
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvNmNmN2FlNGRmZmU5YjUwYjgwYjZjZDk4YzZlODQ3NWNlNTBhYTYyYWVkMGRhYzViZTc1ODI1MDEzNDA0ZjE5NCJ9fX0=
    recipes:
        1:
            type: shaped
            input:
            - echo_shard|echo_shard|echo_shard
            - echo_shard|echo_shard|echo_shard
            - echo_shard|echo_shard|echo_shard

EchoShardBundle_Uncraft:
    type: item
    debug: false
    material: echo_shard
    no_id: true
    recipes:
        1:
            type: shapeless
            input: EchoShardBundle_Item
            output_quantity: 9
