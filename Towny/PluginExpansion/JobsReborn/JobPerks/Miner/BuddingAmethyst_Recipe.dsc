BuddingAmethyst_Recipe:
    type: item
    debug: false
    material: budding_amethyst
    no_id: true
    flags:
      permission: poleis.jobperk.miner.0
    recipes:
        1:
            type: shaped
            input:
            - amethyst_shard[quantity=64]|gold_block|amethyst_shard[quantity=64]
            - netherite_block|large_amethyst_bud[quantity=64]|netherite_block
            - amethyst_block[quantity=64]|calcite[quantity=64]|amethyst_block[quantity=64]