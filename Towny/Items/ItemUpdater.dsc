ItemUpdater_Handler:
    type: world
    debug: false
    events:
        ## Script Reformatting
        on server start:
        - flag server recipeItems:!
        - foreach <server.recipe_ids> as:recipe:
            - foreach <server.recipe_items[<[recipe]>]> as:item:
                - if <[item].script.exists>:
                    - flag server recipeItems:->:<[item].script.name> if:<server.flag[recipeItems].if_null[<list>].contains[<[item].script.name>].not>
        - flag server recipeItems:->:repairtoken_item
        - flag server recipeItems:->:resettoken_item
        - flag server recipeItems:->:cursebreaker_item
        - customevent id:add-recipe-items
        on script reload:
        - flag server recipeItems:!
        - foreach <server.recipe_ids> as:recipe:
            - foreach <server.recipe_items[<[recipe]>]> as:item:
                - if <[item].script.exists>:
                    - flag server recipeItems:->:<[item].script.name> if:<server.flag[recipeItems].if_null[<list>].contains[<[item].script.name>].not>
        - flag server recipeItems:->:repairtoken_item
        - flag server recipeItems:->:resettoken_item
        - flag server recipeItems:->:cursebreaker_item
        - customevent id:add-recipe-items

        ## Updater
        on player joins:
        - define inv <player.inventory>
        - run ecoitemsupdater_task def:<[inv]>
        - run scriptupdater_task def:<[inv]>
        - run ecoarmorupdater_task def:<[inv]>
        on player opens inventory:
        - define inv <context.inventory>
        - define playerInv <player.inventory>
        - run ecoitemsupdater_task def:<[inv]>
        - run scriptupdater_task def:<[inv]>
        - run ecoarmorupdater_task def:<[inv]>
        - run ecoitemsupdater_task def:<[playerInv]>
        - run scriptupdater_task def:<[playerInv]>
        - run ecoarmorupdater_task def:<[playerInv]>

EcoArmorUpdater_Task:
    type: task
    debug: false
    definitions: inv
    script:
    - define itemMap <[inv].map_slots>
    - foreach <[itemMap].keys> as:slot:
        - define item <[itemMap].get[<[slot]>]>
        - define name <[item].display.if_null[<[item].material.name>]>
        - define enchantments <[item].enchantment_map.if_null[<map>].exclude[mending]>
        - define durability <[item].durability>
        - choose <[item].raw_nbt.get[PublicBukkitValues].get[ecoarmor:set].if_null[]>:
            - case string:voting:
                - if <[item].material.name.equals[elytra]>:
                    - define giveitem <item[votingelytra_item]>
                - else if <[item].material.name.ends_with[_helmet]>:
                    - define giveitem <item[votinghelmet_item]>
                - else if <[item].material.name.ends_with[_chestplate]>:
                    - define giveitem <item[votingchestplate_item]>
                - else if <[item].material.name.ends_with[_leggings]>:
                    - define giveitem <item[votingleggings_item]>
                - else if <[item].material.name.ends_with[_boots]>:
                    - define giveitem <item[votingboots_item]>
            - case string:mortal:
                - if <[item].material.name.ends_with[_helmet]>:
                    - define giveitem <item[mortalhelmet_item]>
                - else if <[item].material.name.ends_with[_chestplate]>:
                    - define giveitem <item[mortalchestplate_item]>
                - else if <[item].material.name.ends_with[_leggings]>:
                    - define giveitem <item[mortalleggings_item]>
                - else if <[item].material.name.ends_with[_boots]>:
                    - define giveitem <item[mortalboots_item]>
            - case string:philosopher:
                - if <[item].material.name.ends_with[_helmet]>:
                    - define giveitem <item[philosopherhelmet_item]>
                - else if <[item].material.name.ends_with[_chestplate]>:
                    - define giveitem <item[philosopherchestplate_item]>
                - else if <[item].material.name.ends_with[_leggings]>:
                    - define giveitem <item[philosopherleggings_item]>
                - else if <[item].material.name.ends_with[_boots]>:
                    - define giveitem <item[philosopherboots_item]>
            - case string:seer:
                - if <[item].material.name.ends_with[_helmet]>:
                    - define giveitem <item[seerhelmet_item]>
                - else if <[item].material.name.ends_with[_chestplate]>:
                    - define giveitem <item[seerchestplate_item]>
                - else if <[item].material.name.ends_with[_leggings]>:
                    - define giveitem <item[seerleggings_item]>
                - else if <[item].material.name.ends_with[_boots]>:
                    - define giveitem <item[seerboots_item]>
            - case string:deity:
                - if <[item].material.name.ends_with[_helmet]>:
                    - define giveitem <item[deityhelmet_item]>
                - else if <[item].material.name.ends_with[_chestplate]>:
                    - define giveitem <item[deitychestplate_item]>
                - else if <[item].material.name.ends_with[_leggings]>:
                    - define giveitem <item[deityleggings_item]>
                - else if <[item].material.name.ends_with[_boots]>:
                    - define giveitem <item[deityboots_item]>
            - case string:beekeeper:
                - if <[item].material.name.ends_with[_helmet]>:
                    - define giveitem <item[beekeeperhelmet_item]>
                - else if <[item].material.name.ends_with[_chestplate]>:
                    - define giveitem <item[beekeeperchestplate_item]>
                - else if <[item].material.name.ends_with[_leggings]>:
                    - define giveitem <item[beekeeperleggings_item]>
                - else if <[item].material.name.ends_with[_boots]>:
                    - define giveitem <item[beekeeperboots_item]>
            - case string:enderman:
                - if <[item].material.name.ends_with[_helmet]>:
                    - define giveitem <item[enderhelmet_item]>
                - else if <[item].material.name.ends_with[_chestplate]>:
                    - define giveitem <item[enderchestplate_item]>
                - else if <[item].material.name.ends_with[_leggings]>:
                    - define giveitem <item[enderleggings_item]>
                - else if <[item].material.name.ends_with[_boots]>:
                    - define giveitem <item[enderboots_item]>
            - default:
                - foreach next
        - stop if:<[giveitem].exists.not>
        - define giveitem <[giveitem].with[durability=<[durability]>]>
        - define giveitem <[giveitem].with[display=<[name]>]>
        - define newEnchantments <[giveitem].enchantment_map.include[<[enchantments]>].sort_by_value>
        - define giveitem <[giveitem].with[enchantments=<[newEnchantments]>]>
        - take slot:<[slot]> from:<[inv]> quantity:<[item].quantity>
        - give to:<[inv]> slot:<[slot]> <[giveItem]>

