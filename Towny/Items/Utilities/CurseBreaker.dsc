CurseBreaker_Item:
    type: item
    debug: false
    material: player_head
    display name: <&b>Curse Breaker
    lore:
    - <&color[#87ceeb]>Removes all curses on an item.
    - <empty>
    - <&color[#87ceeb]>Just click the item you don't want
    - <&color[#87ceeb]>curses on in your inventory!
    - <empty>
    - <&8><&l>Token
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvNTZiMWQ0OTQ3NzYzOTE3ODE0YWUxNjMyYjgyMDY5NjA5ODkyNzg5NWFhYWYxMjRjZDI5ZWIzNTg1NmFhYTViOSJ9fX0=
    flags:
      PreventPlace: true
      PreventEquip: true
    recipes:
        1:
            type: shaped
            input:
            - ender_pearl|chest|ender_pearl
            - book|ender_eye|book
            - ender_pearl|chest|ender_pearl

CurseBreaker_Handler:
    type: world
    debug: false
    events:
        on player left clicks item in inventory with:CurseBreaker_Item:
        - if <context.item.exists.not> || <context.item.material.name.equals[air]>:
          - stop
        - determine passively cancelled
        - if <context.item.enchantment_types.parse[name].contains[vanishing_curse]> || <context.item.enchantment_types.parse[name].contains[binding_curse]>:
            - inventory adjust slot:<context.slot> destination:<context.clicked_inventory> remove_enchantments:vanishing_curse
            - inventory adjust slot:<context.slot> destination:<context.clicked_inventory> remove_enchantments:binding_curse
            - narrate "<&color[#87CEEB]>Removed all curses on this item"
            - take cursoritem quantity:1
        - else:
            - narrate "<&c>This item isn't cursed"
