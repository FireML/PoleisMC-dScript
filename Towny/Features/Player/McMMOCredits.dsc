MMORedeem_Command:
    type: command
    name: MMORedeem
    description: Lets you handle your McMMO Credits
    usage: /MMORedeem
    permission: poleis.user.mmoredeem
    script:
    - inventory open d:MMORedeem_GUI

MMORedeem_GUI:
    type: inventory
    inventory: chest
    title: <&b><&l>MMORedeem
    gui: true
    slots:
    - [MMORedeem_GUI_Blue] [MMORedeem_GUI_Black] [MMORedeem_GUI_Black] [MMORedeem_GUI_Black] [MMORedeem_GUI_Black] [MMORedeem_GUI_Black] [MMORedeem_GUI_Blue] [MMORedeem_GUI_Black] [MMORedeem_GUI_Blue]
    - [MMORedeem_GUI_Blue] [MMORedeem_GUI_Acrobatics] [MMORedeem_GUI_Alchemy] [MMORedeem_GUI_Archery] [MMORedeem_GUI_Axes] [MMORedeem_GUI_Excavation] [MMORedeem_GUI_Blue] [MMORedeem_GUI_Total] [MMORedeem_GUI_Blue]
    - [MMORedeem_GUI_Blue] [MMORedeem_GUI_Black] [MMORedeem_GUI_Fishing] [MMORedeem_GUI_Herbalism] [MMORedeem_GUI_Mining] [MMORedeem_GUI_Black] [MMORedeem_GUI_Blue] [MMORedeem_GUI_Spent] [MMORedeem_GUI_Blue]
    - [MMORedeem_GUI_Blue] [MMORedeem_GUI_Repair] [MMORedeem_GUI_Swords] [MMORedeem_GUI_Taming] [MMORedeem_GUI_Unarmed] [MMORedeem_GUI_Woodcutting] [MMORedeem_GUI_Blue] [MMORedeem_GUI_Author] [MMORedeem_GUI_Blue]
    - [MMORedeem_GUI_Blue] [MMORedeem_GUI_Black] [MMORedeem_GUI_Black] [MMORedeem_GUI_Black] [MMORedeem_GUI_Black] [MMORedeem_GUI_Black] [MMORedeem_GUI_Blue] [MMORedeem_GUI_Black] [MMORedeem_GUI_Blue]

MMORedeem_GUI_Black:
    type: item
    material: black_stained_glass_pane
    mechanisms:
        hides:
        - all

MMORedeem_GUI_Blue:
    type: item
    material: blue_stained_glass_pane
    mechanisms:
        hides:
        - all

MMORedeem_GUI_Total:
    type: item
    material: nether_star
    mechanisms:
        hides:
        - all
    display name: <&e><&l>McMMO Credits
    lore:
    - <&b><&chr[2799]> <&a><player.flag[MMOCreditsTotal].if_null[0]>

MMORedeem_GUI_Spent:
    type: item
    material: emerald
    mechanisms:
        hides:
        - all
    display name: <&e><&l>Credits Spent
    lore:
    - <&b><&chr[2799]> <&a><player.flag[MMOCreditsSpent].if_null[0]>

