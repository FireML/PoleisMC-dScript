Seafarer_GUI:
    type: inventory
    debug: false
    inventory: chest
    gui: true
    title: <&color[#0aa1a1]><&l>Seafarer Perks
    slots:
    - [Seafarer_GUI_Information] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane]
    - [blue_stained_glass_pane] [Seafarer_GUI_Recipe] [blue_stained_glass_pane] [Seafarer_GUI_Perk1] [blue_stained_glass_pane] [Seafarer_GUI_Perk2] [blue_stained_glass_pane] [Seafarer_GUI_Perk3] [blue_stained_glass_pane]
    - [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane]
    - [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [JobPerks_GUI_ExitTo] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane]

Seafarer_GUI_Information:
    type: item
    debug: false
    material: book
    display name: <&color[#0cfafa]>Job Perk Information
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

Seafarer_GUI_Handler:
    type: world
    debug: false
    events:
        # Glowy Handler
        on player opens Seafarer_GUI:
        - repeat 36:
            - define slot <context.inventory.slot[<[value]>]>
            - repeat next if:<[slot].has_flag[permission].not>
            - define perm <[slot].flag[permission]>
            - if <player.has_permission[<[perm]>]>:
                - inventory adjust slot:<[value]> enchantments:mending=1 destination:<context.inventory>

Seafarer_GUI_Recipe:
    type: item
    debug: false
    material: lectern
    display name: <&color[#0cfafa]>Seafarer Level 25
    lore:
    -    <&f><&n>Level 25 Perk: Dolphin Fin drops
    - <&b>╾⊰ A chance for Dolphins to drop
    - <&b>╾⊰ a fin. You may use these in the
    - <&b>╾⊰ Sailor Solice brew!
    - <empty>
    - <&b>╾⊰ This is a passive perk
    - <empty>
    flags:
      permission: poleis.jobperk.Seafarer.0
    mechanisms:
      hides:
      - enchants

Seafarer_GUI_Perk1:
    type: item
    debug: false
    material: map
    display name: <&color[#0cfafa]>Seafarer Level 50
    lore:
    -    <&f><&n>Level 50 Perk: Dry & Undry
    - <&b>╾⊰ Dries wet sponges or
    - <&b>╾⊰ makes dry sponges wet
    - <empty>
    - <&b>╾⊰ Valid Blocks<&co>
    - <&b>╾⊰ Sponge
    - <empty>
    - <&b>╾⊰ With sponge(s) in your
    - <&b>╾⊰ inventory
    - <&b>╾⊰ To dry them: /dry
    - <&b>╾⊰ To make them wet: /undry
    - <empty>
    flags:
      permission: poleis.jobperk.Seafarer.1
    mechanisms:
      hides:
      - enchants

Seafarer_GUI_Perk2:
    type: item
    debug: false
    material: book
    display name: <&color[#0cfafa]>Seafarer Level 75
    lore:
    -    <&f><&n>Level 75 Perk: Rain
    - <&b>╾⊰ Makes it rain for 1 hour
    - <&b>╾⊰ in the world the command
    - <&b>╾⊰ is ran in
    - <empty>
    - <&b>╾⊰ Cooldown<&co>
    - <&b>╾⊰ The cooldown for this
    - <&b>╾⊰ is 3 hours
    - <empty>
    - <&b>╾⊰ Use with: /rain
    - <empty>
    flags:
      permission: cmi.command.weather.rain
    mechanisms:
      hides:
      - enchants

Seafarer_GUI_Perk3:
    type: item
    debug: false
    material: writable_book
    display name: <&color[#0cfafa]>Seafarer Level 100
    lore:
    -    <&f><&n>Level 100 Perk: Breathe
    - <&b>╾⊰ Allows you to breathe
    - <&b>╾⊰ underwater
    - <empty>
    - <&b>╾⊰ This is toggleable<&co>
    - <&b>╾⊰ Use with: /breathe
    - <empty>
    flags:
      permission: poleis.jobperk.Seafarer.3
    mechanisms:
      hides:
      - enchants
