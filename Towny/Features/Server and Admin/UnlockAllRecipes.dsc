UnlockAllRecipes:
    type: world
    debug: false
    events:
        after player joins:
        - wait 5t
        - adjust <player> forget_recipe:<player.discovered_recipes.filter[contains[eco].not]> if:<player.is_online>
        - wait 1t
        - adjust <player> quietly_discover_recipe:<server.recipe_ids.filter[contains[eco].not]> if:<player.is_online>
        - wait 1t
        - adjust <player> resend_discovered_recipes if:<player.is_online>
        after reload scripts:
        - wait 5t
        - foreach <server.online_players> as:__player:
            - adjust <player> forget_recipe:<player.discovered_recipes.filter[contains[eco].not]> if:<player.is_online>
            - wait 1t
            - adjust <player> quietly_discover_recipe:<server.recipe_ids.filter[contains[eco].not]> if:<player.is_online>
            - wait 1t
            - adjust <player> resend_discovered_recipes if:<player.is_online>