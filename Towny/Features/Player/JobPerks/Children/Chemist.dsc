Chemist_GUI:
    type: inventory
    debug: false
    inventory: chest
    gui: true
    title: <&color[#de5273]><&l>Chemist Perks
    slots:
    - [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane]
    - [blue_stained_glass_pane] [Chemist_GUI_Recipe] [blue_stained_glass_pane] [Chemist_GUI_Perk1] [blue_stained_glass_pane] [Chemist_GUI_Perk2] [blue_stained_glass_pane] [Chemist_GUI_Perk3] [blue_stained_glass_pane]
    - [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane]
    - [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [JobPerks_GUI_ExitTo] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane]

Chemist_GUI_Handler:
    type: world
    debug: false
    events:
        # Glowy Handler
        on player opens Chemist_GUI:
        - repeat 36:
            - define slot <context.inventory.slot[<[value]>]>
            - repeat next if:<[slot].has_flag[permission].not>
            - define perm <[slot].flag[permission]>
            - if <player.has_permission[<[perm]>]>:
                - inventory adjust slot:<[value]> enchantments:mending=1 destination:<context.inventory>

Chemist_GUI_Recipe:
    type: item
    debug: false
    material: lectern
    display name: <&color[#de5273]>Chemist Level 25
    lore:
    - <&b>╾⊰  Level 25 Recipe: {name}
    -     <&f><&n>Use in Crafting Table
    - <empty>
    flags:
      permission: example.permission
    mechanisms:
      hides:
      - enchants

Chemist_GUI_Perk1:
    type: item
    debug: false
    material: map
    display name: <&color[#de5273]>Chemist Level 50
    lore:
    - <&b>╾⊰  Level 50 Perk: {name}
    -     <&f><&n>Use with: {command}
    - <empty>
    flags:
      permission: example.permission
    mechanisms:
      hides:
      - enchants

Chemist_GUI_Perk2:
    type: item
    debug: false
    material: book
    display name: <&color[#de5273]>Chemist Level 75
    lore:
    - <&b>╾⊰  Level 75 Perk: {name}
    -     <&f><&n>Use with: {command}
    - <empty>
    flags:
      permission: example.permission
    mechanisms:
      hides:
      - enchants

Chemist_GUI_Perk3:
    type: item
    debug: false
    material: writable_book
    display name: <&color[#de5273]>Chemist Level 100
    lore:
    - <&b>╾⊰  Level 100 Perk: {name}
    -     <&f><&n>Use with: {command}
    - <empty>
    flags:
      permission: example.permission
    mechanisms:
      hides:
      - enchants