MMORedeem_GUI_Author:
    type: item
    material: paper
    mechanisms:
        hides:
        - all
    display name: <&e><&l>Author Credits
    lore:
    - <&b>Created by<&co> <&gradient[from=#ff0000;to=#ff681f]>FireML

MMORedeem_GUI_Acrobatics:
    type: item
    material: leather_boots
    mechanisms:
        hides:
        - all
    display name: <&e><&l>Acrobatics
    lore:
    - <empty>
    - <&a>Click to assign credits!
    - <empty>
    - <&b><&chr[2799]> <&a>Level Cap<&co> <&b>2000
    - <&b><&chr[2799]> <&a>Skill Level<&co> <&b><player.mcmmo.level[Acrobatics]>

MMORedeem_GUI_Alchemy:
    type: item
    material: potion
    mechanisms:
        hides:
        - all
    display name: <&e><&l>Alchemy
    lore:
    - <empty>
    - <&a>Click to assign credits!
    - <empty>
    - <&b><&chr[2799]> <&a>Level Cap<&co> <&b>2000
    - <&b><&chr[2799]> <&a>Skill Level<&co> <&b><player.mcmmo.level[Alchemy]>

MMORedeem_GUI_Archery:
    type: item
    material: bow
    mechanisms:
        hides:
        - all
    display name: <&e><&l>Archery
    lore:
    - <empty>
    - <&a>Click to assign credits!
    - <empty>
    - <&b><&chr[2799]> <&a>Level Cap<&co> <&b>2000
    - <&b><&chr[2799]> <&a>Skill Level<&co> <&b><player.mcmmo.level[Archery]>

MMORedeem_GUI_Axes:
    type: item
    material: diamond_axe
    mechanisms:
        hides:
        - all
    display name: <&e><&l>Axes
    lore:
    - <empty>
    - <&a>Click to assign credits!
    - <empty>
    - <&b><&chr[2799]> <&a>Level Cap<&co> <&b>2000
    - <&b><&chr[2799]> <&a>Skill Level<&co> <&b><player.mcmmo.level[Axes]>

MMORedeem_GUI_Excavation:
    type: item
    material: diamond_shovel
    mechanisms:
        hides:
        - all
    display name: <&e><&l>Excavation
    lore:
    - <empty>
    - <&a>Click to assign credits!
    - <empty>
    - <&b><&chr[2799]> <&a>Level Cap<&co> <&b>2000
    - <&b><&chr[2799]> <&a>Skill Level<&co> <&b><player.mcmmo.level[Excavation]>

MMORedeem_GUI_Fishing:
    type: item
    material: fishing_rod
    mechanisms:
        hides:
        - all
    display name: <&e><&l>Fishing
    lore:
    - <empty>
    - <&a>Click to assign credits!
    - <empty>
    - <&b><&chr[2799]> <&a>Level Cap<&co> <&b>2000
    - <&b><&chr[2799]> <&a>Skill Level<&co> <&b><player.mcmmo.level[Fishing]>

MMORedeem_GUI_Herbalism:
    type: item
    material: farmland
    mechanisms:
        hides:
        - all
    display name: <&e><&l>Herbalism
    lore:
    - <empty>
    - <&a>Click to assign credits!
    - <empty>
    - <&b><&chr[2799]> <&a>Level Cap<&co> <&b>2000
    - <&b><&chr[2799]> <&a>Skill Level<&co> <&b><player.mcmmo.level[Herbalism]>

MMORedeem_GUI_Mining:
    type: item
    material: diamond_pickaxe
    mechanisms:
        hides:
        - all
    display name: <&e><&l>Mining
    lore:
    - <empty>
    - <&a>Click to assign credits!
    - <empty>
    - <&b><&chr[2799]> <&a>Level Cap<&co> <&b>2000
    - <&b><&chr[2799]> <&a>Skill Level<&co> <&b><player.mcmmo.level[Acrobatics]>

MMORedeem_GUI_Repair:
    type: item
    material: anvil
    mechanisms:
        hides:
        - all
    display name: <&e><&l>Repair
    lore:
    - <empty>
    - <&a>Click to assign credits!
    - <empty>
    - <&b><&chr[2799]> <&a>Level Cap<&co> <&b>2000
    - <&b><&chr[2799]> <&a>Skill Level<&co> <&b><player.mcmmo.level[Repair]>

MMORedeem_GUI_Swords:
    type: item
    material: diamond_sword
    mechanisms:
        hides:
        - all
    display name: <&e><&l>Swords
    lore:
    - <empty>
    - <&a>Click to assign credits!
    - <empty>
    - <&b><&chr[2799]> <&a>Level Cap<&co> <&b>2000
    - <&b><&chr[2799]> <&a>Skill Level<&co> <&b><player.mcmmo.level[Swords]>

MMORedeem_GUI_Taming:
    type: item
    material: leather_boots
    mechanisms:
        hides:
        - all
    display name: <&e><&l>Taming
    lore:
    - <empty>
    - <&a>Click to assign credits!
    - <empty>
    - <&b><&chr[2799]> <&a>Level Cap<&co> <&b>2000
    - <&b><&chr[2799]> <&a>Skill Level<&co> <&b><player.mcmmo.level[Taming]>

MMORedeem_GUI_Unarmed:
    type: item
    material: leather_boots
    mechanisms:
        hides:
        - all
    display name: <&e><&l>Unarmed
    lore:
    - <empty>
    - <&a>Click to assign credits!
    - <empty>
    - <&b><&chr[2799]> <&a>Level Cap<&co> <&b>2000
    - <&b><&chr[2799]> <&a>Skill Level<&co> <&b><player.mcmmo.level[Unarmed]>

MMORedeem_GUI_Woodcutting:
    type: item
    material: oak_log
    mechanisms:
        hides:
        - all
    display name: <&e><&l>Woodcutting
    lore:
    - <empty>
    - <&a>Click to assign credits!
    - <empty>
    - <&b><&chr[2799]> <&a>Level Cap<&co> <&b>2000
    - <&b><&chr[2799]> <&a>Skill Level<&co> <&b><player.mcmmo.level[Woodcutting]>