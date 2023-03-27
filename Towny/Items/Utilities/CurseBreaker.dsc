CurseBreaker_Item:
    type: item
    debug: false
    material: player_head
    display name: <&b>Curse Breaker
    lore:
    - <&a>Click a cursed item inside your inventory
    - <&a>with this to remove the curse(s)
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvNTZiMWQ0OTQ3NzYzOTE3ODE0YWUxNjMyYjgyMDY5NjA5ODkyNzg5NWFhYWYxMjRjZDI5ZWIzNTg1NmFhYTViOSJ9fX0=
    flags:
      JobType: Wizard
      LevelUnlocked: 25
      PreventPlace: true
      PreventEquip: true
    recipes:
        1:
            type: shaped
            input:
            - air|air|air
            - book|ender_eye|book
            - air|air|air

CurseBreakHandler:
    type: world
    debug: false
    events:
        on player left clicks item in inventory with:CurseBreaker_Item:
        - stop if:<context.clicked_inventory.slot[<context.slot>].material.name.equals[air]>
        - determine passively cancelled
        - if <context.item.enchantment_types.parse[name].contains[Vanishing_Curse]> || <context.item.enchantment_types.parse[name].contains[Binding_Curse]>:
            - inventory adjust slot:<context.slot> destination:<context.clicked_inventory> remove_enchantments:vanishing_curse
            - inventory adjust slot:<context.slot> destination:<context.clicked_inventory> remove_enchantments:binding_curse
            - narrate "<&b>Removed all curses on this item"
            - take cursoritem quantity:1
        - else:
            - narrate "<&c>This item isn't cursed"
