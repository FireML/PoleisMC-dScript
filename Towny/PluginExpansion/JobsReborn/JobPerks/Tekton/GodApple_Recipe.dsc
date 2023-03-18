Tekton_GodApple_Recipe:
    type: item
    debug: false
    material: enchanted_golden_apple
    no_id: true
    flags:
      permission: poleis.jobperk.tekton.0
    recipes:
        1:
            type: shaped
            input:
            - gold_block[quantity=2]|dragon_head|gold_block[quantity=2]
            - echo_shard[quantity=4]|beacon|echo_shard[quantity=4]
            - gold_block[quantity=2]|gold_block|gold_block[quantity=2]

Tekton_GodApple_Handler:
  type: world
  debug: false
  events:
      after player crafts Tekton_GodApple_Recipe:
      - inventory clear destination:<context.inventory>