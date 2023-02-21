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
      custom_model_data: 1

Chef_HungerApple_Handler:
    type: world
    debug: false
    events:
        on player consumes Chef_HungerApple_Item:
        - determine cancelled if:<player.food_level.equals[0]>
        - flag <player> NoGappleEffect expire:5t
        - adjust <player> food_level:<player.food_level.sub[6]>
        - adjust <player> health:<player.health.sub[2]>
        on player potion effects added effect:regeneration flagged:NoGappleEffect:
        - determine cancelled
        on player potion effects added effect:absorption flagged:NoGappleEffect:
        - determine cancelled
        on player crafts Chef_HungerApple_Item:
        - if <player.has_permission[poleis.jobperk.chef.hungerapple].not>:
            - determine passively cancelled
            - narrate "<&color[#b09f71]>Chef <&7>» <&c>Sorry, you can't use this recipe until you are <&e>Chef Level 25."
            - inventory close