BeekeeperBoots:
    type: item
    debug: false
    material: leather_boots
    display name: <&e>Beekeeper Boots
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
            - poppy|golden_boots|dandelion
            - honeycomb|beehive|honeycomb