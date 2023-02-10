Chef_GUI:
    type: inventory
    debug: false
    inventory: chest
    gui: true
    title: <&color[#b09f71]><&l>Chef Perks
    slots:
    - [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane]
    - [blue_stained_glass_pane] [Chef_GUI_Recipe] [blue_stained_glass_pane] [Chef_GUI_Perk1] [blue_stained_glass_pane] [Chef_GUI_Perk2] [blue_stained_glass_pane] [Chef_GUI_Perk3] [blue_stained_glass_pane]
    - [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane]
    - [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [JobPerks_GUI_ExitTo] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane]

Chef_GUI_Handler:
    type: world
    debug: false
    events:
        # Glowy Handler
        on player opens Chef_GUI:
        - repeat 36:
            - define slot <context.inventory.slot[<[value]>]>
            - repeat next if:<[slot].has_flag[permission].not>
            - define perm <[slot].flag[permission]>
            - if <player.has_permission[<[perm]>]>:
                - inventory adjust slot:<[value]> enchantments:mending=1 destination:<context.inventory>

Chef_GUI_Recipe:
    type: item
    debug: false
    material: lectern
    display name: <&color[#b09f71]>Chef Level 25
    lore:
    - <&b>╾⊰  Level 25 Recipe: {name}
    -     <&f><&n>Use in Crafting Table
    - <empty>
    flags:
      permission: example.permission
    mechanisms:
      hides:
      - enchants

Chef_GUI_Perk1:
    type: item
    debug: false
    material: map
    display name: <&color[#b09f71]>Chef Level 50
    lore:
    - <&b>╾⊰  Level 50 Perk: {name}
    -     <&f><&n>Use with: {command}
    - <empty>
    flags:
      permission: example.permission
    mechanisms:
      hides:
      - enchants

Chef_GUI_Perk2:
    type: item
    debug: false
    material: book
    display name: <&color[#b09f71]>Chef Level 75
    lore:
    - <&b>╾⊰  Level 75 Perk: {name}
    -     <&f><&n>Use with: {command}
    - <empty>
    flags:
      permission: example.permission
    mechanisms:
      hides:
      - enchants

Chef_GUI_Perk3:
    type: item
    debug: false
    material: writable_book
    display name: <&color[#b09f71]>Chef Level 100
    lore:
    - <&b>╾⊰  Level 100 Perk: {name}
    -     <&f><&n>Use with: {command}
    - <empty>
    flags:
      permission: example.permission
    mechanisms:
      hides:
      - enchants