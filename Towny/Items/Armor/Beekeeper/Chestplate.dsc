BeekeeperChestplate:
    type: item
    debug: false
    material: leather_chestplate
    display name: <&e>Beekeeper Chestplate
    mechanisms:
      color: white
      custom_model_data: 1
    flags:
      beekeeper: true
    recipes:
        1:
            type: shaped
            input:
            - honeycomb|honey_bottle|honeycomb
            - poppy|golden_chestplate|dandelion
            - honeycomb|beehive|honeycomb