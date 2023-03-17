Archaeologist_GUI:
    type: inventory
    debug: false
    inventory: chest
    gui: true
    title: <&color[#b56e28]><&l>Archaeologist Perks
    slots:
    - [Archaeologist_GUI_Information] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane]
    - [blue_stained_glass_pane] [Archaeologist_GUI_Recipe] [blue_stained_glass_pane] [Archaeologist_GUI_Perk1] [blue_stained_glass_pane] [Archaeologist_GUI_Perk2] [blue_stained_glass_pane] [Archaeologist_GUI_Perk3] [blue_stained_glass_pane]
    - [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane]
    - [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [JobPerks_GUI_ExitTo] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane]

Archaeologist_GUI_Information:
    type: item
    debug: false
    material: book
    display name: <&color[#1e8005]>Job Perk Information
    lore:
    -    <&f><&n>Level ## Detail
    - <&b>╾⊰ Description of what
    - <&b>╾⊰ the perk does
    - <empty>
    - <&b>╾⊰ Any restrictions if
    - <&b>╾⊰ applicable
    - <empty>
    - <&b>╾⊰ How to use the perk
    - <&b>╾⊰ if applicable
    - <empty>

Archaeologist_GUI_Handler:
    type: world
    debug: false
    events:
        # Glowy Handler
        on player opens Archaeologist_GUI:
        - repeat 36:
            - define slot <context.inventory.slot[<[value]>]>
            - repeat next if:<[slot].has_flag[permission].not>
            - define perm <[slot].flag[permission]>
            - if <player.has_permission[<[perm]>]>:
                - inventory adjust slot:<[value]> enchantments:mending=1 destination:<context.inventory>

Archaeologist_GUI_Recipe:
    type: item
    debug: false
    material: lectern
    display name: <&color[#b56e28]>Archaeologist Level 25
    lore:
    -    <&f><&n>Level 25 Recipe: {name}
    - <&b>╾⊰ Dumps your inventory into
    - <&b>╾⊰ a container that you are
    - <&b>╾⊰ looking at
    - <empty>
    - <&b>╾⊰ Valid Items<&co>
    - <&b>╾⊰ any items that can
    - <&b>╾⊰ be smelted into glass
    - <&b>╾⊰ when smelting it
    - <empty>
    - <&b>╾⊰ with valid items in your
    - <&b>╾⊰ inventory
    - <&b>╾⊰ Use with: /glass
    - <empty>
    flags:
      permission: poleis.jobperk.Archaeologist.0
    mechanisms:
      hides:
      - enchants

Archaeologist_GUI_Perk1:
    type: item
    debug: false
    material: map
    display name: <&color[#b56e28]>Archaeologist Level 50
    lore:
    -    <&f><&n>Level 50 Perk: Inventory Filter
    - <&b>╾⊰ Allows you to filter items
    - <&b>╾⊰ that are allowed to go
    - <&b>╾⊰ into your inventory
    - <empty>
    -    <&f><&n>Using the filter
    - <&b>╾⊰ Add item
    - <&b>╾⊰ Use with: /inventoryfilter add {item}
    - <empty>
    - <&b>╾⊰ Remove item
    - <&b>╾⊰ Use with: /inventoryfilter remove {item}
    - <empty>
    - <&b>╾⊰ Toggle feature
    - <&b>╾⊰ Use with: /inventoryfilter toggle
    - <empty>
    flags:
      permission: poleis.jobperk.Archaeologist.1
    mechanisms:
      hides:
      - enchants

Archaeologist_GUI_Perk2:
    type: item
    debug: false
    material: book
    display name: <&color[#b56e28]>Archaeologist Level 75
    lore:
    -    <&f><&n>Level 75 Perk: Glass
    - <&b>╾⊰ Dumps your inventory into
    - <&b>╾⊰ a container that you are
    - <&b>╾⊰ looking at
    - <empty>
    - <&b>╾⊰ Valid Items<&co>
    - <&b>╾⊰ any items that can
    - <&b>╾⊰ be smelted into glass
    - <&b>╾⊰ when smelting it
    - <empty>
    - <&b>╾⊰ with valid items in your
    - <&b>╾⊰ inventory
    - <&b>╾⊰ Use with: /glass
    - <empty>
    flags:
      permission: poleis.jobperk.Archaeologist.2
    mechanisms:
      hides:
      - enchants

Archaeologist_GUI_Perk3:
    type: item
    debug: false
    material: writable_book
    display name: <&color[#b56e28]>Archaeologist Level 100
    lore:
    -    <&f><&n>Level 100 Perk: {name}
    - <&b>╾⊰ description of what the
    - <&b>╾⊰ perk does for player
    - <empty>
    - <&b>╾⊰ Valid<&co>
    - <&b>╾⊰ describe the valid stuffs
    - <empty>
    - <&b>╾⊰ how to use the command
    - <&b>╾⊰ for the perk
    - <&b>╾⊰ Use with: /
    - <empty>
    flags:
      permission: poleis.jobperk.Archaeologist.3
    mechanisms:
      hides:
      - enchants
