Blacksmith_GUI:
    type: inventory
    debug: false
    inventory: chest
    gui: true
    title: <&color[#c4a602]><&l>Blacksmith Perks
    slots:
    - [Blacksmith_GUI_Information] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane]
    - [blue_stained_glass_pane] [Blacksmith_GUI_Recipe] [blue_stained_glass_pane] [Blacksmith_GUI_Perk1] [blue_stained_glass_pane] [Blacksmith_GUI_Perk2] [blue_stained_glass_pane] [Blacksmith_GUI_Perk3] [blue_stained_glass_pane]
    - [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane]
    - [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [JobPerks_GUI_ExitTo] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane]

Blacksmith_GUI_Information:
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

Blacksmith_GUI_Handler:
    type: world
    debug: false
    events:
        # Glowy Handler
        on player opens Blacksmith_GUI:
        - repeat 36:
            - define slot <context.inventory.slot[<[value]>]>
            - repeat next if:<[slot].has_flag[permission].not>
            - define perm <[slot].flag[permission]>
            - if <player.has_permission[<[perm]>]>:
                - inventory adjust slot:<[value]> enchantments:mending=1 destination:<context.inventory>

Blacksmith_GUI_Recipe:
    type: item
    debug: false
    material: lectern
    display name: <&color[#c4a602]>Blacksmith Level 25
    lore:
    -    <&f><&n>Level 25 Recipe: More furnaces
    - <&b>╾⊰ Increase in number of furnaces
    - <&b>╾⊰ you can have ownership of
    - <empty>
    - <&b>╾⊰ Furnaces<&co> 25
    - <&b>╾⊰ Blast Furnaces<&co> 20
    - <empty>
    flags:
      permission1: jobs.maxblastfurnaces.20
      permission2: jobs.maxfurnaces.25
    mechanisms:
      hides:
      - enchants

Blacksmith_GUI_Perk1:
    type: item
    debug: false
    material: map
    display name: <&color[#c4a602]>Blacksmith Level 50
    lore:
    -    <&f><&n>Level 50 Perk: {name}
    - <&b>╾⊰ description of what
    - <&b>╾⊰ the perk does for
    - <&b>╾⊰ the player
    - <empty>
    - <&b>╾⊰ Valid things<&co>
    - <&b>╾⊰ list out the valid
    - <&b>╾⊰ items/blocks required
    - <&b>╾⊰ for the perk
    - <empty>
    - <&b>╾⊰ action to make command work
    - <&b>╾⊰ Use with: /
    - <empty>
    flags:
      permission: poleis.jobperk.blacksmith.1
    mechanisms:
      hides:
      - enchants

Blacksmith_GUI_Perk2:
    type: item
    debug: false
    material: book
    display name: <&color[#c4a602]>Blacksmith Level 75
    lore:
    -    <&f><&n>Level 75 Perk: Sturdy
    - <&b>╾⊰ Armor and tools have
    - <&b>╾⊰ slightly more durability
    - <empty>
    flags:
      permission: poleis.jobperk.blacksmith.2
    mechanisms:
      hides:
      - enchants

Blacksmith_GUI_Perk3:
    type: item
    debug: false
    material: writable_book
    display name: <&color[#c4a602]>Blacksmith Level 100
    lore:
    -    <&f><&n>Level 100 Perk: {name}
    - <&b>╾⊰ description of what
    - <&b>╾⊰ the perk does for
    - <&b>╾⊰ the player
    - <empty>
    - <&b>╾⊰ Valid things<&co>
    - <&b>╾⊰ list out the valid
    - <&b>╾⊰ items/blocks required
    - <&b>╾⊰ for the perk
    - <empty>
    - <&b>╾⊰ action to make command work
    - <&b>╾⊰ Use with: /
    - <empty>
    flags:
      permission: poleis.jobperk.blacksmith.3
    mechanisms:
      hides:
      - enchants
