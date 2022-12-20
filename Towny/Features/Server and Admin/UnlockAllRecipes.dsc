UnlockAllRecipes:
    type: world
    debug: false
    events:
        on player joins:
        - adjust <player> forget_recipe:<player.discovered_recipes>
        - adjust <player> quietly_discover_recipe:<server.recipe_ids>
        - adjust <player> resend_discovered_recipes
        after reload scripts:
        - foreach <server.online_players> as:__player:
            - wait 1t
            - adjust <player> forget_recipe:<player.discovered_recipes>
            - adjust <player> quietly_discover_recipe:<server.recipe_ids>
            - adjust <player> resend_discovered_recipes