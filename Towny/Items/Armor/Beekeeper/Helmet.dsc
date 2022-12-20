BeekeeperHelmet:
    type: item
    debug: false
    material: leather_helmet
    display name: <&e>Beekeeper Helmet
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
            - poppy|golden_helmet|dandelion
            - honeycomb|beehive|honeycomb