EcoItemsUpdater_Task:
    type: task
    debug: false
    definitions: inv
    script:
    - define itemMap <[inv].map_slots>
    - foreach <[itemMap].keys> as:slot:
        - define item <[itemMap].get[<[slot]>]>
        - define qty <[item].quantity>
        - define name <[item].display.if_null[<[item].material.name>]>
        - define enchantments <[item].enchantment_map.if_null[<map>].exclude[mending]>
        - define durability <[item].durability>
        - choose <[item].raw_nbt.get[PublicBukkitValues].get[ecoitems:item].if_null[]>:
            - case string:voting_sword:
                - define giveitem <item[votingsword_item]>
            - case string:voting_pickaxe:
                - define enchantments <[enchantments].exclude[sharpness]>
                - define giveitem <item[votingpickaxe_item]>
            - case string:voting_axe:
                - define giveitem <item[votingaxe_item]>
            - case string:voting_bow:
                - define giveitem <item[votingbow_item]>
            - case string:voting_crossbow:
                - define giveitem <item[votingcrossbow_item]>
            - case string:voting_fishing_rod:
                - define giveitem <item[votingfishingrod_item]>
            - case string:voting_hoe:
                - define giveitem <item[votinghoe_item]>
            - case string:voting_shears:
                - define giveitem <item[votingshears_item]>
            - case string:voting_shield:
                - define giveitem <item[votingshield_item]>
            - case string:voting_shovel:
                - define enchantments <[enchantments].exclude[sharpness]>
                - define giveitem <item[votingshovel_item]>
            - case string:voting_trident:
                - define giveitem <item[votingtrident_item]>
            - default:
                - foreach next
        - stop if:<[giveitem].exists.not>
        - define giveitem <[giveitem].with[durability=<[durability]>]>
        - define giveitem <[giveitem].with[display=<[name]>]>
        - define newEnchantments <[giveitem].enchantment_map.include[<[enchantments]>].sort_by_value>
        - define giveitem <[giveitem].with[enchantments=<[newEnchantments]>]>
        - take slot:<[slot]> from:<[inv]> quantity:<[item].quantity>
        - give to:<[inv]> slot:<[slot]> <[giveItem]>

ScriptUpdater_Task:
    type: task
    debug: false
    definitions: inv
    script:
    - define items <server.flag[recipeitems]>
    - stop if:<[items].exists.not>
    - stop if:<[items].is_empty>
    - define itemMap <[inv].map_slots>
    - foreach <[itemMap].keys> as:slot:
        - define item <[itemMap].get[<[slot]>]>
        - define qty <[item].quantity>
        - foreach next if:<[item].script.exists.not>
        - define scriptName <[item].script.name>
        - if <[items].contains[<[scriptName]>]>:
            - take slot:<[slot]> from:<[inv]> quantity:<[item].quantity>
            - give to:<[inv]> slot:<[slot]> <item[<[scriptName]>].with[quantity=<[qty]>]>