Chemist_GUI:
    type: inventory
    debug: false
    inventory: chest
    gui: true
    title: <&color[#de5273]><&l>Chemist Perks
    slots:
    - [Chemist_GUI_Information] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane]
    - [blue_stained_glass_pane] [Chemist_GUI_Recipe] [blue_stained_glass_pane] [Chemist_GUI_Perk1] [blue_stained_glass_pane] [Chemist_GUI_Perk2] [blue_stained_glass_pane] [Chemist_GUI_Perk3] [blue_stained_glass_pane]
    - [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane]
    - [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [JobPerks_GUI_ExitTo] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane] [blue_stained_glass_pane]

Chemist_GUI_Information:
    type: item
    debug: false
    material: book
    display name: <&color[#de5273]>Job Perk Information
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

Chemist_GUI_Handler:
    type: world
    debug: false
    events:
        # Glowy Handler
        on player opens Chemist_GUI:
        - repeat 36:
            - define slot <context.inventory.slot[<[value]>]>
            - repeat next if:<[slot].has_flag[permission].not>
            - define perm <[slot].flag[permission]>
            - if <player.has_permission[<[perm]>]>:
                - inventory adjust slot:<[value]> enchantments:mending=1 destination:<context.inventory>

Chemist_GUI_Recipe:
    type: item
    debug: false
    material: lectern
    display name: <&color[#de5273]>Chemist Level 25
    lore:
    -    <&f><&n>Level 25 Perk: Safari Net
    - <&b>╾⊰ A tool that will help
    - <&b>╾⊰ you transport mobs!
    - <empty>
    - <&b>╾⊰ This will work only on naturally
    - <&b>╾⊰ spawning mobs and for those who
    - <&b>╾⊰ have reached level 25 in Chemist.
    - <empty>
    - <&b>╾⊰ Catching and releasing an entity
    - <&b>╾⊰ with the safari net will reset all
    - <&b>╾⊰ the mob's data & information.
    - <empty>
    - <&b>╾⊰ Use a Crafting Table to craft
    - <&b>╾⊰ /recipe string
    - <empty>
    flags:
      permission: poleis.jobperk.Chemist.0
    mechanisms:
      hides:
      - enchants

Chemist_GUI_Perk1:
    type: item
    debug: false
    material: map
    display name: <&color[#de5273]>Chemist Level 50
    lore:
    -    <&f><&n>Level 50 Perk: XP Bank
    - <&b>╾⊰ A virtual bank for your
    - <&b>╾⊰ Minecraft EXP!
    - <empty>
    - <&b>╾⊰ To enable autodeposit
    - <&b>╾⊰ /xpbank
    - <&b>╾⊰ To withdraw from bank
    - <&b>╾⊰ /xpwithdraw
    - <&b>╾⊰ To create XP Bottle
    - <&b>╾⊰ Will pull from your XP
    - <&b>╾⊰ balance, then your bank
    - <&b>╾⊰ /xpbottle {amount}
    - <&b>╾⊰ To check both XP balances
    - <&b>╾⊰ /xpbank check
    - <empty>
    flags:
      permission: poleis.jobperk.Chemist.1
    mechanisms:
      hides:
      - enchants

Chemist_GUI_Perk2:
    type: item
    debug: false
    material: book
    display name: <&color[#de5273]>Chemist Level 75
    lore:
    -    <&f><&n>Level 75 Perk: TP Cooldown Bypass
    - <&b>╾⊰ No more waiting to teleport!
    - <empty>
    flags:
      permission: poleis.jobperk.Chemist.2
    mechanisms:
      hides:
      - enchants

Chemist_GUI_Perk3:
    type: item
    debug: false
    material: writable_book
    display name: <&color[#de5273]>Chemist Level 100
    lore:
    -    <&f><&n>Level 100 Perk: Sleep & Wake
    - <&b>╾⊰ Control whether Phantoms
    - <&b>╾⊰ will spawn or not without
    - <&b>╾⊰ taking the time to do so!
    - <empty>
    - <&b>╾⊰ To reset your tiredness level
    - <&b>╾⊰ /sleep
    - <&b>╾⊰ To make yourself tired
    - <&b>╾⊰ /wake
    - <empty>
    flags:
      permission: poleis.jobperk.Chemist.3
    mechanisms:
      hides:
      - enchants
