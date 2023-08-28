Tekton_GUI:
    type: inventory
    debug: false
    inventory: chest
    gui: true
    title: <&color[#69522c]><&l>Tekton Perks
    slots:
    - [Tekton_GUI_Information] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane]
    - [blue_stained_glass_pane] [Tekton_GUI_Recipe] [blue_stained_glass_pane] [Tekton_GUI_Perk1] [blue_stained_glass_pane] [Tekton_GUI_Perk2] [blue_stained_glass_pane] [Tekton_GUI_Perk3] [blue_stained_glass_pane]
    - [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane]
    - [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [JobPerks_GUI_ExitTo] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane]

Tekton_GUI_Information:
    type: item
    debug: false
    material: book
    display name: <&color[#69522c]>Job Perk Information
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

Tekton_GUI_Handler:
    type: world
    debug: false
    events:
        # Glowy Handler
        on player opens Tekton_GUI:
        - repeat 36:
            - define slot <context.inventory.slot[<[value]>]>
            - repeat next if:<[slot].has_flag[permission].not>
            - define perm <[slot].flag[permission]>
            - if <player.has_permission[<[perm]>]>:
                - inventory adjust slot:<[value]> enchantments:mending=1 destination:<context.inventory>

Tekton_GUI_Recipe:
    type: item
    debug: false
    material: lectern
    display name: <&color[#69522c]>Tekton Level 25
    lore:
    -    <&f><&n>Level 25 Recipe: Enchanted Apple
    - <&b>╾⊰ Be able to craft the famous
    - <&b>╾⊰ enchanted apple in minecraft
    - <empty>
    - <&b>╾⊰ Use a Crafting Table to craft
    - <&b>╾⊰ /recipe enchantedgoldenapple
    - <empty>
    flags:
      permission: poleis.jobperk.Tekton.0
    mechanisms:
      hides:
      - enchants

Tekton_GUI_Perk1:
    type: item
    debug: false
    material: map
    display name: <&color[#69522c]>Tekton Level 50
    lore:
    -    <&f><&n>Level 50 Perk: Log Strip
    - <&b>╾⊰ Turns all logs in your
    - <&b>╾⊰ inventory to their
    - <&b>╾⊰ stripped versions
    - <empty>
    - <&b>╾⊰ Valid Blocks<&co>
    - <&b>╾⊰ All the wood log types
    - <empty>
    - <&b>╾⊰ With the logs you want
    - <&b>╾⊰ stripped in your inv
    - <&b>╾⊰ Use with: /logstrip
    - <empty>
    flags:
      permission: poleis.jobperk.Tekton.1
    mechanisms:
      hides:
      - enchants

Tekton_GUI_Perk2:
    type: item
    debug: false
    material: book
    display name: <&color[#69522c]>Tekton Level 75
    lore:
    -    <&f><&n>Level 75 Perk: Jump
    - <&b>╾⊰ Using this allows you to
    - <&b>╾⊰ move your Y axis to the next
    - <&b>╾⊰ spawnable block in the
    - <&b>╾⊰ direction you are looking
    - <empty>
    - <&b>╾⊰ While looking somewhere
    - <&b>╾⊰ Use with: /jump
    - <empty>
    flags:
      permission: cmi.command.jump
    mechanisms:
      hides:
      - enchants

Tekton_GUI_Perk3:
    type: item
    debug: false
    material: writable_book
    display name: <&color[#69522c]>Tekton Level 100
    lore:
    -    <&f><&n>Level 100 Perk: Top
    - <&b>╾⊰ Using this allows you to
    - <&b>╾⊰ move your Y axis to the
    - <&b>╾⊰ highest spawnable block
    - <empty>
    - <&b>╾⊰ When you want to go all
    - <&b>╾⊰ the way up!
    - <&b>╾⊰ Use with: /top
    - <empty>
    flags:
      permission: cmi.command.top
    mechanisms:
      hides:
      - enchants
