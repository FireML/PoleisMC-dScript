Chef_HungerApple_Item:
    type: item
    debug: false
    material: golden_apple
    display name: <&c>Hunger Apple
    lore:
    - <&f>Eating this Apple will reduce your
    - <&f>health by 2 and your hunger by 4
    recipes:
        1:
            type: shaped
            input:
            - rotten_flesh|rotten_flesh|rotten_flesh
            - rotten_flesh|apple|rotten_flesh
            - rotten_flesh|rotten_flesh|rotten_flesh
    mechanisms:
      custom_model_data: 101
    flags:
      permission: poleis.jobperk.chef.0

Chef_HungerApple_Handler:
    type: world
    debug: false
    events:
        on player consumes Chef_HungerApple_Item:
        - if <player.food_level.equals[0]> || <player.has_permission[poleis.jobperk.chef.0].not>:
          - narrate "<proc[servername]> <&c>You must be <&color[#b09f71]>level 25 Chef <&c>to eat the Hunger Apple!"
          - determine cancelled
        - flag <player> NoGappleEffect expire:5t
        - adjust <player> food_level:<player.food_level.sub[6]>
        - adjust <player> health:<player.health.sub[2]>
        on player potion effects added flagged:NoGappleEffect:
        - determine cancelled
