Tekton_GodApple_Recipe:
    type: item
    debug: false
    material: enchanted_golden_apple
    no_id: true
    flags:
      permission: poleis.jobperk.tekton.0
      QuantityRecipe: true
    recipes:
        1:
            type: shaped
            input:
            - gold_block[quantity=2]|dragon_head|gold_block[quantity=2]
            - echo_shard[quantity=4]|beacon|echo_shard[quantity=4]
            - gold_block[quantity=2]|gold_block|gold_block[quantity=2]

Tekton_GodApple_Handler:
  type: world
  debug: true
  events:
      after player crafts enchanted_golden_apple:
      - define recipe <server.recipe_items[<context.recipe_id>]>
      - define newrecipe <list>
      - repeat 9:
        - take slot:<[loop_index]> quantity:<[recipe].get[<[loop_index]>].quantity.sub[1]> from:<context.inventory>
      on enchanted_golden_apple recipe formed:
      - if <context.inventory.find_all_items> != <context.recipe>:
        - determine cancelled