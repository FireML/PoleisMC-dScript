ItemFlag_Handler:
  type: world
  debug: false
  events:
    ## Stop the player eating things that can't be eaten
    on player consumes item_flagged:PreventConsume priority:-1:
    - determine cancelled
    ## Stop the player placing things that can't be placed
    on player places item_flagged:PreventPlace priority:-1:
    - determine cancelled
    ## Prevent dispensers placing things that can't be placed
    on dispenser dispenses item_flagged:PreventPlace priority:-1:
    - determine cancelled
    ## Prevent players using items that shouldn't be usable
    on player right clicks block with:item_flagged:PreventUse priority:-1:
    - determine cancelled
    ## Prevent players using items on entities that shouldn't be usable
    on player right clicks entity with:item_flagged:PreventEntityUse priority:-1:
    - determine cancelled
    ## Prevent players attacking with items that shouldn't be usable
    on player damages entity with:item_flagged:PreventAttack priority:-1:
    - determine cancelled
    ## Prevent players breaking blocks with items that shouldn't be usable
    on player breaks block with:item_flagged:PreventUse:
    - determine cancelled
    ## Prevent players equipping items that shouldn't be equipped
    on player equips item_flagged:PreventEquip:
    - determine cancelled
    ## Prevent the item from being used as fuel
    on furnace burns item_flagged:PreventFuel:
    - determine cancelled
    ## Prevent the item from being enchanted
    on item_flagged:PreventEnchant enchanted:
    - determine passively cancelled
    - inventory close
    - narrate "<&c>You cannot enchant this item!"
    ## Prevent the item from being grindstoned
    on player prepares grindstone craft item:
    - if <context.inventory.slot[1].has_flag[PreventEnchant]> || <context.inventory.slot[2].has_flag[PreventEnchant]>:
        - determine result:air
    ## Prevent the item from being hung on a wall (Item Frame, Painting)
    on player places hanging item:item_flagged:PreventHang:
    - determine cancelled
    ## Prevent the map from being cloned
    on player clicks item_flagged:PreventClone in inventory:
    - if <player.open_inventory.inventory_type> == cartography:
        - determine cancelled
    on player drags item_flagged:PreventClone in inventory:
    - if <player.open_inventory.inventory_type> == cartography:
        - determine cancelled
    on player clicks item_flagged:PreventAnvil in inventory:
    - if <player.open_inventory.inventory_type> == anvil:
        - determine cancelled
    on player drags item_flagged:PreventAnvil in inventory:
    - if <player.open_inventory.inventory_type> == anvil:
        - determine cancelled
    on player clicks item_flagged:PreventEnchant in inventory:
    - if <player.open_inventory.inventory_type> == enchanting:
        - determine cancelled
    on player drags item_flagged:PreventEnchant in inventory:
    - if <player.open_inventory.inventory_type> == enchanting:
        - determine cancelled