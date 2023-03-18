Aristos_GUI:
    type: inventory
    debug: false
    inventory: chest
    gui: true
    title: <&color[#eba937]><&l>Aristos Perks
    slots:
    - [Aristos_GUI_Information] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane]
    - [blue_stained_glass_pane] [Aristos_GUI_Recipe] [blue_stained_glass_pane] [Aristos_GUI_Perk1] [blue_stained_glass_pane] [Aristos_GUI_Perk2] [blue_stained_glass_pane] [Aristos_GUI_Perk3] [blue_stained_glass_pane]
    - [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane]
    - [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [JobPerks_GUI_ExitTo] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane]

Aristos_GUI_Information:
    type: item
    debug: false
    material: book
    display name: <&color[#eba937]>Job Perk Information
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

Aristos_GUI_Handler:
    type: world
    debug: false
    events:
        # Glowy Handler
        on player opens Aristos_GUI:
        - repeat 36:
            - define slot <context.inventory.slot[<[value]>]>
            - repeat next if:<[slot].has_flag[permission].not>
            - define perm <[slot].flag[permission]>
            - if <player.has_permission[<[perm]>]>:
                - inventory adjust slot:<[value]> enchantments:mending=1 destination:<context.inventory>

Aristos_GUI_Recipe:
    type: item
    debug: false
    material: lectern
    display name: <&color[#eba937]>Aristos Level 25
    lore:
    -    <&f><&n>Level 25 Recipe: Beekeeper Suit
    - <&b>╾⊰ A set of armor that will
    - <&b>╾⊰ change how angry bees
    - <&b>╾⊰ affect you!
    - <empty>
    - <&b>╾⊰ Use a Crafting Table to craft
    - <&b>╾⊰ /recipe goldenhelmet
    - <&b>╾⊰ /recipe goldenchestplate
    - <&b>╾⊰ /recipe goldenleggings
    - <&b>╾⊰ /recipe goldenboots
    - <empty>
    flags:
      permission: poleis.jobperk.Aristos.0
    mechanisms:
      hides:
      - enchants

Aristos_GUI_Perk1:
    type: item
    debug: false
    material: map
    display name: <&color[#eba937]>Aristos Level 50
    lore:
    -    <&f><&n>Level 50 Perk: Bee
    - <&b>╾⊰ Summons a bee to you!
    - <empty>
    - <&b>╾⊰ 10 minute cooldown
    - <&b>╾⊰ /bee
    - <empty>
    flags:
      permission: poleis.jobperk.Aristos.1
    mechanisms:
      hides:
      - enchants

Aristos_GUI_Perk2:
    type: item
    debug: false
    material: book
    display name: <&color[#eba937]>Aristos Level 75
    lore:
    -    <&f><&n>Level 75 Perk: {nane}
    - <&b>╾⊰ description of
    - <&b>╾⊰ the perk and what
    - <&b>╾⊰ it does
    - <empty>
    - <&b>╾⊰ Valid<&co>
    - <&b>╾⊰ things needed
    - <&b>╾⊰ for this perk to
    - <&b>╾⊰ work properly
    - <empty>
    - <&b>╾⊰ how to use a command
    - <&b>╾⊰ Use with: /
    - <empty>
    flags:
      permission: poleis.jobperk.Aristos.2
    mechanisms:
      hides:
      - enchants

Aristos_GUI_Perk3:
    type: item
    debug: false
    material: writable_book
    display name: <&color[#eba937]>Aristos Level 100
    lore:
    -    <&f><&n>Level 100 Perk: {nane}
    - <&b>╾⊰ description of
    - <&b>╾⊰ the perk and what
    - <&b>╾⊰ it does
    - <empty>
    - <&b>╾⊰ Valid<&co>
    - <&b>╾⊰ things needed
    - <&b>╾⊰ for this perk to
    - <&b>╾⊰ work properly
    - <empty>
    - <&b>╾⊰ how to use a command
    - <&b>╾⊰ Use with: /
    - <empty>
    flags:
      permission: poleis.jobperk.Aristos.3
    mechanisms:
      hides:
      - enchants
