CocoaBeanBundle_Item:
    type: item
    debug: false
    material: player_head
    display name: <&f>Cocoa Bean Bundle
    flags:
      PreventPlace: true
    mechanisms:
      skull_skin: eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvNTdlNWI5OWU4NjQ2NTkzZjE3MDY1NDY4ODAzZWI2N2YzZjk0MDMxMmUxNzkxMjIwZjdjNTNlZjBmNjIyOGJjIn19fQ==
    recipes:
        1:
            type: shaped
            input:
            - cocoa_beans|cocoa_beans|cocoa_beans
            - cocoa_beans|cocoa_beans|cocoa_beans
            - cocoa_beans|cocoa_beans|cocoa_beans

CocoaBeanBundle_Uncraft:
    type: item
    debug: false
    material: cocoa_beans
    no_id: true
    recipes:
        1:
            type: shapeless
            input: CocoaBeanBundle_Item
            output_quantity: 9
