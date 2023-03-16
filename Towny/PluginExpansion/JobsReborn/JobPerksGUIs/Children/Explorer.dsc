Explorer_GUI:
    type: inventory
    debug: false
    inventory: chest
    gui: true
    title: <&color[#1e8005]><&l>Explorer Perks
    slots:
    - [Explorer_GUI_Information] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane]
    - [blue_stained_glass_pane] [Explorer_GUI_Recipe] [blue_stained_glass_pane] [Explorer_GUI_Perk1] [blue_stained_glass_pane] [Explorer_GUI_Perk2] [blue_stained_glass_pane] [Explorer_GUI_Perk3] [blue_stained_glass_pane]
    - [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane]
    - [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [JobPerks_GUI_ExitTo] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane]

Explorer_GUI_Information:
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

Explorer_GUI_Handler:
    type: world
    debug: false
    events:
        # Glowy Handler
        on player opens Explorer_GUI:
        - repeat 36:
            - define slot <context.inventory.slot[<[value]>]>
            - repeat next if:<[slot].has_flag[permission].not>
            - define perm <[slot].flag[permission]>
            - if <player.has_permission[<[perm]>]>:
                - inventory adjust slot:<[value]> enchantments:mending=1 destination:<context.inventory>

Explorer_GUI_Recipe:
    type: item
    debug: false
    material: lectern
    display name: <&color[#1e8005]>Explorer Level 25
    lore:
    -    <&f><&n>Level 25 Recipe: Fast Boots
    - <&b>╾⊰ Boots that will increase
    - <&b>╾⊰ movement speed 50%
    - <empty>
    - <&b>╾⊰ Use a Crafting Table to craft
    - <&b>╾⊰ /recipe goldenboots
    - <empty>
    flags:
      permission: poleis.jobperk.Explorer.0
    mechanisms:
      hides:
      - enchants

Explorer_GUI_Perk1:
    type: item
    debug: false
    material: map
    display name: <&color[#1e8005]>Explorer Level 50
    lore:
    -    <&f><&n>Level 50 Perk: Dump
    - <&b>╾⊰ Dumps your inventory into
    - <&b>╾⊰ a container that you are
    - <&b>╾⊰ looking at
    - <empty>
    - <&b>╾⊰ Valid Containers<&co>
    - <&b>╾⊰ Chest, Shulker, Barrel,
    - <&b>╾⊰ Trapped Chest, and
    - <&b>╾⊰ EnderChest
    - <empty>
    - <&b>╾⊰ While looking at a container
    - <&b>╾⊰ Use with: /dump
    - <empty>
    flags:
      permission: poleis.jobperk.Explorer.1
    mechanisms:
      hides:
      - enchants

Explorer_GUI_Perk2:
    type: item
    debug: false
    material: book
    display name: <&color[#1e8005]>Explorer Level 75
    lore:
    -    <&f><&n>Level 75 Perk: Keep Inventory
    - <&b>╾⊰ You keep your inventory
    - <&b>╾⊰ upon death!
    - <empty>
    flags:
      permission: poleis.jobperk.Explorer.2
    mechanisms:
      hides:
      - enchants

Explorer_GUI_Perk3:
    type: item
    debug: false
    material: writable_book
    display name: <&color[#1e8005]>Explorer Level 100
    lore:
    -    <&f><&n>Level 100 Perk: Walkspeed 2
    - <&b>╾⊰ Increases the speed at
    - <&b>╾⊰ which you can walk
    - <empty>
    - <&b>╾⊰ Valid numbers<&co>
    - <&b>╾⊰ ANY number between 0 & 2
    - <empty>
    - <&b>╾⊰ replace {number} with the
    - <&b>╾⊰ valid number you'd like
    - <&b>╾⊰ Use with: /walkspeed {number}
    - <empty>
    flags:
      permission: poleis.jobperk.Explorer.3
    mechanisms:
      hides:
      - enchants
