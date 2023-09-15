Architect_GUI:
    type: inventory
    debug: false
    inventory: chest
    gui: true
    title: <&color[#9c17a6]><&l>Architect Perks
    slots:
    - [Architect_GUI_Information] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane]
    - [blue_stained_glass_pane] [Architect_GUI_Recipe] [blue_stained_glass_pane] [Architect_GUI_Perk1] [blue_stained_glass_pane] [Architect_GUI_Perk2] [blue_stained_glass_pane] [Architect_GUI_Perk3] [blue_stained_glass_pane]
    - [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane]
    - [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [JobPerks_GUI_ExitTo] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane]

Architect_GUI_Information:
    type: item
    debug: false
    material: book
    display name: <&color[#9c17a6]>Job Perk Information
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

Architect_GUI_Handler:
    type: world
    debug: false
    events:
        # Glowy Handler
        on player opens Architect_GUI:
        - repeat 36:
            - define slot <context.inventory.slot[<[value]>]>
            - repeat next if:<[slot].has_flag[permission].not>
            - define perm <[slot].flag[permission]>
            - if <player.has_permission[<[perm]>]>:
                - inventory adjust slot:<[value]> enchantments:mending=1 destination:<context.inventory>

Architect_GUI_Recipe:
    type: item
    debug: false
    material: lectern
    display name: <&color[#9c17a6]>Architect Level 25
    lore:
    -    <&f><&n>Level 25 Recipe: Cheaper Chunk Hopper
    - <&b>╾⊰ A chunk hopper that is 12.5%
    - <&b>╾⊰ cheaper to upgrade
    - <empty>
    - <&b>╾⊰ Use a Crafting Table to craft
    - <&b>╾⊰ Hopper surrounded by gold ingots
    - <empty>
    flags:
      permission: poleis.jobperk.Architect.0
    mechanisms:
      hides:
      - enchants

Architect_GUI_Perk1:
    type: item
    debug: false
    material: map
    display name: <&color[#9c17a6]>Architect Level 50
    lore:
    -    <&f><&n>Level 50 Perk: Oxidize & Unoxidize
    - <&b>╾⊰ Oxidizes all copper blocks
    - <&b>╾⊰ once or Reverts all oxidized
    - <&b>╾⊰ copper in your inventory
    - <empty>
    - <&b>╾⊰ Valid Blocks<&co>
    - <&b>╾⊰ All copper blocks
    - <empty>
    - <&b>╾⊰ With copper blocks in your
    - <&b>╾⊰ inventory
    - <&b>╾⊰ Oxidize: /oxidize
    - <&b>╾⊰ Deoxidize: /unoxidize
    - <empty>
    flags:
      permission: poleis.jobperk.Architect.1
    mechanisms:
      hides:
      - enchants

Architect_GUI_Perk2:
    type: item
    debug: false
    material: book
    display name: <&color[#9c17a6]>Architect Level 75
    lore:
    -    <&f><&n>Level 75 Perk: Concrete & Unconcrete
    - <&b>╾⊰ Converts all concrete powder
    - <&b>╾⊰ to concrete and converts all
    - <&b>╾⊰ concrete into concrete powder
    - <empty>
    - <&b>╾⊰ Valid Blocks<&co>
    - <&b>╾⊰ All concrete and
    - <&b>╾⊰ concrete powder
    - <&b>╾⊰ color variants
    - <empty>
    - <&b>╾⊰ With concrete and/or
    - <&b>╾⊰ concrete powder in your
    - <&b>╾⊰ inventory
    - <&b>╾⊰ Make Concrete: /concrete
    - <&b>╾⊰ Turn Concrete to powder: /unconcrete
    - <empty>
    flags:
      permission: poleis.jobperk.Architect.2
    mechanisms:
      hides:
      - enchants

Architect_GUI_Perk3:
    type: item
    debug: false
    material: writable_book
    display name: <&color[#9c17a6]>Architect Level 100
    lore:
    -    <&f><&n>Level 100 Perk: Refill
    - <&b>╾⊰ Will refill your hotbar with
    - <&b>╾⊰ any item from your inventory
    - <&b>╾⊰ when this is enabled
    - <empty>
    - <&b>╾⊰ This is toggleable with<&co>
    - <&b>╾⊰ /refill
    - <empty>
    flags:
      permission: poleis.jobperk.Architect.3
    mechanisms:
      hides:
      - enchants
