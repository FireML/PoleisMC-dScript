Miner_GUI:
    type: inventory
    debug: false
    inventory: chest
    gui: true
    title: <&color[#858177]><&l>Miner Perks
    slots:
    - [Miner_GUI_Information] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane]
    - [blue_stained_glass_pane] [Miner_GUI_Recipe] [blue_stained_glass_pane] [Miner_GUI_Perk1] [blue_stained_glass_pane] [Miner_GUI_Perk2] [blue_stained_glass_pane] [Miner_GUI_Perk3] [blue_stained_glass_pane]
    - [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane]
    - [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [JobPerks_GUI_ExitTo] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane]

Miner_GUI_Information:
    type: item
    debug: false
    material: book
    display name: <&color[#858177]>Job Perk Information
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

Miner_GUI_Handler:
    type: world
    debug: false
    events:
        # Glowy Handler
        on player opens Miner_GUI:
        - repeat 36:
            - define slot <context.inventory.slot[<[value]>]>
            - repeat next if:<[slot].has_flag[permission].not>
            - define perm <[slot].flag[permission]>
            - if <player.has_permission[<[perm]>]>:
                - inventory adjust slot:<[value]> enchantments:mending=1 destination:<context.inventory>

Miner_GUI_Recipe:
    type: item
    debug: false
    material: lectern
    display name: <&color[#858177]>Miner Level 25
    lore:
    -         <&f><&n>Level 25 Recipe<&co>
    -    <&f><&n>Budding Amethyst Shard
    - <&b>╾⊰ Craft a shard that
    - <&b>╾⊰ will give you a budding
    - <&b>╾⊰ amethyst when you right
    - <&b>╾⊰ click with it so you can
    - <&b>╾⊰ build a custom farm!
    - <empty>
    - <&b>╾⊰ Use a Crafting Table to craft
    - <&b>╾⊰ /recipe amethystshard
    - <empty>
    flags:
      permission: poleis.jobperk.miner.0
    mechanisms:
      hides:
      - enchants

Miner_GUI_Perk1:
    type: item
    debug: false
    material: map
    display name: <&color[#858177]>Miner Level 50
    lore:
    -    <&f><&n>Level 50 Perk: Polish & Unpolish
    - <&b>╾⊰ Turns blocks into their
    - <&b>╾⊰ polished version, and reverts
    - <&b>╾⊰ polished blocks
    - <empty>
    - <&b>╾⊰ Valid Blocks<&co>
    - <&b>╾⊰ Any blocks that can
    - <&b>╾⊰ be polished
    - <empty>
    - <&b>╾⊰ To polish
    - <&b>╾⊰ Use with<&co> /polish
    - <&b>╾⊰ To unpolish
    - <&b>╾⊰ Use with<&co> /unpolish
    - <empty>
    flags:
      permission: poleis.jobperk.miner.1
    mechanisms:
      hides:
      - enchants

Miner_GUI_Perk2:
    type: item
    debug: false
    material: book
    display name: <&color[#858177]>Miner Level 75
    lore:
    -    <&f><&n>Level 75 Recipe: Reinforced Deepslate
    - <&b>╾⊰ Craft your own reinforced
    - <&b>╾⊰ deepslate
    - <&b>╾⊰ But beware as you don't get
    - <&b>╾⊰ the block when you mine it!
    - <empty>
    - <&b>╾⊰ Use a Crafting Table to craft
    - <&b>╾⊰ /recipe reinforceddeepslate
    - <empty>
    flags:
      permission: poleis.jobperk.miner.2
    mechanisms:
      hides:
      - enchants

Miner_GUI_Perk3:
    type: item
    debug: false
    material: writable_book
    display name: <&color[#858177]>Miner Level 100
    lore:
    -    <&f><&n>Level 100 Perk: Item Pickup
    - <&b>╾⊰ Allows items not on your
    - <&b>╾⊰ filter to go directly
    - <&b>╾⊰ into your inventory when
    - <&b>╾⊰ the block drops
    - <empty>
    -    <&f><&n>Using the filter
    - <&b>╾⊰ Add item
    - <&b>╾⊰ Use with: /pickup add {item}
    - <empty>
    - <&b>╾⊰ Remove item
    - <&b>╾⊰ Use with: /pickup remove {item}
    - <empty>
    - <&b>╾⊰ Toggle feature
    - <&b>╾⊰ Use with: /pickup toggle
    - <empty>
    flags:
      permission: poleis.jobperk.miner.3
    mechanisms:
      hides:
      - enchants
