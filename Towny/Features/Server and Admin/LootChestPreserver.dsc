# Loot Chest Preserver
# Created by Bushpeng with help from Spider & MiniMuleNZ

# Fix bed explosions destroying chests. - FireML (05/10/2022)
# Add in chest minecarts. - Penguin (17.07.2023)

LootChestPreserver:
    type: world
    debug: false
    data:
        BlockedWorlds:
        - Resource_nether
        - Resource
        - Resource_the_end
    events:
        on player breaks chest:
        # Check whether we're in a world that allows loot chest breaks
        - stop if:<script.data_key[data.BlockedWorlds].contains[<context.location.world.name>].not>
        # Don't do anything if this isn't a treasure chest
        - stop if:<context.location.loot_table_id.exists.not>
        - determine cancelled

        on minecart_chest destroyed:
        # Check whether we're in a world that allows loot chest breaks
        - stop if:<script.data_key[data.BlockedWorlds].contains[<context.vehicle.world.name>].not>
        # Don't do anything if this isn't a treasure chest
        - stop if:<context.vehicle.loot_table_id.exists.not>
        - determine cancelled

        on entity explodes:
        # Check whether we're in a world that allows loot chest breaks
        - stop if:<script.data_key[data.BlockedWorlds].contains[<context.location.world.name>].not>
        # Don't do anything if this isn't a treasure chest
        - determine <context.blocks.filter_tag[<[filter_value].loot_table_id.exists.not>]>
        - determine cancelled

        on block explodes:
        # Check whether we're in a world that allows loot chest breaks
        - stop if:<script.data_key[data.BlockedWorlds].contains[<context.block.world.name>].not>
        # Don't do anything if this isn't a treasure chest
        - determine <context.blocks.filter_tag[<[filter_value].loot_table_id.exists.not>]>
        - determine cancelled
