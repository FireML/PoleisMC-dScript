VoidKhaos_GUI:
    type: inventory
    debug: false
    inventory: chest
    gui: true
    title: <&color[#72017a]><&l>VoidKhaos Perks
    slots:
    - [VoidKhaos_GUI_Information] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane]
    - [blue_stained_glass_pane] [VoidKhaos_GUI_Recipe] [blue_stained_glass_pane] [VoidKhaos_GUI_Perk1] [blue_stained_glass_pane] [VoidKhaos_GUI_Perk2] [blue_stained_glass_pane] [VoidKhaos_GUI_Perk3] [blue_stained_glass_pane]
    - [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane]
    - [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [JobPerks_GUI_ExitTo] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane]

VoidKhaos_GUI_Information:
    type: item
    debug: false
    material: book
    display name: <&color[#72017a]>Job Perk Information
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

VoidKhaos_GUI_Handler:
    type: world
    debug: false
    events:
        # Glowy Handler
        on player opens VoidKhaos_GUI:
        - repeat 36:
            - define slot <context.inventory.slot[<[value]>]>
            - repeat next if:<[slot].has_flag[permission].not>
            - define perm <[slot].flag[permission]>
            - if <player.has_permission[<[perm]>]>:
                - inventory adjust slot:<[value]> enchantments:mending=1 destination:<context.inventory>

VoidKhaos_GUI_Recipe:
    type: item
    debug: false
    material: lectern
    display name: <&color[#72017a]>VoidKhaos Level 25
    lore:
    -    <&f><&n>Level 25 Recipe: Ender Armor
    - <&b>╾⊰ Some armor that will help
    - <&b>╾⊰ you should you accidentially
    - <&b>╾⊰ look at one of them!
    - <empty>
    - <&b>╾⊰ Use a Crafting Table to craft
    - <&b>╾⊰ /recipe leatherhelmet
    - <&b>╾⊰ /recipe leatherchestplate
    - <&b>╾⊰ /recipe leatherleggings
    - <&b>╾⊰ /recipe leatherboots
    - <empty>
    flags:
      permission: poleis.jobperk.VoidKhaos.0
    mechanisms:
      hides:
      - enchants

VoidKhaos_GUI_Perk1:
    type: item
    debug: false
    material: map
    display name: <&color[#72017a]>VoidKhaos Level 50
    lore:
    -    <&f><&n>Level 50 Perk: Void Protect
    - <&b>╾⊰ Will teleport you to spawn
    - <&b>╾⊰ instead of dying inside
    - <&b>╾⊰ the Void
    - <empty>
    flags:
      permission: poleis.jobperk.VoidKhaos.1
    mechanisms:
      hides:
      - enchants

VoidKhaos_GUI_Perk2:
    type: item
    debug: false
    material: book
    display name: <&color[#72017a]>VoidKhaos Level 75
    lore:
    -    <&f><&n>Level 75 Perk: Shulker Defense
    - <&b>╾⊰ A 50% chance to ignore
    - <&b>╾⊰ levitation effect from
    - <&b>╾⊰ shulkers
    - <empty>
    flags:
      permission: poleis.jobperk.VoidKhaos.2
    mechanisms:
      hides:
      - enchants

VoidKhaos_GUI_Perk3:
    type: item
    debug: false
    material: writable_book
    display name: <&color[#72017a]>VoidKhaos Level 100
    lore:
    -    <&f><&n>Level 100 Perk: Dragon Egg Drops
    - <&b>╾⊰ A dragon egg drop from
    - <&b>╾⊰ killing the ender dragon
    - <&b>╾⊰ at a 10% chance
    - <empty>
    flags:
      permission: poleis.jobperk.VoidKhaos.3
    mechanisms:
      hides:
      - enchants
