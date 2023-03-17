Farmer_GUI:
    type: inventory
    debug: false
    inventory: chest
    gui: true
    title: <&color[#07ab80]><&l>Farmer Perks
    slots:
    - [Farmer_GUI_Information] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane]
    - [blue_stained_glass_pane] [Farmer_GUI_Recipe] [blue_stained_glass_pane] [Farmer_GUI_Perk1] [blue_stained_glass_pane] [Farmer_GUI_Perk2] [blue_stained_glass_pane] [Farmer_GUI_Perk3] [blue_stained_glass_pane]
    - [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane]
    - [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [JobPerks_GUI_ExitTo] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane]

Farmer_GUI_Information:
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

Farmer_GUI_Handler:
    type: world
    debug: false
    events:
        # Glowy Handler
        on player opens Farmer_GUI:
        - repeat 36:
            - define slot <context.inventory.slot[<[value]>]>
            - repeat next if:<[slot].has_flag[permission].not>
            - define perm <[slot].flag[permission]>
            - if <player.has_permission[<[perm]>]>:
                - inventory adjust slot:<[value]> enchantments:mending=1 destination:<context.inventory>

Farmer_GUI_Recipe:
    type: item
    debug: false
    material: lectern
    display name: <&color[#07ab80]>Farmer Level 25
    lore:
    -    <&f><&n>Level 25 Recipe: Pollen
    - <&b>╾⊰ Can instantly grow a
    - <&b>╾⊰ 3x3 area of crops
    - <empty>
    - <&b>╾⊰ Use a Crafting Table to craft
    - <&b>╾⊰ /recipe bonemeal
    - <empty>
    flags:
      permission: poleis.jobperk.farmer.0
    mechanisms:
      hides:
      - enchants

Farmer_GUI_Perk1:
    type: item
    debug: false
    material: map
    display name: <&color[#07ab80]>Farmer Level 50
    lore:
    -    <&f><&n>Level 50 Perk: Green Thumb
    - <&b>╾⊰ Turns dirt into
    - <&b>╾⊰ either a grass block or
    - <&b>╾⊰ mycelium block
    - <empty>
    - <&b>╾⊰ Valid items<&co>
    - <&b>╾⊰ Stack of wheat seeds for grass
    - <&b>╾⊰ Stack of red mushroom for mycelium
    - <&b>╾⊰ Stack of brown mushroom for mycelium
    - <empty>
    - <&b>╾⊰ Use the command to toggle this
    - <&b>╾⊰ /green thumb
    - <&b>╾⊰ To use<&co> Shift + Right Click
    - <empty>
    flags:
      permission: poleis.jobperk.farmer.1
    mechanisms:
      hides:
      - enchants

Farmer_GUI_Perk2:
    type: item
    debug: false
    material: book
    display name: <&color[#07ab80]>Farmer Level 75
    lore:
    -    <&f><&n>Level 75 Perk: Seed Compressor
    - <&b>╾⊰ Turn Seeds into treasure!
    - <empty>
    - <&b>╾⊰ Valid items<&co>
    - <&b>╾⊰ 4 stacks of Wheat Seeds
    - <&b>╾⊰ <&l>OR
    - <&b>╾⊰ 4 stacks of Beetroot Seeds
    - <empty>
    - <&b>╾⊰ To use<&co> /seedcompressor {seed type}
    - <empty>
    flags:
      permission: poleis.jobperk.farmer.2
    mechanisms:
      hides:
      - enchants

Farmer_GUI_Perk3:
    type: item
    debug: false
    material: writable_book
    display name: <&color[#07ab80]>Farmer Level 100
    lore:
    -    <&f><&n>Level 100 Perk: Farmer Hopper
    - <&b>╾⊰ A chunk hopper designed
    - <&b>╾⊰ with farming in mind
    - <empty>
    - <&b>╾⊰ Use a Crafting Table to craft
    - <&b>╾⊰ /recipe hopper
    - <&b>╾⊰ hopper with diamond and
    - <&b>╾⊰ beetroots
    - <empty>
    flags:
      permission: poleis.jobperk.farmer.3
    mechanisms:
      hides:
      - enchants
