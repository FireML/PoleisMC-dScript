Agesander_GUI:
    type: inventory
    debug: false
    inventory: chest
    gui: true
    title: <&color[#f0551a]><&l>Agesander Perks
    slots:
    - [Agesander_GUI_Information] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane]
    - [blue_stained_glass_pane] [Agesander_GUI_Recipe] [blue_stained_glass_pane] [Agesander_GUI_Perk1] [blue_stained_glass_pane] [Agesander_GUI_Perk2] [blue_stained_glass_pane] [Agesander_GUI_Perk3] [blue_stained_glass_pane]
    - [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane]
    - [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [JobPerks_GUI_ExitTo] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane]

Agesander_GUI_Information:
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

Agesander_GUI_Handler:
    type: world
    debug: false
    events:
        # Glowy Handler
        on player opens Agesander_GUI:
        - repeat 36:
            - define slot <context.inventory.slot[<[value]>]>
            - repeat next if:<[slot].has_flag[permission].not>
            - define perm <[slot].flag[permission]>
            - if <player.has_permission[<[perm]>]>:
                - inventory adjust slot:<[value]> enchantments:mending=1 destination:<context.inventory>

Agesander_GUI_Recipe:
    type: item
    debug: false
    material: lectern
    display name: <&color[#f0551a]>Agesander Level 25
    lore:
    -    <&f><&n>Level 25 Recipe: Lava Rod
    - <&b>╾⊰ An item that will place
    - <&b>╾⊰ lava when you break
    - <&b>╾⊰ a block. Has 20 uses
    - <empty>
    - <&b>╾⊰ Use a Crafting Table to craft
    - <&b>╾⊰ /recipe stoneshovel
    - <empty>
    flags:
      permission: poleis.jobperk.Agesander.0
    mechanisms:
      hides:
      - enchants

Agesander_GUI_Perk1:
    type: item
    debug: false
    material: map
    display name: <&color[#f0551a]>Agesander Level 50
    lore:
    -    <&f><&n>Level 50 Perk: {name}
    - <&b>╾⊰ description of
    - <&b>╾⊰ what the perk does
    - <&b>╾⊰ for the player
    - <empty>
    - <&b>╾⊰ Valid<&co>
    - <&b>╾⊰ things that are
    - <&b>╾⊰ valid for this
    - <&b>╾⊰ perk
    - <empty>
    - <&b>╾⊰ how to use command
    - <&b>╾⊰ Use with:
    - <empty>
    flags:
      permission: poleis.jobperk.Agesander.1
    mechanisms:
      hides:
      - enchants

Agesander_GUI_Perk2:
    type: item
    debug: false
    material: book
    display name: <&color[#f0551a]>Agesander Level 75
    lore:
    -    <&f><&n>Level 75 Perk: Iron Skin
    - <&b>╾⊰ Ignores damage from
    - <&b>╾⊰ magma blocks, standing
    - <&b>╾⊰ in fire, and fire ticks
    - <empty>
    - <&b>╾⊰ This is toggleable
    - <&b>╾⊰ Use with: /ironskin
    - <empty>
    flags:
      permission: poleis.jobperk.Agesander.2
    mechanisms:
      hides:
      - enchants

Agesander_GUI_Perk3:
    type: item
    debug: false
    material: writable_book
    display name: <&color[#f0551a]>Agesander Level 100
    lore:
    -    <&f><&n>Level 100 Perk: {name}
    - <&b>╾⊰ description of
    - <&b>╾⊰ what the perk does
    - <&b>╾⊰ for the player
    - <empty>
    - <&b>╾⊰ Valid<&co>
    - <&b>╾⊰ things that are
    - <&b>╾⊰ valid for this
    - <&b>╾⊰ perk
    - <empty>
    - <&b>╾⊰ how to use command
    - <&b>╾⊰ Use with<&co>
    - <empty>
    flags:
      permission: poleis.jobperk.Agesander.3
    mechanisms:
      hides:
      - enchants
